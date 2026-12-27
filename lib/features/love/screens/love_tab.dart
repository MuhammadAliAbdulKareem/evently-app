import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/home/widgets/event_card.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoveTab extends StatelessWidget {
  const LoveTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final eventsProvider = context.watch<EventsProvider>();
    final favoriteEvents = eventsProvider.favoriteEvents;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l.love,
          style: AppStyles.inter24(context).copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: favoriteEvents.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_outline,
                    size: 80,
                    color: theme.colorScheme.primary.withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l.noEventsFound,
                    style: AppStyles.inter16(context).copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteEvents.length,
              itemBuilder: (context, index) {
                return EventCard(event: favoriteEvents[index]);
              },
            ),
    );
  }
}
