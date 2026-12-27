import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:country_flags/country_flags.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthLanguageToggle extends StatelessWidget {
  const AuthLanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsCubit = context.read<SettingsCubit>();
    final isEnglish =
        context.watch<SettingsCubit>().state.locale.languageCode == 'en';

    return Center(
      child: AnimatedToggleSwitch<bool>.dual(
        current: isEnglish,
        first: true,
        second: false,
        spacing: 0.0,
        borderWidth: 2.5,
        height: 36,
        style: ToggleStyle(
          borderColor: theme.colorScheme.primary,
          indicatorColor: Colors.transparent,
          backgroundColor: Colors.transparent,
        ),
        onChanged: (value) => settingsCubit.changeLanguage(value ? 'en' : 'ar'),
        iconBuilder: (value) => Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: theme.colorScheme.primary, width: 2.5),
          ),
          child: ClipOval(
            child: CountryFlag.fromCountryCode(value ? 'US' : 'EG'),
          ),
        ),
        textBuilder: (value) => Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: ClipOval(
            child: CountryFlag.fromCountryCode(value ? 'EG' : 'US'),
          ),
        ),
      ),
    );
  }
}
