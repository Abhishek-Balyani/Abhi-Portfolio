import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/constants/app_spacing.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/url_helper.dart';
import '../core/utils/validator.dart';
import '../models/portfolio_data.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/responsive_layout.dart';
import '../widgets/common/section_container.dart';
import '../widgets/common/section_title.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isSubmitting = true;
      });

      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        setState(() {
          _isSubmitting = false;
        });

        _nameController.clear();
        _emailController.clear();
        _subjectController.clear();
        _messageController.clear();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.surface,
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: AppColors.accent),
                const SizedBox(width: 12),
                Text(
                  'Message sent successfully! I will respond shortly.',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
                ),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.accent, width: 1),
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.background,
      child: Column(
        children: [
          const SectionTitle(
            tag: 'GET IN TOUCH',
            title: "Let's Build Something Great",
            subtitle:
                'Have a mobile project, contract opportunity, or engineering inquiry? Reach out directly using the form below.',
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.xxl),

          ResponsiveLayout(
            desktop: (context) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: _buildContactInfo(context)),
                const SizedBox(width: AppSpacing.xxl),
                Expanded(flex: 7, child: _buildContactForm(context)),
              ],
            ),
            mobile: (context) => Column(
              children: [
                _buildContactInfo(context),
                const SizedBox(height: AppSpacing.xxl),
                _buildContactForm(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Information',
          style: AppTextStyles.h2,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Feel free to reach out via direct email, phone, or any of my social channels.',
          style: AppTextStyles.subtitle2,
        ),
        const SizedBox(height: AppSpacing.xl),

        // Info Cards
        _ContactInfoTile(
          icon: Icons.email_outlined,
          title: 'Email Address',
          value: PortfolioData.displayEmail,
          onTap: () => UrlHelper.openUrl(PortfolioData.emailUrl),
        ),
        const SizedBox(height: 16),
        _ContactInfoTile(
          icon: Icons.phone_outlined,
          title: 'Phone / WhatsApp',
          value: PortfolioData.displayPhone,
          onTap: () => UrlHelper.openUrl(PortfolioData.phoneUrl),
        ),
        const SizedBox(height: 16),
        _ContactInfoTile(
          icon: Icons.location_on_outlined,
          title: 'Current Location',
          value: PortfolioData.location,
          onTap: () {},
        ),

        const SizedBox(height: AppSpacing.xl),
        const Divider(),
        const SizedBox(height: AppSpacing.md),

        Text(
          'Connect on Social Media',
          style: AppTextStyles.subtitle2.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),

        // Social Media Buttons Row
        Row(
          children: [
            _SocialSquareButton(
              icon: FontAwesomeIcons.github,
              label: 'GitHub',
              url: PortfolioData.githubUrl,
            ),
            const SizedBox(width: 12),
            _SocialSquareButton(
              icon: FontAwesomeIcons.linkedinIn,
              label: 'LinkedIn',
              url: PortfolioData.linkedinUrl,
            ),
            const SizedBox(width: 12),
            _SocialSquareButton(
              icon: FontAwesomeIcons.xTwitter,
              label: 'Twitter / X',
              url: PortfolioData.twitterUrl,
            ),
            const SizedBox(width: 12),
            _SocialSquareButton(
              icon: FontAwesomeIcons.envelope,
              label: 'Email',
              url: PortfolioData.emailUrl,
            ),
          ],
        ),
      ],
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 600.ms)
        .slideY(begin: 0.1, end: 0);
  }

  Widget _buildContactForm(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.primaryGlow,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send a Message',
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 6),
            Text(
              'Fill out the form below and I will respond within 24 hours.',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Name Field
            TextFormField(
              controller: _nameController,
              validator: Validator.validateRequired,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              decoration: _inputDecoration('Your Name', Icons.person_outline_rounded),
            ),
            const SizedBox(height: 16),

            // Email Field
            TextFormField(
              controller: _emailController,
              validator: Validator.validateEmail,
              keyboardType: TextInputType.emailAddress,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              decoration: _inputDecoration('Your Email', Icons.email_outlined),
            ),
            const SizedBox(height: 16),

            // Subject Field
            TextFormField(
              controller: _subjectController,
              validator: Validator.validateRequired,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              decoration: _inputDecoration('Subject', Icons.subtitles_outlined),
            ),
            const SizedBox(height: 16),

            // Message Field
            TextFormField(
              controller: _messageController,
              validator: Validator.validateRequired,
              maxLines: 4,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              decoration: _inputDecoration('Your Message', Icons.chat_bubble_outline_rounded),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: _isSubmitting ? 'Sending Message...' : 'Send Message',
                icon: _isSubmitting ? null : Icons.send_rounded,
                onPressed: _isSubmitting ? () {} : _submitForm,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 300.ms, duration: 600.ms)
        .slideY(begin: 0.1, end: 0);
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
      prefixIcon: Icon(icon, color: AppColors.accent, size: 20),
      filled: true,
      fillColor: AppColors.surfaceSecondary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    );
  }
}

class _ContactInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const _ContactInfoTile({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: Icon(icon, color: AppColors.accent, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.caption),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialSquareButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final String url;

  const _SocialSquareButton({
    required this.icon,
    required this.label,
    required this.url,
  });

  @override
  State<_SocialSquareButton> createState() => _SocialSquareButtonState();
}

class _SocialSquareButtonState extends State<_SocialSquareButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: Tooltip(
        message: widget.label,
        child: GestureDetector(
          onTap: () => UrlHelper.openUrl(widget.url),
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
    );
  }
}
