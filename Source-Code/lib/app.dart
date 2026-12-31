import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/festivo_controller.dart';
import 'routes/app_routes.dart';
import 'screens/calendar_screen.dart';
import 'screens/festivals_screen.dart';
import 'screens/home_screen.dart';
import 'screens/planner_screen.dart';
import 'screens/profile_screen.dart';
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

  void _selectTab(AppTab tab) {
    setState(() => _selectedIndex = tab.tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final pages = <Widget>[
          HomeScreen(controller: _controller, onSelectTab: _selectTab),
          FestivalsScreen(controller: _controller),
          CalendarScreen(controller: _controller),
          PlannerScreen(controller: _controller),
          ProfileScreen(controller: _controller),
        ];

        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.appSettings.themeMode,
          onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
            settings,
            controller: _controller,
          ),
          home: LayoutBuilder(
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
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.celebration_outlined),
                        selectedIcon: Icon(Icons.celebration),
                        label: 'Festivals',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.calendar_month_outlined),
                        selectedIcon: Icon(Icons.calendar_month),
                        label: 'Calendar',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.checklist_outlined),
                        selectedIcon: Icon(Icons.checklist),
                        label: 'Activities',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.person_outline),
                        selectedIcon: Icon(Icons.person),
                        label: 'Profile',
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
                          icon: Icon(Icons.home_outlined),
                          selectedIcon: Icon(Icons.home),
                          label: Text('Home'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.celebration_outlined),
                          selectedIcon: Icon(Icons.celebration),
                          label: Text('Festivals'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.calendar_month_outlined),
                          selectedIcon: Icon(Icons.calendar_month),
                          label: Text('Calendar'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.checklist_outlined),
                          selectedIcon: Icon(Icons.checklist),
                          label: Text('Activities'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.person_outline),
                          selectedIcon: Icon(Icons.person),
                          label: Text('Profile'),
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
          ),
        );
      },
    );
  }
}
