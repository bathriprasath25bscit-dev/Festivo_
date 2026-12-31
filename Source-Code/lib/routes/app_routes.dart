import 'package:material_ui/material_ui.dart';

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

/// Named route definitions and navigation helpers for Festivo.
abstract final class AppRoutes {
  static const String home = '/';
  static const String festivalDetail = '/festival-detail';

  static Route<dynamic>? onGenerateRoute(
    RouteSettings settings, {
    required FestivoController controller,
  }) {
    if (settings.name == festivalDetail && settings.arguments is Festival) {
      final festival = settings.arguments! as Festival;
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => FestivalDetailScreen(
          festival: festival,
          controller: controller,
        ),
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
      MaterialPageRoute<void>(
        settings: RouteSettings(name: festivalDetail, arguments: festival),
        builder: (_) => FestivalDetailScreen(
          festival: festival,
          controller: controller,
        ),
      ),
    );
  }
}
