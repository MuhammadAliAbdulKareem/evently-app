import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/core/utils/string_extensions.dart';
import 'package:flutter/material.dart';

class EventDateBadge extends StatelessWidget {
  const EventDateBadge({super.key, required this.day, required this.month});

  final int day;
  final String month;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final displayDay = isArabic ? '$day'.replaceArabicNumber : '$day';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.transparent
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            displayDay,
            style: AppStyles.inter20(context).copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
          Text(
            month,
            style: AppStyles.inter14(context).copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
