import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../screens/festival_detail_screen.dart';

/// Named route definitions for Festivo.
abstract final class AppRoutes {
  static const String home = '/';
  static const String festivalDetail = '/festival-detail';

  static Future<void> openFestivalDetail(
    BuildContext context, {
    required Festival festival,
    required FestivoController controller,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: festivalDetail),
        builder: (_) => FestivalDetailScreen(
          festival: festival,
          controller: controller,
        ),
      ),
    );
  }
}
