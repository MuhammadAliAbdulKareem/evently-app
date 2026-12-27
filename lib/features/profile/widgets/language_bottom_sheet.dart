import 'package:evently_app/core/widgets/selection_bottom_sheet.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsCubit = context.read<SettingsCubit>();
    final currentLang = context.watch<SettingsCubit>().state.locale.languageCode;
    final localizations = AppLocalizations.of(context)!;

    return SelectionBottomSheet(
      items: [
        SelectionItem(
          title: localizations.english,
          isSelected: currentLang == 'en',
          onTap: () => settingsCubit.changeLanguage('en'),
        ),
        SelectionItem(
          title: localizations.arabic,
          isSelected: currentLang == 'ar',
          onTap: () => settingsCubit.changeLanguage('ar'),
        ),
      ],
    );
  }
}
