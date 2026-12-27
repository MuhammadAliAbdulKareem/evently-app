import 'package:evently_app/core/providers/settings_provider.dart';
import 'package:evently_app/core/widgets/selection_bottom_sheet.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.read<SettingsProvider>();
    final localizations = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SelectionBottomSheet(
      items: [
        SelectionItem(
          title: localizations.light,
          isSelected: !isDark,
          onTap: () => settingsProvider.changeTheme(ThemeMode.light),
        ),
        SelectionItem(
          title: localizations.dark,
          isSelected: isDark,
          onTap: () => settingsProvider.changeTheme(ThemeMode.dark),
        ),
      ],
    );
  }
}
