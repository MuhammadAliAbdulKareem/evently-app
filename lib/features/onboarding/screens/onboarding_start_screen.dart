import 'package:country_flags/country_flags.dart';
import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/core/widgets/settings_toggle_row.dart';
import 'package:evently_app/features/onboarding/widgets/onboarding_header.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingStartScreen extends StatelessWidget {
  const OnboardingStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsCubit = context.read<SettingsCubit>();
    final settingsState = context.watch<SettingsCubit>().state;
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const OnboardingHeader(),
              Expanded(
                child: Image.asset(
                  isDark
                      ? AppAssets.onboardingDarkLogo1
                      : AppAssets.onboardingLightLogo1,
                  fit: BoxFit.contain,
                ),
              ),

              Text(
                localizations.personalizeTitle,
                style: AppStyles.inter20(context).copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                localizations.personalizeDescription,
                style: AppStyles.inter16(context),
              ),
              const SizedBox(height: 24),

              // Language Row
              SettingsToggleRow(
                title: localizations.language,
                currentValue: settingsState.locale.languageCode == 'en',
                indicatorColor: Colors.transparent,
                onChanged: (v) {
                  settingsCubit.changeLanguage(v ? 'en' : 'ar');
                },
                iconBuilder: (value) => Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.colorScheme.primary,
                      width: 3,
                    ),
                  ),
                  child: ClipOval(
                    child: CountryFlag.fromCountryCode(value ? 'US' : 'EG'),
                  ),
                ),
                textBuilder: (value) => Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: ClipOval(
                    child: CountryFlag.fromCountryCode(value ? 'EG' : 'US'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Theme Row
              SettingsToggleRow(
                title: localizations.theme,
                currentValue: !isDark,
                onChanged: (v) {
                  settingsCubit.changeTheme(
                    v ? ThemeMode.light : ThemeMode.dark,
                  );
                },
                iconBuilder: (value) => Icon(
                  value ? Icons.sunny : Icons.nightlight_round,
                  color: theme.colorScheme.onPrimary,
                  size: 28,
                ),
                textBuilder: (value) => Icon(
                  value ? Icons.nightlight_round : Icons.sunny,
                  color: theme.colorScheme.primary,
                  size: 28,
                ),
              ),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(double.maxFinite, 56),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: AppStyles.inter20(
                    context,
                  ).copyWith(fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(localizations.letsStart),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
