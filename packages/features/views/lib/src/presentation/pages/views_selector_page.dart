import 'package:notes/notes.dart' show birthdayColor, meritColor;
import 'package:shared_core/shared_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:holidays/holidays.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import '../../di/views_injection.dart';
import '../bloc/views_bloc.dart';
import '../bloc/views_event.dart';

class ViewsSelectorPage extends StatefulWidget {
  const ViewsSelectorPage({super.key});

  @override
  State<ViewsSelectorPage> createState() => _ViewsSelectorPageState();
}

class _ViewsSelectorPageState extends State<ViewsSelectorPage> {
  final AnalyticsPort _analyticsService = getIt<AnalyticsPort>();
  @override
  void initState() {
    super.initState();
    // Log screen view when page loads
    _analyticsService.logScreenView(
      screenName: 'view_selector',
      screenClass: 'ViewsSelectorPage',
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final year = DateTime.now().year;
    final publicHolidays = HolidayYears.of(
      year,
      context.calendarLanguage,
    ).where((o) => o.entry.officeClosed).length;
    return AppPage(
      title: l10n?.views ?? 'Views',
      children: [
        AppGroup(
          label: l10n?.viewsCalendarGroup,
          children: [
            AppRow(
              icon: AppIcons.monthView,
              iconColor: const Color(0xFF2F5BEA),
              title: l10n?.year_view ?? 'Year View',
              subtitle:
                  l10n?.viewsYearViewSubtitle ??
                  'All 12 months with holiday counts',
              chevron: true,
              onTap: () {
                context.read<ViewsBloc>().add(
                  LoadYearView(DateTime.now().year),
                );
                context.go('/views/year');
              },
            ),
            AppRow(
              icon: AppIcons.weekView,
              iconColor: const Color(0xFF16A3B0),
              title: l10n?.week_view ?? 'Week View',
              subtitle:
                  l10n?.viewsWeekViewSubtitle ??
                  'Seven days with Myanmar dates and the moon',
              chevron: true,
              onTap: () {
                context.read<ViewsBloc>().add(LoadWeekView(DateTime.now()));
                context.go('/views/week');
              },
            ),
            AppRow(
              key: const ValueKey('views-myanmar-month-row'),
              icon: AppIcons.moon,
              iconColor: const Color(0xFFB7700B),
              title: l10n?.viewsMyanmarMonth ?? 'Myanmar Month',
              subtitle:
                  l10n?.viewsMyanmarMonthSubtitle ??
                  'The month by waxing and waning fortnight',
              chevron: true,
              onTap: () => context.go(
                '${RoutePaths.views}/${RoutePaths.myanmarMonthView}',
              ),
            ),
            AppRow(
              key: const ValueKey('views-agenda-row'),
              icon: AppIcons.agenda,
              iconColor: const Color(0xFF0E8C88),
              title: l10n?.viewsAgenda ?? 'Agenda',
              subtitle:
                  l10n?.viewsAgendaSubtitle ??
                  'Holidays, Sabbath, moon days and your events ahead',
              chevron: true,
              onTap: () =>
                  context.go('${RoutePaths.views}/${RoutePaths.agendaView}'),
            ),
            AppRow(
              icon: AppIcons.calendar,
              iconColor: const Color(0xFF8E6CEF),
              title: l10n?.day_view ?? 'Day View',
              subtitle:
                  l10n?.viewsDayViewSubtitle ?? 'Everything about one day',
              chevron: true,
              onTap: () => context.go('/views/day'),
            ),
            AppRow(
              key: const ValueKey('views-lent'),
              icon: AppIcons.moon,
              iconColor: context.tokens.sabbath,
              title: l10n?.lentTitle ?? 'Buddhist Lent',
              subtitle: l10n?.lentViewsSubtitle,
              chevron: true,
              onTap: () => context.go('${RoutePaths.views}/${RoutePaths.lent}'),
            ),
            AppRow(
              key: const ValueKey('views-people'),
              icon: AppIcons.cake,
              iconColor: birthdayColor,
              title: l10n?.peopleTitle ?? 'People',
              subtitle: l10n?.peopleViewsSubtitle,
              chevron: true,
              onTap: () =>
                  context.go('${RoutePaths.views}/${RoutePaths.people}'),
            ),
            AppRow(
              key: const ValueKey('views-merit'),
              icon: AppIcons.merit,
              iconColor: const Color(0xFFD4881C),
              title: l10n?.meritDiaryTitle ?? 'Merit diary',
              subtitle: l10n?.meritViewsSubtitle,
              chevron: true,
              onTap: () =>
                  context.go('${RoutePaths.views}/${RoutePaths.merit}'),
            ),
            AppRow(
              key: const ValueKey('views-sabbath-practice'),
              icon: AppIcons.meditation,
              iconColor: meritColor,
              title: l10n?.sabbathPractice ?? 'Sabbath practice',
              subtitle: l10n?.sabbathPracticeSubtitle,
              chevron: true,
              onTap: () => context.go(
                '${RoutePaths.views}/${RoutePaths.sabbathPractice}',
              ),
            ),
            AppRow(
              key: const ValueKey('views-notes'),
              icon: AppIcons.note,
              iconColor: const Color(0xFFE0A21B),
              title: l10n?.notesTitle ?? 'Notes',
              subtitle: l10n?.notesViewsSubtitle,
              chevron: true,
              onTap: () =>
                  context.go('${RoutePaths.views}/${RoutePaths.notes}'),
            ),
          ],
        ),
        AppGroup(
          label: l10n?.viewsExploreGroup,
          footer: l10n?.holidaysViewsFooter(publicHolidays, '$year'),
          children: [
            AppRow(
              key: const ValueKey('views-holidays'),
              icon: AppIcons.starFilled,
              iconColor: const Color(0xFFE5383B),
              title: l10n?.holidays ?? 'Holidays',
              subtitle: l10n?.holidaysViewsSubtitle,
              value: '$publicHolidays',
              chevron: true,
              onTap: () => context.go(RoutePaths.holidaysPath()),
            ),
            AppRow(
              key: const ValueKey('views-good-days'),
              icon: AppIcons.sparkles,
              iconColor: const Color(0xFF2F9E5B),
              title: l10n?.goodDaysTitle ?? 'Good days',
              subtitle: l10n?.goodDaysViewsSubtitle,
              chevron: true,
              onTap: () =>
                  context.go('${RoutePaths.views}/${RoutePaths.goodDays}'),
            ),
          ],
        ),
      ],
    );
  }
}
