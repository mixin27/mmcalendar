import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import 'people_repository.dart';

/// Birthdays' colour, on the grid and in lists.
const birthdayColor = Color(0xFFE0457B);

String _peoplePath([String rest = '']) =>
    '${RoutePaths.views}/${RoutePaths.people}$rest';

/// "today", "tomorrow" or "in 12 days" from [today].
String _until(AppLocalizations l10n, DateTime date, DateTime today) {
  final days = DateTime.utc(
    date.year,
    date.month,
    date.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
  return days == 0 ? l10n.converterTodayLower : l10n.converterInDays(days);
}

String _myanmarDate(CalendarFormat format, DateTime d, String pattern) =>
    format.myanmar(MyanmarRecurrence.myanmarOf(d), pattern);

/// Views › People: everyone, soonest birthday first. A person opens their
/// page; + adds someone.
class PeoplePage extends StatelessWidget {
  const PeoplePage({super.key, this.today});

  /// Today; now when null.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final now = DateUtils.dateOnly(today ?? DateTime.now());
    void add() => GoRouter.of(context).push(_peoplePath('/new'));
    return StreamBuilder<List<Person>>(
      stream: peopleRepository?.watchAll(),
      builder: (context, snapshot) {
        final people = [...?snapshot.data];
        final next = {for (final p in people) p.id: p.nextBirthday(now)};
        people.sort((a, b) {
          final x = next[a.id]?.date, y = next[b.id]?.date;
          if (x == null || y == null) return x == null ? 1 : -1;
          return x.compareTo(y);
        });
        return AppPage(
          title: l10n.peopleTitle,
          previousTitle: l10n.views,
          actions: [
            IconButton(
              key: const ValueKey('people-add'),
              tooltip: l10n.peopleAdd,
              icon: const AppIcon(AppIcons.personAdd),
              onPressed: add,
            ),
          ],
          children: [
            if (snapshot.hasData && people.isEmpty)
              AppGroup(
                footer: l10n.peopleEmpty,
                children: [
                  AppRow(
                    key: const ValueKey('people-add-first'),
                    icon: AppIcons.cake,
                    iconColor: birthdayColor,
                    title: l10n.peopleAdd,
                    tone: AppRowTone.accent,
                    onTap: add,
                  ),
                ],
              )
            else if (people.isNotEmpty)
              AppGroup(
                children: [
                  for (final p in people)
                    _PersonRow(
                      person: p,
                      next: next[p.id],
                      today: now,
                      format: format,
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.person,
    required this.next,
    required this.today,
    required this.format,
  });

  final Person person;
  final Birthday? next;
  final DateTime today;
  final CalendarFormat format;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final details = person.detailsOn(today);
    final birthday = next;
    return AppRow(
      key: ValueKey('person-${person.id}'),
      leading: CircleAvatar(
        radius: 16,
        backgroundColor: birthdayColor.withValues(alpha: 0.15),
        child: Text(
          person.name.characters.first.toUpperCase(),
          style: const TextStyle(
            color: birthdayColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      title: person.name,
      subtitle: [
        l10n.personAge(ageText(details.age.years, l10n.localeName)),
        l10n.birthAnimal(details.sign.name),
        ?person.relation,
      ].join(' · '),
      value: birthday == null ? null : _until(l10n, birthday.date, today),
      chevron: true,
      onTap: () => GoRouter.of(context).push(_peoplePath('/${person.id}')),
    );
  }
}

/// One person: their birth date in both calendars, sign and Mahabote, age,
/// and next birthdays. Edit and delete from here.
class PersonPage extends StatelessWidget {
  const PersonPage({super.key, required this.id, this.today});

  final int id;

  /// Today; now when null.
  final DateTime? today;

  Future<void> _delete(BuildContext context, Person person) async {
    final l10n = AppLocalizations.of(context)!;
    final router = GoRouter.of(context);
    final yes = await showAppConfirm(
      context: context,
      title: l10n.personDeleteQuestion(person.name),
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!yes) return;
    await peopleRepository?.remove(person.id);
    if (router.canPop()) router.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final now = DateUtils.dateOnly(today ?? DateTime.now());
    return StreamBuilder<Person?>(
      stream: peopleRepository?.watchOne(id),
      builder: (context, snapshot) {
        final person = snapshot.data;
        if (person == null) {
          return AppPage(
            title: l10n.peopleTitle,
            previousTitle: l10n.peopleTitle,
            children: const [],
          );
        }
        final details = person.detailsOn(now);
        final d = details.date;
        String t(String key) => format.translate(key);
        final weekday = format.weekday(person.birth);
        final age = details.age;
        return AppPage(
          title: person.name,
          previousTitle: l10n.peopleTitle,
          actions: [
            IconButton(
              key: const ValueKey('person-edit'),
              tooltip: l10n.edit,
              icon: const AppIcon(AppIcons.edit),
              onPressed: () =>
                  GoRouter.of(context).push(_peoplePath('/$id/edit')),
            ),
          ],
          children: [
            AppGroup(
              children: [
                Padding(
                  key: const ValueKey('person-summary'),
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.birthBornOn(weekday),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: context.tokens.label,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${l10n.birthAnimal(details.sign.name)} · '
                        '${l10n.birthPlanet(details.sign.name)}'
                        '${person.relation == null ? '' : ' · ${person.relation}'}',
                        style: TextStyle(
                          fontSize: 14,
                          color: context.tokens.secondaryLabel,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppGroup(
              children: [
                AppRow(
                  title: l10n.birthDate,
                  value:
                      '${format.dayMonth(person.birth)} '
                      '${format.westernNumber(person.birth.year)}',
                ),
                AppRow(
                  title: l10n.converterMyanmarDate,
                  subtitle: format.myanmar(d.myanmar, '&y &M &P &f'),
                ),
                AppRow(title: l10n.mahabote, value: t(d.mahabote)),
                AppRow(
                  key: const ValueKey('person-age'),
                  title: l10n.birthAge,
                  value: l10n.personAge(ageText(age.years, l10n.localeName)),
                ),
              ],
            ),
            AppGroup(
              footer: person.celebrates.keepsMyanmar
                  ? l10n.birthMyanmarFooter
                  : null,
              children: [
                for (final b in person.nextBirthdays(now))
                  AppRow(
                    key: ValueKey('person-next-${b.kind.name}'),
                    icon: AppIcons.cake,
                    iconColor: birthdayColor,
                    title: b.kind == BirthdayKind.western
                        ? l10n.birthNextBirthday
                        : l10n.birthMyanmarBirthday,
                    subtitle: [
                      if (b.kind == BirthdayKind.myanmar)
                        _myanmarDate(format, b.date, '&M &P &f'),
                      '${format.fullDate(b.date)} · '
                          '${_until(l10n, b.date, now)}',
                    ].join('\n'),
                    value: l10n.personTurns(ageText(b.turns, l10n.localeName)),
                    chevron: true,
                    onTap: () => GoRouter.of(context).push(
                      '${RoutePaths.views}/${RoutePaths.dayView}',
                      extra: b.date,
                    ),
                  ),
              ],
            ),
            if (countdownPins != null)
              AppGroup(
                children: [
                  CountdownPinRow(
                    kind: CountdownPinKind.birthday,
                    ref: '${person.id}',
                    title: l10n.countdownPin,
                    subtitle: l10n.countdownPinSubtitle,
                  ),
                ],
              ),
            AppGroup(
              children: [
                AppRow(
                  key: const ValueKey('person-delete'),
                  title: l10n.delete,
                  tone: AppRowTone.destructive,
                  onTap: () => _delete(context, person),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Adds someone, or with [id] edits them.
class PersonFormPage extends StatefulWidget {
  const PersonFormPage({super.key, this.id});

  final int? id;

  @override
  State<PersonFormPage> createState() => _PersonFormPageState();
}

class _PersonFormPageState extends State<PersonFormPage> {
  final _name = TextEditingController();
  final _relation = TextEditingController();
  late DateTime _birth = DateTime(DateTime.now().year - 30, 1, 1);
  var _afternoon = false;
  var _celebrates = Celebrates.both;
  var _remind = true;
  var _loaded = false;

  @override
  void initState() {
    super.initState();
    _name.addListener(() => setState(() {}));
    final id = widget.id;
    if (id == null) {
      _loaded = true;
      return;
    }
    peopleRepository?.watchOne(id).first.then((p) {
      if (!mounted || p == null) return;
      setState(() {
        _name.text = p.name;
        _relation.text = p.relation ?? '';
        _birth = p.birth;
        _afternoon = p.afternoon;
        _celebrates = p.celebrates;
        _remind = p.remind;
        _loaded = true;
      });
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _relation.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repo = peopleRepository;
    final router = GoRouter.of(context);
    if (repo == null) return;
    final id = widget.id;
    if (id == null) {
      await repo.add(
        name: _name.text,
        birth: _birth,
        afternoon: _afternoon,
        relation: _relation.text,
        celebrates: _celebrates,
        remind: _remind,
      );
    } else {
      await repo.change(
        id,
        name: _name.text,
        birth: _birth,
        afternoon: _afternoon,
        relation: _relation.text,
        celebrates: _celebrates,
        remind: _remind,
      );
    }
    if (router.canPop()) router.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final t = context.tokens;
    InputDecoration field(String hint) => InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: t.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
    final canSave = _loaded && _name.text.trim().isNotEmpty;
    return AppPage(
      title: widget.id == null ? l10n.personNew : l10n.personEdit,
      previousTitle: l10n.peopleTitle,
      largeTitle: false,
      actions: [
        TextButton(
          key: const ValueKey('person-save'),
          onPressed: canSave ? _save : null,
          child: Text(l10n.save),
        ),
      ],
      children: [
        TextField(
          key: const ValueKey('person-name'),
          controller: _name,
          textCapitalization: TextCapitalization.words,
          style: TextStyle(color: t.label),
          decoration: field(l10n.name),
        ),
        AppGroup(
          children: [
            AppRow(
              key: const ValueKey('person-birth'),
              title: l10n.birthDate,
              value:
                  '${format.dayMonth(_birth)} '
                  '${format.westernNumber(_birth.year)}',
              subtitle: _myanmarDate(format, _birth, '&y &M &P &f'),
              chevron: true,
              onTap: () async {
                final picked = await showAppMyanmarDatePicker(
                  context: context,
                  initialDate: _birth,
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  setState(() => _birth = DateUtils.dateOnly(picked));
                }
              },
            ),
          ],
        ),
        // Wednesday has two signs: Mercury before noon, Rahu after.
        if (_birth.weekday == DateTime.wednesday)
          AppSegmented<bool>(
            key: const ValueKey('person-noon'),
            segments: {false: l10n.birthBeforeNoon, true: l10n.birthAfterNoon},
            value: _afternoon,
            onChanged: (v) => setState(() => _afternoon = v),
          ),
        TextField(
          key: const ValueKey('person-relation'),
          controller: _relation,
          textCapitalization: TextCapitalization.sentences,
          style: TextStyle(color: t.label),
          decoration: field(
            '${l10n.personRelation} · ${l10n.personRelationHint}',
          ),
        ),
        AppGroup(
          label: l10n.birthday,
          footer: l10n.personRemindFooter,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: AppSegmented<Celebrates>(
                key: const ValueKey('person-celebrates'),
                segments: {
                  Celebrates.western: l10n.personCelebratesWestern,
                  Celebrates.myanmar: l10n.personCelebratesMyanmar,
                  Celebrates.both: l10n.personCelebratesBoth,
                },
                value: _celebrates,
                onChanged: (v) => setState(() => _celebrates = v),
              ),
            ),
            AppRow(
              title: l10n.personRemind,
              trailing: AppSwitch(
                key: const ValueKey('person-remind'),
                value: _remind,
                onChanged: (v) => setState(() => _remind = v),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The birthdays on [date], in day details; nothing when there are none.
class BirthdayGroup extends StatelessWidget {
  const BirthdayGroup({super.key, required this.date, this.topSpacing = 0});

  final DateTime date;

  /// Space above it, only when there are birthdays.
  final double topSpacing;

  @override
  Widget build(BuildContext context) {
    final repo = peopleRepository;
    final l10n = AppLocalizations.of(context);
    if (repo == null || l10n == null) return const SizedBox.shrink();
    return StreamBuilder<List<Birthday>>(
      stream: repo.watchDay(date),
      builder: (context, snapshot) {
        final birthdays = snapshot.data ?? const <Birthday>[];
        if (birthdays.isEmpty) return const SizedBox.shrink();
        final group = AppGroup(
          label: l10n.birthdays,
          children: [
            for (final b in birthdays)
              AppRow(
                key: ValueKey('birthday-${b.person.id}-${b.kind.name}'),
                icon: AppIcons.cake,
                iconColor: birthdayColor,
                title: b.title(l10n),
                subtitle: b.person.relation,
                value: l10n.personTurns(ageText(b.turns, l10n.localeName)),
                chevron: true,
                onTap: () =>
                    GoRouter.of(context).push(_peoplePath('/${b.person.id}')),
              ),
          ],
        );
        return Padding(
          padding: EdgeInsets.only(top: topSpacing),
          child: group,
        );
      },
    );
  }
}
