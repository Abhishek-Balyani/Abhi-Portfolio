import 'dart:async';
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

class HeroSection extends StatelessWidget {
  final VoidCallback onContactTap;
  final VoidCallback onProjectsTap;

  const HeroSection({
    super.key,
    required this.onContactTap,
    required this.onProjectsTap,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.background,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Glowing Ambient Orbs
          Positioned(
            top: -60,
            left: -40,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppColors.primaryGlow, Colors.transparent],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            right: -20,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppColors.cyanGlow, Colors.transparent],
                ),
              ),
            ),
          ),

          // Main Hero Layout Grid
          ResponsiveLayout(
            desktop: (context) => Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 6, child: _buildTextContent(context)),
                const SizedBox(width: AppSpacing.xxl),
                Expanded(flex: 5, child: _buildAvatarGraphic(context)),
              ],
            ),
            mobile: (context) => Column(
              children: [
                _buildAvatarGraphic(context),
                const SizedBox(height: AppSpacing.xl),
                _buildTextContent(context, isCenterMobile: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextContent(BuildContext context, {bool isCenterMobile = false}) {
    final CrossAxisAlignment align = isCenterMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final TextAlign textAlign = isCenterMobile ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Availability Status Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.accentSecondary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accentSecondary.withValues(alpha: 0.3)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x3310B981),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.accentSecondary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Available for Roles & Contracts',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.accentSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: -0.2, end: 0, curve: Curves.easeOut),

        const SizedBox(height: AppSpacing.md),

        // Greeting
        Text(
          PortfolioData.greeting,
          style: AppTextStyles.subtitle1.copyWith(color: AppColors.accent),
          textAlign: textAlign,
        )
            .animate()
            .fadeIn(delay: 100.ms, duration: 500.ms)
            .slideY(begin: 0.2, end: 0),

        const SizedBox(height: AppSpacing.xs),

        // Name
        Text(
          PortfolioData.name,
          style: AppTextStyles.h1.copyWith(fontSize: isCenterMobile ? 38 : 52),
          textAlign: textAlign,
        )
            .animate()
            .fadeIn(delay: 200.ms, duration: 600.ms)
            .slideY(begin: 0.2, end: 0),

        const SizedBox(height: AppSpacing.sm),

        // Animated Rotating Typing Role Text
        const _RoleTypingText()
            .animate()
            .fadeIn(delay: 300.ms, duration: 500.ms),

        const SizedBox(height: AppSpacing.md),

        // Short Bio Paragraph
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Text(
            PortfolioData.bio,
            style: AppTextStyles.bodyLarge,
            textAlign: textAlign,
          ),
        )
            .animate()
            .fadeIn(delay: 400.ms, duration: 600.ms)
            .slideY(begin: 0.2, end: 0),

        const SizedBox(height: AppSpacing.xl),

        // CTA Buttons Row
        Wrap(
          spacing: 16,
          runSpacing: 12,
          alignment: isCenterMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            CustomButton(
              text: 'View Projects',
              icon: Icons.rocket_launch_rounded,
              onPressed: onProjectsTap,
            ),
            CustomButton(
              text: 'Contact Me',
              icon: Icons.send_rounded,
              isOutlined: true,
              onPressed: onContactTap,
            ),
          ],
        )
            .animate()
            .fadeIn(delay: 500.ms, duration: 500.ms)
            .slideY(begin: 0.2, end: 0),

        const SizedBox(height: AppSpacing.xl),

        // Social Links Row
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SocialIconButton(
              icon: FontAwesomeIcons.github,
              url: PortfolioData.githubUrl,
              tooltip: 'GitHub Profile',
            ),
            const SizedBox(width: 14),
            _SocialIconButton(
              icon: FontAwesomeIcons.linkedinIn,
              url: PortfolioData.linkedinUrl,
              tooltip: 'LinkedIn Profile',
            ),
            const SizedBox(width: 14),
            _SocialIconButton(
              icon: FontAwesomeIcons.xTwitter,
              url: PortfolioData.twitterUrl,
              tooltip: 'Twitter / X',
            ),
            const SizedBox(width: 14),
            _SocialIconButton(
              icon: FontAwesomeIcons.envelope,
              url: PortfolioData.emailUrl,
              tooltip: 'Email Me',
            ),
          ],
        )
            .animate()
            .fadeIn(delay: 600.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildAvatarGraphic(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Outer Neon Ring
          Container(
            width: 310,
            height: 310,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  AppColors.primary,
                  AppColors.accent,
                  AppColors.primaryLight,
                  AppColors.primary,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryGlow,
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),

          // Inner Frosted Card Container
          Container(
            width: 295,
            height: 295,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: const Icon(
                      Icons.flutter_dash_rounded,
                      size: 76,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Flutter & Dart',
                    style: AppTextStyles.h3.copyWith(
                      fontSize: 18,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Cross-Platform Architect',
                    style: AppTextStyles.caption.copyWith(color: AppColors.accent),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 800.ms)
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.0, 1.0), curve: Curves.easeOutCubic);
  }
}

class _RoleTypingText extends StatefulWidget {
  const _RoleTypingText();

  @override
  State<_RoleTypingText> createState() => _RoleTypingTextState();
}

class _RoleTypingTextState extends State<_RoleTypingText> {
  int _currentIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % PortfolioData.roles.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.2),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Text(
        PortfolioData.roles[_currentIndex],
        key: ValueKey<int>(_currentIndex),
        style: AppTextStyles.h3.copyWith(
          color: AppColors.primaryLight,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final IconData icon;
  final String url;
  final String tooltip;

  const _SocialIconButton({
    required this.icon,
    required this.url,
    required this.tooltip,
  });

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: () => UrlHelper.openUrl(widget.url),
          child: AnimatedScale(
            scale: _isHovered ? 1.1 : 1.0,
            duration: const Duration(milliseconds: 180),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _isHovered ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isHovered ? AppColors.accent : AppColors.border,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _isHovered ? AppColors.cyanGlow : AppColors.shadow,
                    blurRadius: _isHovered ? 14 : 4,
                    offset: Offset(0, _isHovered ? 4 : 2),
                  ),
                ],
              ),
              child: Center(
                child: FaIcon(
                  widget.icon,
                  size: 18,
                  color: _isHovered ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
