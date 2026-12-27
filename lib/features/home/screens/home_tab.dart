import 'package:evently_app/core/constants/app_colors.dart';
import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/core/utils/size_config.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/home/widgets/category_chip.dart';
import 'package:evently_app/features/home/widgets/event_card.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final settingsCubit = context.read<SettingsCubit>();
    final settingsState = context.watch<SettingsCubit>().state;
    final authState = context.watch<AuthCubit>().state;
    final userName =
        authState is AuthAuthenticated ? authState.user.name : 'Evently User';
    final eventsProvider = context.watch<EventsProvider>();
    final isDark = theme.brightness == Brightness.dark;

    final headerBgColor =
        isDark ? DarkColors.background : theme.colorScheme.primary;
    final headerFgColor = isDark ? DarkColors.cream : theme.colorScheme.onPrimary;
    final langPillBg = isDark ? DarkColors.cream : theme.colorScheme.onPrimary;
    final langPillFg =
        isDark ? DarkColors.background : theme.colorScheme.primary;

    final List<Map<String, dynamic>> categories = [
      {'id': 'all', 'label': l.all, 'icon': Icons.all_inclusive_rounded},
      {'id': 'sport', 'label': l.sport, 'icon': Icons.directions_bike_outlined},
      {'id': 'birthday', 'label': l.birthday, 'icon': Icons.cake_outlined},
      {'id': 'meeting', 'label': l.meeting, 'icon': Icons.groups_outlined},
      {'id': 'holiday', 'label': l.holiday, 'icon': Icons.beach_access_outlined},
      {'id': 'exhibition', 'label': l.exhibition, 'icon': Icons.museum_outlined},
      {'id': 'gaming', 'label': l.gaming, 'icon': Icons.sports_esports_outlined},
      {'id': 'workshop', 'label': l.workshop, 'icon': Icons.handyman_outlined},
      {'id': 'bookClub', 'label': l.bookClub, 'icon': Icons.menu_book_outlined},
    ];

    final filteredEvents = eventsProvider.filteredEvents;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: headerBgColor,
        toolbarHeight: 0,
      ),
      body: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            decoration: BoxDecoration(
              color: headerBgColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: welcome + theme & language controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.welcomeBack,
                          style: AppStyles.inter14(context).copyWith(
                            color: headerFgColor.withValues(alpha: 0.85),
                          ),
                        ),
                        Text(
                          userName,
                          style: AppStyles.inter24(context).copyWith(
                            color: headerFgColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 28.sp(context),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        // Toggle Theme Icon
                        GestureDetector(
                          onTap: () {
                            settingsCubit.changeTheme(
                              isDark ? ThemeMode.light : ThemeMode.dark,
                            );
                          },
                          child: Icon(
                            isDark
                                ? Icons.nightlight_round
                                : Icons.wb_sunny_outlined,
                            color: headerFgColor,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Toggle Language Pill
                        GestureDetector(
                          onTap: () {
                            final current = settingsState.locale.languageCode;
                            settingsCubit.changeLanguage(
                              current == 'en' ? 'ar' : 'en',
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: langPillBg,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              settingsState.locale.languageCode.toUpperCase(),
                              style: AppStyles.inter14(context).copyWith(
                                color: langPillFg,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Location row
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: headerFgColor,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Cairo, Egypt',
                      style: AppStyles.inter14(context).copyWith(
                        color: headerFgColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Category chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((cat) {
                      final isSelected =
                          eventsProvider.selectedCategoryId == cat['id'];
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: CategoryChip(
                          label: cat['label'] as String,
                          icon: cat['icon'] as IconData,
                          isSelected: isSelected,
                          onTap: () => eventsProvider.setSelectedCategory(
                            cat['id'] as String,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          // ── Events list ─────────────────────────────────────────────
          Expanded(
            child: filteredEvents.isEmpty
                ? Center(
                    child: Text(
                      l.noEventsFound,
                      style: AppStyles.inter16(context).copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredEvents.length,
                    itemBuilder: (context, index) {
                      return EventCard(event: filteredEvents[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
