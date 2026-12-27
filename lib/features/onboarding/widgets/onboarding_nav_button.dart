import 'package:flutter/material.dart';

class OnboardingNavButton extends StatelessWidget {
  const OnboardingNavButton({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = onPressed != null;
    return IconButton(
      onPressed: onPressed,
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isEnabled
                ? theme.colorScheme.primary
                : theme.colorScheme.primary.withAlpha(76),
          ),
        ),
        child: Icon(
          icon,
          color: isEnabled
              ? theme.colorScheme.primary
              : theme.colorScheme.primary.withAlpha(76),
        ),
      ),
    );
  }
}
