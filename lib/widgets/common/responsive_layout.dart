import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget Function(BuildContext context)? mobile;
  final Widget Function(BuildContext context)? tablet;
  final Widget Function(BuildContext context) desktop;

  const ResponsiveLayout({
    super.key,
    this.mobile,
    this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width <= AppBreakpoints.mobileMax;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppBreakpoints.tabletMin && width <= AppBreakpoints.tabletMax;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppBreakpoints.desktopMin;
  }

  static String getBreakpointName(BuildContext context) {
    if (isMobile(context)) return 'Mobile (< 600px)';
    if (isTablet(context)) return 'Tablet (600px - 1024px)';
    return 'Desktop (> 1024px)';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= AppBreakpoints.desktopMin) {
          return desktop(context);
        } else if (width >= AppBreakpoints.tabletMin && tablet != null) {
          return tablet!(context);
        } else if (mobile != null) {
          return mobile!(context);
        } else {
          return desktop(context);
        }
      },
    );
  }
}
