import 'package:evently_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.onPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: theme.colorScheme.onPrimary, width: 1.5),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppStyles.inter14(context).copyWith(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
