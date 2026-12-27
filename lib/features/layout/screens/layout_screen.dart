import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/constants/app_colors.dart';
import 'package:evently_app/features/home/screens/home_tab.dart';
import 'package:evently_app/features/love/screens/love_tab.dart';
import 'package:evently_app/features/profile/screens/profile_tab.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _tabs = [
    HomeTab(),
    Center(child: Text('Map')),
    LoveTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final navTheme = theme.bottomNavigationBarTheme;
    final activeColor = navTheme.selectedItemColor ?? Colors.white;
    final inactiveColor =
        navTheme.unselectedItemColor ?? Colors.white.withValues(alpha: 0.7);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _tabs,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: isDark
              ? Border(
                  top: BorderSide(
                    color: DarkColors.cream.withValues(alpha: 0.2),
                    width: 1,
                  ),
                )
              : null,
        ),
        child: BottomAppBar(
          notchMargin: 6,
          padding: EdgeInsets.zero,
          height: 68,
          child: Row(
            children: [
              _NavBarItem(
                label: l.home,
                isSelected: _selectedIndex == 0,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                onTap: () => setState(() => _selectedIndex = 0),
                iconBuilder: (color, selected) => SvgPicture.asset(
                  selected
                      ? AppAssets.homeIconFilled
                      : AppAssets.homeIconOutlined,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                ),
              ),
              _NavBarItem(
                label: l.map,
                isSelected: _selectedIndex == 1,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                onTap: () => setState(() => _selectedIndex = 1),
                iconBuilder: (color, selected) => Icon(
                  selected ? Icons.location_on : Icons.location_on_outlined,
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 56),
              _NavBarItem(
                label: l.love,
                isSelected: _selectedIndex == 2,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                onTap: () => setState(() => _selectedIndex = 2),
                iconBuilder: (color, selected) => Icon(
                  selected ? Icons.favorite : Icons.favorite_outline,
                  color: color,
                  size: 24,
                ),
              ),
              _NavBarItem(
                label: l.profile,
                isSelected: _selectedIndex == 3,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
                onTap: () => setState(() => _selectedIndex = 3),
                iconBuilder: (color, selected) => SvgPicture.asset(
                  selected
                      ? AppAssets.profileIconFilled
                      : AppAssets.profileIconOutlined,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
    required this.iconBuilder,
  });

  final String label;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;
  final Widget Function(Color color, bool selected) iconBuilder;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? activeColor : inactiveColor;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconBuilder(color, isSelected),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
