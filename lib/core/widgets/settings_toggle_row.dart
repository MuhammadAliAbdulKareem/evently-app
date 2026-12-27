import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';

class SettingsToggleRow extends StatelessWidget {
  final String title;
  final bool currentValue;
  final ValueChanged<bool> onChanged;
  final Widget Function(bool value) iconBuilder;
  final Widget Function(bool value) textBuilder;
  final Color? indicatorColor;

  const SettingsToggleRow({
    super.key,
    required this.title,
    required this.currentValue,
    required this.onChanged,
    required this.iconBuilder,
    required this.textBuilder,
    this.indicatorColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppStyles.inter24(context).copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        AnimatedToggleSwitch<bool>.dual(
          current: currentValue,
          first: true,
          second: false,
          spacing: 0.0,
          borderWidth: 3,
          style: ToggleStyle(
            borderColor: theme.colorScheme.primary,
            indicatorColor: indicatorColor ?? theme.colorScheme.primary,
            backgroundColor: Colors.transparent,
          ),
          height: 40,
          onChanged: onChanged,
          iconBuilder: iconBuilder,
          textBuilder: textBuilder,
        ),
      ],
    );
  }
}
