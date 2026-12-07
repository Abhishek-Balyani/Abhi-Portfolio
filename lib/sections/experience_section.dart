import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/constants/app_spacing.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../models/experience_model.dart';
import '../models/portfolio_data.dart';
import '../widgets/common/responsive_layout.dart';
import '../widgets/common/section_container.dart';
import '../widgets/common/section_title.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);

    return SectionContainer(
      backgroundColor: AppColors.background,
      child: Column(
        children: [
          const SectionTitle(
            tag: 'CAREER TIMELINE',
            title: 'Experience & Education',
            subtitle:
                'My professional journey, academic background in Data Science & AI, and software engineering milestones.',
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.xxl),

          // Timeline View (Desktop alternating, Mobile left-aligned)
          if (isDesktop) _buildDesktopTimeline() else _buildMobileTimeline(),
        ],
      ),
    );
  }

  Widget _buildDesktopTimeline() {
    return Column(
      children: PortfolioData.experiences.asMap().entries.map((entry) {
        final int index = entry.key;
        final ExperienceModel exp = entry.value;
        final bool isLeft = index % 2 == 0;

        return Stack(
          alignment: Alignment.center,
          children: [
            // Vertical continuous line indicator
            Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 3,
                  color: AppColors.border,
                ),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left side content (or spacer)
                Expanded(
                  flex: 5,
                  child: isLeft
                      ? Align(
                          alignment: Alignment.centerRight,
                          child: _TimelineCard(experience: exp, isLeft: true),
                        )
                      : const SizedBox.shrink(),
                ),

                // Center node indicator
                SizedBox(
                  width: 60,
                  child: Center(
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: CircleAvatar(
                          radius: 4,
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),

                // Right side content (or spacer)
                Expanded(
                  flex: 5,
                  child: !isLeft
                      ? Align(
                          alignment: Alignment.centerLeft,
                          child: _TimelineCard(experience: exp, isLeft: false),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ],
        )
            .animate()
            .fadeIn(delay: (200 * index).ms, duration: 600.ms)
            .slideY(begin: 0.15, end: 0, curve: Curves.easeOut);
      }).toList(),
    );
  }

  Widget _buildMobileTimeline() {
    return Column(
      children: PortfolioData.experiences.asMap().entries.map((entry) {
        final int index = entry.key;
        final ExperienceModel exp = entry.value;

        return Stack(
          children: [
            // Left vertical timeline line
            Positioned(
              top: 0,
              bottom: 0,
              left: 15,
              child: Container(
                width: 2,
                color: AppColors.border,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left marker dot for mobile
                SizedBox(
                  width: 32,
                  child: Container(
                    margin: const EdgeInsets.only(top: 24),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 2.5),
                    ),
                    child: const Center(
                      child: CircleAvatar(
                        radius: 3,
                        backgroundColor: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Content Card
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: _TimelineCard(experience: exp, isLeft: false),
                  ),
                ),
              ],
            ),
          ],
        )
            .animate()
            .fadeIn(delay: (150 * index).ms, duration: 500.ms)
            .slideY(begin: 0.15, end: 0, curve: Curves.easeOut);
      }).toList(),
    );
  }
}

class _TimelineCard extends StatefulWidget {
  final ExperienceModel experience;
  final bool isLeft;

  const _TimelineCard({
    required this.experience,
    required this.isLeft,
  });

  @override
  State<_TimelineCard> createState() => _TimelineCardState();
}

class _TimelineCardState extends State<_TimelineCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? AppColors.primary.withValues(alpha: 0.4) : AppColors.border,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered ? AppColors.primary.withValues(alpha: 0.12) : AppColors.shadow,
              blurRadius: _isHovered ? 16 : 6,
              offset: Offset(0, _isHovered ? 6 : 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header Row: Role & Period Badge
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 6,
              children: [
                Text(
                  widget.experience.role,
                  style: AppTextStyles.h3.copyWith(fontSize: 18),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    widget.experience.period,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Company & Location Row
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 4,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.business_rounded, size: 16, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        widget.experience.company,
                        style: AppTextStyles.subtitle2.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        widget.experience.location,
                        style: AppTextStyles.caption,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),

            // Bullet Points List
            ...widget.experience.bulletPoints.map((point) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        point,
                        style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
                      ),
                    ),
                  ],
                ),
              );
            }),

            if (widget.experience.skillsUsed.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              // Tech Stack Chips
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: widget.experience.skillsUsed.map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      skill,
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
