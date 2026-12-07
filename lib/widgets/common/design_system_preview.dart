import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'custom_button.dart';
import 'responsive_layout.dart';
import 'section_container.dart';
import 'section_title.dart';

class DesignSystemPreviewScreen extends StatelessWidget {
  const DesignSystemPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Portfolio Design System Review'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.border, height: 1),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Text(
                  ResponsiveLayout.getBreakpointName(context),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Section 1: Header / SectionTitle Demo
            const SectionContainer(
              child: SectionTitle(
                tag: 'DESIGN SYSTEM V1.0',
                title: 'Portfolio Design Tokens & Components',
                subtitle:
                    'Light mode theme baseline, typography hierarchy (Outfit & Inter), spacing scale, breakpoints, and core reusable widgets.',
              ),
            ),

            const Divider(),

            // Section 2: Color Palette Swatches
            SectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Color Palette', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _ColorSwatch(name: 'Primary', color: AppColors.primary, hex: '#4F46E5'),
                      _ColorSwatch(name: 'Primary Light', color: AppColors.primaryLight, hex: '#6366F1'),
                      _ColorSwatch(name: 'Accent (Cyan)', color: AppColors.accent, hex: '#06B6D4'),
                      _ColorSwatch(name: 'Accent (Purple)', color: AppColors.accentSecondary, hex: '#8B5CF6'),
                      _ColorSwatch(name: 'Background', color: AppColors.background, hex: '#F8FAFC', border: true),
                      _ColorSwatch(name: 'Surface', color: AppColors.surface, hex: '#FFFFFF', border: true),
                      _ColorSwatch(name: 'Text Primary', color: AppColors.textPrimary, hex: '#0F172A'),
                      _ColorSwatch(name: 'Text Secondary', color: AppColors.textSecondary, hex: '#64748B'),
                      _ColorSwatch(name: 'Border', color: AppColors.border, hex: '#E2E8F0'),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(),

            // Section 3: Typography Scale
            SectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Typography Scale', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Display Header (Outfit 48px Bold)', style: AppTextStyles.h1),
                          const SizedBox(height: AppSpacing.sm),
                          Text('Heading 1 (Outfit 36px Bold)', style: AppTextStyles.h2),
                          const SizedBox(height: AppSpacing.sm),
                          Text('Heading 2 (Outfit 28px Bold)', style: AppTextStyles.h3),
                          const SizedBox(height: AppSpacing.md),
                          Text('Subtitle 1 (Inter 18px Medium) - Modern Flutter Developer Portfolio',
                              style: AppTextStyles.subtitle1),
                          const SizedBox(height: AppSpacing.xs),
                          Text('Body Large (Inter 16px Regular) - Clean architecture and fluid web user interfaces.',
                              style: AppTextStyles.bodyLarge),
                          const SizedBox(height: AppSpacing.xs),
                          Text('Body Medium (Inter 14px Regular) - Subtitle and description copy text for project cards.',
                              style: AppTextStyles.bodyMedium),
                          const SizedBox(height: AppSpacing.xs),
                          Text('Caption (Inter 12px Medium) - Tags, metadata, and timestamps.', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(),

            // Section 4: Buttons & Interactive Components
            SectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Custom Buttons', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      CustomButton(
                        text: 'Primary Action',
                        icon: Icons.rocket_launch,
                        onPressed: () {},
                      ),
                      CustomButton(
                        text: 'Outlined Action',
                        icon: Icons.description_outlined,
                        isOutlined: true,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(),

            // Section 5: Responsive Layout Builder Demo
            SectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Responsive Layout Builder', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.md),
                  ResponsiveLayout(
                    mobile: (context) => Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.phone_iphone, color: Colors.amber),
                          const SizedBox(width: 12),
                          Text('Mobile View (<600px) Active', style: AppTextStyles.bodyLarge),
                        ],
                      ),
                    ),
                    tablet: (context) => Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.tablet_mac, color: Colors.blue),
                          const SizedBox(width: 12),
                          Text('Tablet View (600px - 1024px) Active', style: AppTextStyles.bodyLarge),
                        ],
                      ),
                    ),
                    desktop: (context) => Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF10B981)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.desktop_windows, color: Color(0xFF10B981)),
                          const SizedBox(width: 12),
                          Text('Desktop View (>1024px) Active', style: AppTextStyles.bodyLarge),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 64),
          ],
        ),
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;
  final String hex;
  final bool border;

  const _ColorSwatch({
    required this.name,
    required this.color,
    required this.hex,
    this.border = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border ? AppColors.border : Colors.transparent),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 60,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: border ? Border.all(color: AppColors.border) : null,
            ),
          ),
          const SizedBox(height: 8),
          Text(name, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
          Text(hex, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
