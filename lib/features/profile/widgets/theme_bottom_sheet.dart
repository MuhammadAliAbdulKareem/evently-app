import 'package:evently_app/core/widgets/selection_bottom_sheet.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsCubit = context.read<SettingsCubit>();
    final localizations = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SelectionBottomSheet(
      items: [
        SelectionItem(
          title: localizations.light,
          isSelected: !isDark,
          onTap: () => settingsCubit.changeTheme(ThemeMode.light),
        ),
        SelectionItem(
          title: localizations.dark,
          isSelected: isDark,
          onTap: () => settingsCubit.changeTheme(ThemeMode.dark),
        ),
      ],
    );
  }
}
