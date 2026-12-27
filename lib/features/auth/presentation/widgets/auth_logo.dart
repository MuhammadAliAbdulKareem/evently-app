import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        Image.asset(
          AppAssets.eventlyIcon,
          color: primary,
          height: 112,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 8),
        Text(
          'Evently',
          style: AppStyles.jockeyOne36(context),
        ),
      ],
    );
  }
}
