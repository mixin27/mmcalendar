import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import '../merit/merit_repository.dart';
import '../merit/merit_widgets.dart';
import 'meditation_bell.dart';
import 'meditation_timer.dart';
import 'precepts.dart';

/// The Sabbath practice route for [date] (Views › Sabbath practice).
String sabbathPracticePath(DateTime date) =>
    '${RoutePaths.views}/${RoutePaths.sabbathPractice}'
    '?date=${Uri.encodeComponent(DateUtils.dateOnly(date).toIso8601String())}';

/// The first Sabbath day on or after [date], within the next month.
DateTime? nextSabbathFrom(DateTime date) {
  final day = DateUtils.dateOnly(date);
  for (var i = 0; i < 32; i++) {
    final d = DateTime(day.year, day.month, day.day + i);
    if (MyanmarCalendar.getCompleteDateFor(d.year, d.month, d.day).isSabbath) {
      return d;
    }
  }
  return null;
}

/// A row in day details and the Home sheet on Sabbath days, opening
/// Sabbath practice.
class SabbathPracticeGroup extends StatelessWidget {
  const SabbathPracticeGroup({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    // Like MeritGroup: practice logs to the Merit diary, so the row shows
    // only where the diary is set up.
    if (meritRepository == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return AppGroup(
      children: [
        AppRow(
          key: const ValueKey('sabbath-practice'),
          icon: AppIcons.meditation,
          iconColor: meritColor,
          title: l10n.sabbathPractice,
          subtitle: l10n.sabbathPracticeSubtitle,
          chevron: true,
          onTap: () => GoRouter.of(context).go(sabbathPracticePath(date)),
        ),
      ],
    );
  }
}

/// Sabbath practice: the Five or Eight Precepts to tick and log, and a
/// meditation timer with a bell that logs the sit in the Merit diary.
class SabbathPracticePage extends StatefulWidget {
  const SabbathPracticePage({super.key, this.date, this.clock});

  /// The day practised; today when null.
  final DateTime? date;

  /// For tests.
  final DateTime Function()? clock;

  @override
  State<SabbathPracticePage> createState() => _SabbathPracticePageState();
}

class _SabbathPracticePageState extends State<SabbathPracticePage> {
  static const lengths = [5, 10, 15, 20, 30, 45, 60];
  static const intervals = [null, 5, 10, 15];

  late final DateTime _day = DateUtils.dateOnly(
    widget.date ?? (widget.clock ?? DateTime.now)(),
  );
  PreceptsStore? _store;
  var _eight = true;
  var _ticked = <Precept>{};
  late final MeditationTimer _timer;
  String _endTitle = '';
  String _endBody = '';

  @override
  void initState() {
    super.initState();
    final getIt = GetIt.instance;
    if (getIt.isRegistered<SharedPreferences>()) {
      _store = PreceptsStore(getIt<SharedPreferences>());
      _eight = _store!.eight;
      _ticked = _store!.ticked(_day);
    }
    final bell = meditationBell;
    _timer = MeditationTimer(
      clock: widget.clock,
      onBell: () => bell?.ring(),
      onRunning: (at) {
        bell?.keepScreenOn(at != null);
        if (at == null) {
          bell?.cancelEnd();
        } else if (!kIsWeb) {
          bell?.scheduleEnd(at, title: _endTitle, body: _endBody);
        }
      },
    )..addListener(_changed);
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _timer
      ..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  List<Precept> get _precepts => _eight ? Precept.eight : Precept.five;

  void _toggle(Precept p) {
    HapticFeedback.selectionClick();
    setState(() {
      _ticked = {..._ticked};
      if (!_ticked.remove(p)) _ticked.add(p);
    });
    _store?.setTicked(_day, _ticked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final minutes = l10n.meritMinutes(_timer.length.inMinutes);
    _endTitle = l10n.meditationEndTitle;
    _endBody = l10n.meditationEndBody(minutes);
    final isSabbath = MyanmarCalendar.getCompleteDateFor(
      _day.year,
      _day.month,
      _day.day,
    ).isSabbath;
    final next = isSabbath ? null : nextSabbathFrom(_day);
    final repo = meritRepository;

    return AppPage(
      title: l10n.sabbathPractice,
      previousTitle: l10n.views,
      children: [
        if (next != null)
          AppGroup(
            children: [
              AppRow(
                key: const ValueKey('practice-next-sabbath'),
                icon: AppIcons.moon,
                iconColor: context.tokens.sabbath,
                title: l10n.sabbathPracticeNextSabbath(
                  '${format.weekday(next, short: true)} ${format.dayMonth(next)}',
                ),
              ),
            ],
          ),
        StreamBuilder<List<MeritEntry>>(
          stream: repo?.watchDay(_day),
          builder: (context, snapshot) {
            final logged = (snapshot.data ?? const <MeritEntry>[]).any(
              (e) => e.kind == MeritKind.precepts,
            );
            return _preceptsGroup(context, l10n, logged: logged);
          },
        ),
        _timerGroup(context, l10n),
      ],
    );
  }

  Widget _preceptsGroup(
    BuildContext context,
    AppLocalizations l10n, {
    required bool logged,
  }) {
    final t = context.tokens;
    final all = _precepts.every(_ticked.contains);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSegmented<bool>(
          key: const ValueKey('precepts-count'),
          segments: {false: l10n.preceptsFive, true: l10n.preceptsEight},
          value: _eight,
          onChanged: (v) {
            setState(() => _eight = v);
            _store?.setEight(v);
          },
        ),
        const SizedBox(height: 10),
        AppGroup(
          footer: l10n.preceptsFooter,
          children: [
            for (final (i, p) in _precepts.indexed)
              AppRow(
                key: ValueKey('precept-${p.name}'),
                leading: _Tick(number: i + 1, ticked: _ticked.contains(p)),
                leadingWidth: 32,
                title: p.meaning(l10n),
                subtitle: p.pali(l10n),
                onTap: () => _toggle(p),
              ),
            if (logged)
              AppRow(
                key: const ValueKey('precepts-logged'),
                icon: AppIcons.checkCircle,
                iconColor: meritColor,
                title: l10n.meritLogged,
              )
            else
              AppRow(
                key: const ValueKey('precepts-log'),
                icon: AppIcons.merit,
                iconColor: all ? meritColor : t.tertiaryLabel,
                title: l10n.preceptsLog,
                tone: all ? AppRowTone.accent : AppRowTone.normal,
                onTap: all && meritRepository != null
                    ? () => meritRepository!.add(
                        _day,
                        MeritKind.precepts,
                        note: _eight ? l10n.preceptsEight : l10n.preceptsFive,
                      )
                    : null,
              ),
          ],
        ),
      ],
    );
  }

  Widget _timerGroup(BuildContext context, AppLocalizations l10n) {
    final t = context.tokens;
    final state = _timer.state;
    final ready = state == MeditationState.ready;
    final remaining = _timer.remaining;
    String two(int n) => n.toString().padLeft(2, '0');
    final clock = translateNumbers(
      '${two(remaining.inMinutes)}:${two(remaining.inSeconds % 60)}',
      language: context.calendarLanguage,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppGroupLabel(l10n.meritKindMeditation),
        AppGroup(
          footer: kIsWeb ? l10n.meditationFooterWeb : l10n.meditationFooter,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Column(
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: ready ? 0 : _timer.progress,
                          strokeWidth: 6,
                          color: meritColor,
                          backgroundColor: t.fill,
                        ),
                        Center(
                          child: Text(
                            clock,
                            key: const ValueKey('meditation-clock'),
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w300,
                              color: t.label,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (ready) ..._choices(context, l10n),
                  if (state == MeditationState.finished)
                    _finished(context, l10n),
                  const SizedBox(height: 12),
                  _buttons(l10n),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  List<Widget> _choices(BuildContext context, AppLocalizations l10n) {
    final t = context.tokens;
    Widget label(String text) => Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: TextStyle(fontSize: 13, color: t.secondaryLabel),
        ),
      ),
    );
    return [
      label(l10n.meditationLength),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final m in lengths)
            AppChip(
              key: ValueKey('meditation-length-$m'),
              label: l10n.meritMinutes(m),
              selected: _timer.length.inMinutes == m,
              onSelected: (_) => _timer.length = Duration(minutes: m),
            ),
        ],
      ),
      const SizedBox(height: 12),
      label(l10n.meditationInterval),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final m in intervals)
            AppChip(
              key: ValueKey('meditation-interval-${m ?? 0}'),
              label: m == null
                  ? l10n.meditationIntervalOff
                  : l10n.meritMinutes(m),
              selected: _timer.interval?.inMinutes == m,
              onSelected: (_) =>
                  _timer.interval = m == null ? null : Duration(minutes: m),
            ),
        ],
      ),
    ];
  }

  Widget _finished(BuildContext context, AppLocalizations l10n) {
    final sat = _timer.minutesSat;
    final minutes = l10n.meritMinutes(sat);
    return Column(
      children: [
        Text(
          l10n.meditationDone(minutes),
          style: TextStyle(fontSize: 15, color: context.tokens.label),
        ),
        if (sat > 0 && meritRepository != null) ...[
          const SizedBox(height: 10),
          StreamBuilder<List<MeritEntry>>(
            stream: meritRepository!.watchDay(_day),
            builder: (context, snapshot) => _LogSit(
              day: _day,
              minutes: sat,
              label: l10n.meditationLog(minutes),
              loggedLabel: l10n.meritLogged,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buttons(AppLocalizations l10n) {
    void tap(VoidCallback action) {
      HapticFeedback.lightImpact();
      action();
    }

    return switch (_timer.state) {
      MeditationState.ready => AppButton(
        key: const ValueKey('meditation-start'),
        label: l10n.meditationStart,
        icon: AppIcons.play,
        onPressed: () => tap(_timer.start),
      ),
      MeditationState.running || MeditationState.paused => Row(
        children: [
          Expanded(
            child: _timer.state == MeditationState.running
                ? AppButton(
                    key: const ValueKey('meditation-pause'),
                    label: l10n.meditationPause,
                    icon: AppIcons.pause,
                    kind: AppButtonKind.tinted,
                    onPressed: () => tap(_timer.pause),
                  )
                : AppButton(
                    key: const ValueKey('meditation-resume'),
                    label: l10n.meditationResume,
                    icon: AppIcons.play,
                    onPressed: () => tap(_timer.resume),
                  ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: AppButton(
              key: const ValueKey('meditation-end'),
              label: l10n.meditationEnd,
              icon: AppIcons.stop,
              kind: AppButtonKind.tinted,
              onPressed: () => tap(_timer.stop),
            ),
          ),
        ],
      ),
      MeditationState.finished => AppButton(
        key: const ValueKey('meditation-again'),
        label: l10n.meditationAgain,
        icon: AppIcons.refresh,
        kind: AppButtonKind.plain,
        onPressed: () => tap(_timer.reset),
      ),
    };
  }
}

/// "Log 20 min of meditation", once: after logging it says so.
class _LogSit extends StatefulWidget {
  const _LogSit({
    required this.day,
    required this.minutes,
    required this.label,
    required this.loggedLabel,
  });

  final DateTime day;
  final int minutes;
  final String label;
  final String loggedLabel;

  @override
  State<_LogSit> createState() => _LogSitState();
}

class _LogSitState extends State<_LogSit> {
  var _logged = false;

  @override
  Widget build(BuildContext context) {
    if (_logged) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppIcon(AppIcons.checkCircle, color: meritColor, size: 18),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              widget.loggedLabel,
              key: const ValueKey('meditation-logged'),
              style: TextStyle(color: context.tokens.secondaryLabel),
            ),
          ),
        ],
      );
    }
    return AppButton(
      key: const ValueKey('meditation-log'),
      label: widget.label,
      icon: AppIcons.merit,
      onPressed: () async {
        await meritRepository?.add(
          widget.day,
          MeritKind.meditation,
          amount: widget.minutes,
        );
        if (mounted) setState(() => _logged = true);
      },
    );
  }
}

/// A numbered tick box for a precept.
class _Tick extends StatelessWidget {
  const _Tick({required this.number, required this.ticked});

  final int number;
  final bool ticked;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ticked ? meritColor : null,
        border: ticked ? null : Border.all(color: t.tertiaryLabel, width: 1.5),
      ),
      child: ticked
          ? const AppIcon(AppIcons.check, color: Colors.white, size: 16)
          : Text(
              translateNumbers('$number', language: context.calendarLanguage),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: t.secondaryLabel,
              ),
            ),
    );
  }
}
