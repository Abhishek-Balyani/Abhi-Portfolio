import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/constants/app_spacing.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/url_helper.dart';
import '../models/portfolio_data.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/responsive_layout.dart';
import '../widgets/common/section_container.dart';
import '../widgets/common/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.surfaceSecondary,
      child: Column(
        children: [
          const SectionTitle(
            tag: 'ABOUT ME',
            title: 'Engineering High-Performance Mobile Apps',
            subtitle:
                'Passionate Flutter Engineer dedicated to building scalable cross-platform mobile apps with clean architecture.',
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.xxl),

          ResponsiveLayout(
            desktop: (context) => Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: _buildIllustrationGraphic(context)),
                const SizedBox(width: AppSpacing.xxl),
                Expanded(flex: 7, child: _buildAboutDetails(context)),
              ],
            ),
            mobile: (context) => Column(
              children: [
                _buildIllustrationGraphic(context),
                const SizedBox(height: AppSpacing.xl),
                _buildAboutDetails(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIllustrationGraphic(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.glassBorder, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primaryGlow,
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
              ),
              child: const FaIcon(
                FontAwesomeIcons.code,
                size: 56,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Abhishek Balyani',
              style: AppTextStyles.h3.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 6),
            Text(
              'Flutter & Mobile Specialist',
              style: AppTextStyles.subtitle2.copyWith(color: AppColors.accent),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),

            // Stat Counter Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatCounterItem(value: '7+', label: 'Mobile Apps'),
                _StatCounterItem(value: '2+', label: 'Yrs Experience'),
                _StatCounterItem(value: '100%', label: 'Quality Code'),
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 600.ms)
        .slideY(begin: 0.1, end: 0);
  }

  Widget _buildAboutDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          PortfolioData.aboutTitle,
          style: AppTextStyles.h3.copyWith(color: AppColors.textPrimary),
        )
            .animate()
            .fadeIn(delay: 300.ms, duration: 500.ms),

        const SizedBox(height: AppSpacing.md),

        Text(
          PortfolioData.aboutBio,
          style: AppTextStyles.bodyLarge.copyWith(height: 1.6),
        )
            .animate()
            .fadeIn(delay: 400.ms, duration: 600.ms),

        const SizedBox(height: AppSpacing.xl),

        // Quick Facts Grid Cards
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: PortfolioData.quickFacts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: ResponsiveLayout.isMobile(context) ? 1 : 2,
            mainAxisExtent: 80,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final fact = PortfolioData.quickFacts[index];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(fact.icon, size: 20, color: AppColors.accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          fact.label,
                          style: AppTextStyles.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          fact.value,
                          style: AppTextStyles.button.copyWith(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        )
            .animate()
            .fadeIn(delay: 500.ms, duration: 500.ms),

        const SizedBox(height: AppSpacing.xl),

        // Resume Download Button
        CustomButton(
          text: 'Download Resume (PDF)',
          icon: Icons.download_rounded,
          onPressed: () => UrlHelper.openUrl(PortfolioData.resumeUrl),
        )
            .animate()
            .fadeIn(delay: 600.ms, duration: 500.ms),
      ],
    );
  }
}

class _StatCounterItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatCounterItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.h2.copyWith(
            color: AppColors.accent,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
