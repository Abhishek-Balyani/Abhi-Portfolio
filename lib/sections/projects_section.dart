import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/constants/app_spacing.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/url_helper.dart';
import '../models/portfolio_data.dart';
import '../models/project_model.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/responsive_layout.dart';
import '../widgets/common/section_container.dart';
import '../widgets/common/section_title.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  List<ProjectModel> get _filteredProjects => PortfolioData.projects;

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveLayout.isDesktop(context);
    final bool isTablet = ResponsiveLayout.isTablet(context);

    final int crossAxisCount = isDesktop
        ? 3
        : isTablet
            ? 2
            : 1;

    return SectionContainer(
      backgroundColor: AppColors.surfaceSecondary,
      child: Column(
        children: [
          const SectionTitle(
            tag: 'FEATURED WORK',
            title: 'Portfolio & Case Studies',
            subtitle:
                'Explore production mobile applications, case studies, and engineering achievements built with Flutter & Dart.',
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.xxl),

          // Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _filteredProjects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisExtent: isDesktop ? 440 : 470,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemBuilder: (context, index) {
              final project = _filteredProjects[index];
              return _ProjectCard(
                project: project,
                index: index,
              )
                  .animate()
                  .fadeIn(delay: (100 * index).ms, duration: 400.ms)
                  .slideY(begin: 0.1, end: 0, curve: Curves.easeOut);
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectModel project;
  final int index;

  const _ProjectCard({
    required this.project,
    required this.index,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  void _showDetailModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _ProjectDetailModal(project: widget.project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isFlagship = widget.project.isFlagship;
    final List<String> displayTags = widget.project.tags.take(4).toList();
    final int extraTagsCount = widget.project.tags.length - displayTags.length;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showDetailModal(context),
        child: AnimatedScale(
          scale: _isHovered ? 1.02 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isFlagship
                    ? (_isHovered ? AppColors.accent : const Color(0xFFF59E0B))
                    : (_isHovered ? AppColors.primary : AppColors.border),
                width: isFlagship ? 2.0 : 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: isFlagship
                      ? (_isHovered ? AppColors.cyanGlow : AppColors.goldGlow)
                      : (_isHovered ? AppColors.primaryGlow : AppColors.shadow),
                  blurRadius: _isHovered ? 24 : (isFlagship ? 14 : 6),
                  offset: Offset(0, _isHovered ? 8 : 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Thumbnail Backdrop
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Preview Image or Gradient Background Graphic
                        if (widget.project.imageUrl != null)
                          Image.asset(
                            widget.project.imageUrl!,
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            errorBuilder: (context, error, stackTrace) => Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: isFlagship
                                      ? [const Color(0xFF78350F), const Color(0xFF4C1D95), const Color(0xFF1E1B4B)]
                                      : widget.index % 2 == 0
                                          ? [const Color(0xFF1E1B4B), const Color(0xFF312E81)]
                                          : [const Color(0xFF064E3B), const Color(0xFF065F46)],
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.phone_iphone_rounded,
                                  size: 56,
                                  color: Colors.white.withValues(alpha: 0.25),
                                ),
                              ),
                            ),
                          )
                        else
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: isFlagship
                                    ? [const Color(0xFF78350F), const Color(0xFF4C1D95), const Color(0xFF1E1B4B)]
                                    : widget.index % 2 == 0
                                        ? [const Color(0xFF1E1B4B), const Color(0xFF312E81)]
                                        : [const Color(0xFF064E3B), const Color(0xFF065F46)],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.phone_iphone_rounded,
                                size: 56,
                                color: Colors.white.withValues(alpha: 0.25),
                              ),
                            ),
                          ),

                        // Flagship / Category Badge Header
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Row(
                            children: [
                              if (isFlagship) ...[
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: AppColors.goldGlow,
                                        blurRadius: 8,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.star_rounded, size: 14, color: Colors.white),
                                      const SizedBox(width: 4),
                                      Text(
                                        'FLAGSHIP PROJECT',
                                        style: AppTextStyles.caption.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.surface.withValues(alpha: 0.9),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.borderLight),
                                ),
                                child: Text(
                                  widget.project.category.toUpperCase(),
                                  style: AppTextStyles.caption.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Desktop Hover Overlay Button
                        AnimatedOpacity(
                          opacity: _isHovered ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 200),
                          child: Container(
                            color: AppColors.background.withValues(alpha: 0.8),
                            child: Center(
                              child: CustomButton(
                                text: 'Overview',
                                icon: Icons.visibility_outlined,
                                height: 38,
                                onPressed: () => _showDetailModal(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Card Body Details
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.project.title,
                            style: AppTextStyles.h3.copyWith(fontSize: 17),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            widget.project.description,
                            style: AppTextStyles.bodyMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Spacer(),

                          // Tech Stack Chips
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              ...displayTags.map((tag) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: AppColors.primary.withValues(alpha: 0.25),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: AppTextStyles.caption.copyWith(
                                      color: AppColors.accent,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              }),
                              if (extraTagsCount > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceSecondary,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Text(
                                    '+$extraTagsCount more',
                                    style: AppTextStyles.caption.copyWith(
                                      color: AppColors.textSecondary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Action Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: () => _showDetailModal(context),
                                icon: const Icon(Icons.info_outline_rounded, size: 16),
                                label: const Text('View Case Study'),
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.accent,
                                  padding: EdgeInsets.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.project.playStoreUrl != null || widget.project.playStoreOwnerUrl != null)
                                    IconButton(
                                      icon: const FaIcon(FontAwesomeIcons.googlePlay, size: 16),
                                      color: AppColors.accentSecondary,
                                      tooltip: 'Google Play Store',
                                      onPressed: () => UrlHelper.openUrl(widget.project.playStoreUrl ?? widget.project.playStoreOwnerUrl!),
                                    ),
                                  if (widget.project.appStoreUrl != null || widget.project.appStoreOwnerUrl != null)
                                    IconButton(
                                      icon: const FaIcon(FontAwesomeIcons.appStoreIos, size: 18),
                                      color: AppColors.primaryLight,
                                      tooltip: 'Apple App Store',
                                      onPressed: () => UrlHelper.openUrl(widget.project.appStoreUrl ?? widget.project.appStoreOwnerUrl!),
                                    ),
                                  if (widget.project.sourceCodeUrl != null)
                                    IconButton(
                                      icon: const FaIcon(FontAwesomeIcons.github, size: 18),
                                      color: AppColors.textSecondary,
                                      tooltip: 'Source Code',
                                      onPressed: () => UrlHelper.openUrl(widget.project.sourceCodeUrl!),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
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

class _ProjectDetailModal extends StatelessWidget {
  final ProjectModel project;

  const _ProjectDetailModal({required this.project});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveLayout.isMobile(context);

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: isMobile
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 20)
          : const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isMobile ? 18 : 24),
        side: const BorderSide(color: AppColors.borderLight, width: 1.5),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 720),
        padding: EdgeInsets.all(isMobile ? 16 : 28),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      project.category.toUpperCase(),
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.textPrimary,
                    tooltip: 'Close dialog',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Title
              Text(
                project.title,
                style: AppTextStyles.h2.copyWith(
                  fontSize: isMobile ? 18 : 24,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 10),
              const Divider(),
              const SizedBox(height: 14),

              if (project.imageUrl != null) ...[
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 420),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSecondary,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      project.imageUrl!,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Long Description
              Text(
                project.longDescription ?? project.description,
                style: AppTextStyles.bodyLarge.copyWith(height: 1.6),
              ),

              // Highlights
              if (project.bulletPoints != null && project.bulletPoints!.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text('Key Engineering Highlights:', style: AppTextStyles.h3.copyWith(fontSize: 16)),
                const SizedBox(height: 10),
                ...project.bulletPoints!.map((point) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle_outline_rounded, size: 18, color: AppColors.accent),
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
              ],

              const SizedBox(height: 20),
              Text('Technologies & Libraries:', style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),

              // Tech Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      tag,
                      style: AppTextStyles.caption.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 28),
              const Divider(),
              const SizedBox(height: 16),

              // Bottom Actions
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (project.playStoreUrl != null)
                    CustomButton(
                      text: 'Google Play',
                      icon: FontAwesomeIcons.googlePlay,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.playStoreUrl!),
                    ),
                  if (project.appStoreUrl != null)
                    CustomButton(
                      text: 'App Store',
                      icon: FontAwesomeIcons.appStoreIos,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.appStoreUrl!),
                    ),
                  if (project.playStoreOwnerUrl != null)
                    CustomButton(
                      text: 'Owner (Google Play)',
                      icon: FontAwesomeIcons.googlePlay,
                      isOutlined: true,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.playStoreOwnerUrl!),
                    ),
                  if (project.appStoreOwnerUrl != null)
                    CustomButton(
                      text: 'Owner (App Store)',
                      icon: FontAwesomeIcons.appStoreIos,
                      isOutlined: true,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.appStoreOwnerUrl!),
                    ),
                  if (project.sourceCodeUrl != null)
                    CustomButton(
                      text: 'Source Code',
                      icon: FontAwesomeIcons.github,
                      isOutlined: true,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.sourceCodeUrl!),
                    ),
                  if (project.liveDemoUrl != null)
                    CustomButton(
                      text: 'Live Demo',
                      icon: Icons.open_in_new_rounded,
                      height: 42,
                      onPressed: () => UrlHelper.openUrl(project.liveDemoUrl!),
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
