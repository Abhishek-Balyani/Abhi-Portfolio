import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class NavBarItemData {
  final String label;
  final String sectionKey;

  const NavBarItemData({required this.label, required this.sectionKey});
}

class NavBar extends StatelessWidget {
  final List<NavBarItemData> navItems;
  final String activeSection;
  final Function(String sectionKey) onNavItemTap;
  final bool isScrolled;

  const NavBar({
    super.key,
    required this.navItems,
    required this.activeSection,
    required this.onNavItemTap,
    this.isScrolled = false,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth <= AppBreakpoints.tabletMax;

    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: isScrolled ? AppColors.surfaceSecondary.withValues(alpha: 0.85) : AppColors.background.withValues(alpha: 0.6),
            border: Border(
              bottom: BorderSide(
                color: isScrolled ? AppColors.primary.withValues(alpha: 0.2) : AppColors.glassBorder,
                width: 1,
              ),
            ),
            boxShadow: isScrolled
                ? const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: AppBreakpoints.maxContentWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo / Brand
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => onNavItemTap('hero'),
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.subtitle1.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 22,
                          ),
                          children: [
                            TextSpan(text: '<', style: TextStyle(color: AppColors.accent)),
                            const TextSpan(text: 'Abhishek '),
                            TextSpan(text: '/>', style: TextStyle(color: AppColors.primaryLight)),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Desktop Navigation Links
                  if (!isMobile)
                    Row(
                      children: navItems.map((item) {
                        final bool isActive = activeSection == item.sectionKey;

                        return Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: _NavBarLink(
                            label: item.label,
                            isActive: isActive,
                            onTap: () => onNavItemTap(item.sectionKey),
                          ),
                        );
                      }).toList(),
                    )
                  // Mobile Hamburger Menu Button
                  else
                    IconButton(
                      icon: const Icon(Icons.menu_rounded, size: 28),
                      color: AppColors.textPrimary,
                      tooltip: 'Open navigation menu',
                      onPressed: () {
                        try {
                          Scaffold.of(context).openEndDrawer();
                        } catch (_) {}
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarLink extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavBarLink> createState() => _NavBarLinkState();
}

class _NavBarLinkState extends State<_NavBarLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.primary.withValues(alpha: 0.15)
                : (_isHovered ? AppColors.surface : Colors.transparent),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: widget.isActive
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : (_isHovered ? AppColors.glassBorder : Colors.transparent),
            ),
          ),
          child: Text(
            widget.label,
            style: AppTextStyles.button.copyWith(
              color: widget.isActive
                  ? AppColors.accent
                  : (_isHovered ? AppColors.textPrimary : AppColors.textSecondary),
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
