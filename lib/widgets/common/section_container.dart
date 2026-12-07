import 'package:flutter/material.dart';

import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/app_spacing.dart';
import 'responsive_layout.dart';

class SectionContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final double? maxWidth;
  final String? sectionId;

  const SectionContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding,
    this.maxWidth,
    this.sectionId,
  });

  @override
  Widget build(BuildContext context) {
    final double defaultVerticalPadding = ResponsiveLayout.isMobile(context)
        ? AppSpacing.sectionPaddingMobile
        : ResponsiveLayout.isTablet(context)
            ? AppSpacing.sectionPaddingTablet
            : AppSpacing.sectionPaddingDesktop;

    final double defaultHorizontalPadding = ResponsiveLayout.isMobile(context)
        ? AppSpacing.md
        : ResponsiveLayout.isTablet(context)
            ? AppSpacing.xl
            : AppSpacing.xxl;

    final effectivePadding = padding ??
        EdgeInsets.symmetric(
          vertical: defaultVerticalPadding,
          horizontal: defaultHorizontalPadding,
        );

    return Container(
      width: double.infinity,
      color: backgroundColor,
      child: Center(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: maxWidth ?? AppBreakpoints.maxContentWidth,
          ),
          padding: effectivePadding,
          child: child,
        ),
      ),
    );
  }
}
