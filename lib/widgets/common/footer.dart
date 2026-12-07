import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/url_helper.dart';
import '../../models/portfolio_data.dart';

class Footer extends StatelessWidget {
  final VoidCallback onBackToTopTap;

  const Footer({
    super.key,
    required this.onBackToTopTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surfaceSecondary,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.maxContentWidth),
          child: Column(
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  // Logo / Branding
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

                  // Back to top button
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: onBackToTopTap,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.primaryGlow,
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Back to Top',
                              style: AppTextStyles.caption.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.arrow_upward_rounded, size: 14, color: AppColors.accent),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  Text(
                    '© ${DateTime.now().year} Abhishek Balyani. Built with Flutter Web & Dart.',
                    style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _FooterSocialIcon(
                        icon: FontAwesomeIcons.github,
                        label: 'GitHub',
                        url: PortfolioData.githubUrl,
                      ),
                      const SizedBox(width: 12),
                      _FooterSocialIcon(
                        icon: FontAwesomeIcons.linkedinIn,
                        label: 'LinkedIn',
                        url: PortfolioData.linkedinUrl,
                      ),
                      const SizedBox(width: 12),
                      _FooterSocialIcon(
                        icon: FontAwesomeIcons.xTwitter,
                        label: 'Twitter / X',
                        url: PortfolioData.twitterUrl,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterSocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;

  const _FooterSocialIcon({
    required this.icon,
    required this.label,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: FaIcon(icon, size: 16),
      color: AppColors.textSecondary,
      tooltip: label,
      hoverColor: AppColors.primary.withValues(alpha: 0.2),
      visualDensity: VisualDensity.compact,
      onPressed: () => UrlHelper.openUrl(url),
    );
  }
}
