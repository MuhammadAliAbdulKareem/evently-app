import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/home/widgets/event_date_badge.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;
    final bgImage = isDark ? event.bgImageDark : event.bgImageLight;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 204,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.primary, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background image (already includes event illustration & title)
          Positioned.fill(
            child: Image.asset(bgImage, fit: BoxFit.cover),
          ),
          // Date badge (RTL-aware)
          PositionedDirectional(
            top: 8,
            start: 8,
            child: EventDateBadge(
              day: event.day,
              month: event.getMonth(locale),
            ),
          ),
          // Bottom info bar
          PositionedDirectional(
            bottom: 8,
            start: 8,
            end: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? theme.scaffoldBackgroundColor
                    : theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      event.localizedDescription(l),
                      style: AppStyles.inter14(context).copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      context.read<EventsProvider>().toggleFavorite(event.id);
                    },
                    child: Icon(
                      event.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
