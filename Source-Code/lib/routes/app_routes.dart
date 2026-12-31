import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../screens/festival_detail_screen.dart';

/// Top-level navigation tabs for Festivo.
enum AppTab {
  home(0, 'Home'),
  festivals(1, 'Festivals'),
  calendar(2, 'Calendar'),
  activities(3, 'Activities'),
  profile(4, 'Profile');

  const AppTab(this.tabIndex, this.label);
  final int tabIndex;
  final String label;
}

/// Named route definitions and smooth transition helpers for Festivo.
abstract final class AppRoutes {
  static const String home = '/';
  static const String festivalDetail = '/festival-detail';

  static PageRoute<void> _buildDetailRoute(
    RouteSettings settings, {
    required Festival festival,
    required FestivoController controller,
  }) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: AppSpacing.normalAnimation,
      reverseTransitionDuration: AppSpacing.fastAnimation,
      pageBuilder: (_, _, _) => FestivalDetailScreen(
        festival: festival,
        controller: controller,
      ),
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  static Route<dynamic>? onGenerateRoute(
    RouteSettings settings, {
    required FestivoController controller,
  }) {
    if (settings.name == festivalDetail && settings.arguments is Festival) {
      final festival = settings.arguments! as Festival;
      return _buildDetailRoute(
        settings,
        festival: festival,
        controller: controller,
      );
    }
    return null;
  }

  static Future<void> openFestivalDetail(
    BuildContext context, {
    required Festival festival,
    required FestivoController controller,
  }) {
    return Navigator.of(context).push(
      _buildDetailRoute(
        RouteSettings(name: festivalDetail, arguments: festival),
        festival: festival,
        controller: controller,
      ),
    );
  }
}
