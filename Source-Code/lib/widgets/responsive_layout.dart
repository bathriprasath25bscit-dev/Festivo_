import 'package:material_ui/material_ui.dart';

/// Screen width breakpoints for responsive layouts.
abstract final class ResponsiveBreakpoints {
  static const double compact = 600;
  static const double expanded = 1000;

  static bool isCompact(double width) => width < compact;
  static bool isExpanded(double width) => width >= expanded;

  static int gridColumns(double width) {
    if (width >= expanded) return 3;
    if (width >= compact) return 2;
    return 1;
  }

  static double horizontalPadding(double width) {
    if (width >= expanded) return 32;
    if (width >= compact) return 24;
    return 16;
  }
}

/// Constrains page content to a readable max width with responsive side padding.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1120,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = ResponsiveBreakpoints.horizontalPadding(constraints.maxWidth);
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
