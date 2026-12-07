import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'navbar.dart';

class NavDrawer extends StatelessWidget {
  final List<NavBarItemData> navItems;
  final String activeSection;
  final Function(String sectionKey) onNavItemTap;

  const NavDrawer({
    super.key,
    required this.navItems,
    required this.activeSection,
    required this.onNavItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ClipRect(
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            color: AppColors.surfaceSecondary.withValues(alpha: 0.95),
            child: SafeArea(
              child: Column(
                children: [
                  // Drawer Header
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: AppTextStyles.subtitle1.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            children: [
                              TextSpan(text: '<', style: TextStyle(color: AppColors.accent)),
                              const TextSpan(text: 'Abhishek '),
                              TextSpan(text: '/>', style: TextStyle(color: AppColors.primaryLight)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          color: AppColors.textPrimary,
                          tooltip: 'Close navigation menu',
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  const SizedBox(height: 12),

                  // Navigation Links List
                  Expanded(
                    child: ListView.builder(
                      itemCount: navItems.length,
                      itemBuilder: (context, index) {
                        final item = navItems[index];
                        final bool isActive = activeSection == item.sectionKey;

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: isActive
                                    ? AppColors.primary.withValues(alpha: 0.4)
                                    : Colors.transparent,
                              ),
                            ),
                            tileColor: isActive
                                ? AppColors.primary.withValues(alpha: 0.15)
                                : Colors.transparent,
                            title: Text(
                              item.label,
                              style: AppTextStyles.button.copyWith(
                                color: isActive ? AppColors.accent : AppColors.textPrimary,
                                fontSize: 16,
                              ),
                            ),
                            trailing: isActive
                                ? const Icon(Icons.chevron_right_rounded, color: AppColors.accent)
                                : null,
                            onTap: () {
                              Navigator.of(context).pop();
                              onNavItemTap(item.sectionKey);
                            },
                          ),
                        );
                      },
                    ),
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
