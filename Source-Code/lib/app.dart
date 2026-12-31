import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/festivo_controller.dart';
import 'screens/calendar_screen.dart';
import 'screens/home_screen.dart';
import 'screens/planner_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_layout.dart';

/// Root widget for the Festivo Tamil festivals application.
class FestivoApp extends StatefulWidget {
  const FestivoApp({super.key});

  @override
  State<FestivoApp> createState() => _FestivoAppState();
}

class _FestivoAppState extends State<FestivoApp> {
  final FestivoController _controller = FestivoController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final pages = <Widget>[
            HomeScreen(controller: _controller),
            CalendarScreen(controller: _controller),
            PlannerScreen(controller: _controller),
          ];

          return LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = ResponsiveBreakpoints.isCompact(constraints.maxWidth);

              if (isCompact) {
                return Scaffold(
                  body: IndexedStack(index: _selectedIndex, children: pages),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.explore_outlined),
                        selectedIcon: Icon(Icons.explore),
                        label: 'Explore',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.calendar_month_outlined),
                        selectedIcon: Icon(Icons.calendar_month),
                        label: 'Dates',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.checklist_outlined),
                        selectedIcon: Icon(Icons.checklist),
                        label: 'Planner',
                      ),
                    ],
                  ),
                );
              }

              return Scaffold(
                body: Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                      labelType: NavigationRailLabelType.all,
                      destinations: const [
                        NavigationRailDestination(
                          icon: Icon(Icons.explore_outlined),
                          selectedIcon: Icon(Icons.explore),
                          label: Text('Explore'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.calendar_month_outlined),
                          selectedIcon: Icon(Icons.calendar_month),
                          label: Text('Dates'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.checklist_outlined),
                          selectedIcon: Icon(Icons.checklist),
                          label: Text('Planner'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: IndexedStack(index: _selectedIndex, children: pages),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
