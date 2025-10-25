import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileBody;
  final Widget tabletBody;
  final Widget desktopBody;

  const ResponsiveLayout({
    super.key,
    required this.mobileBody,
    required this.tabletBody,
    required this.desktopBody,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < kTabletBreakpoint) {
          return mobileBody;
        } else if (constraints.maxWidth < kDesktopBreakpoint) {
          return tabletBody;
        } else {
          return desktopBody;
        }
      },
    );
  }
}