import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/features/onboarding/widgets/onboarding_header.dart';
import 'package:evently_app/features/onboarding/widgets/onboarding_item.dart';
import 'package:evently_app/features/onboarding/widgets/onboarding_nav_button.dart';
import 'package:evently_app/features/onboarding/widgets/page_indicator_dots.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l = AppLocalizations.of(context)!;
    final List<OnboardingItem> pages = [
      OnboardingItem(
        image: isDark
            ? AppAssets.onboardingDarkLogo2
            : AppAssets.onboardingLightLogo2,
        title: l.onboardingTitle1,
        description: l.onboardingDesc1,
      ),
      OnboardingItem(
        image: isDark
            ? AppAssets.onboardingDarkLogo3
            : AppAssets.onboardingLightLogo3,
        title: l.onboardingTitle2,
        description: l.onboardingDesc2,
      ),
      OnboardingItem(
        image: isDark
            ? AppAssets.onboardingDarkLogo4
            : AppAssets.onboardingLightLogo4,
        title: l.onboardingTitle3,
        description: l.onboardingDesc3,
      ),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const OnboardingHeader(),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
                  OnboardingNavButton(
                    icon: Icons.arrow_back,
                    onPressed: _currentIndex > 0
                        ? () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            )
                        : null,
                  ),

                  // Indicator
                  PageIndicatorDots(
                    count: pages.length,
                    currentIndex: _currentIndex,
                  ),

                  // Next Button
                  OnboardingNavButton(
                    icon: Icons.arrow_forward,
                    onPressed: () async {
                      if (_currentIndex == pages.length - 1) {
                        await context
                            .read<SettingsCubit>()
                            .completeOnboarding();
                        if (!context.mounted) return;
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.layout,
                        );
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
