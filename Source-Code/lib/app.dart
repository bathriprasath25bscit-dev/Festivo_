import 'package:material_ui/material_ui.dart';

import 'core/constants/app_spacing.dart';
import 'providers/festivo_controller.dart';
import 'routes/app_routes.dart';
import 'screens/calendar_screen.dart';
import 'screens/festivals_screen.dart';
import 'screens/home_screen.dart';
import 'screens/planner_screen.dart';
import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/festival_image.dart';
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
  bool _imagesPrecached = false;

  @override
  void initState() {
    super.initState();
    _controller.init();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_imagesPrecached) {
      _imagesPrecached = true;
      FestivalImageCache.precacheAll(context);
    }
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
    return ValueListenableBuilder(
      valueListenable: _controller.appShellNotifier,
      builder: (context, shell, _) {
        final s = _controller.strings;
        return MaterialApp(
          title: s.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: shell.themeMode,
          onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
            settings,
            controller: _controller,
          ),
          home: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final pages = <Widget>[
                HomeScreen(controller: _controller, onSelectTab: _selectTab),
                FestivalsScreen(controller: _controller),
                CalendarScreen(controller: _controller),
                PlannerScreen(controller: _controller),
                ProfileScreen(controller: _controller),
              ];

              return LayoutBuilder(
                builder: (context, constraints) {
                  final isCompact = ResponsiveBreakpoints.isCompact(constraints.maxWidth);

                  if (isCompact) {
                    return Scaffold(
                      body: AnimatedSwitcher(
                        duration: AppSpacing.fastAnimation,
                        child: IndexedStack(
                          key: ValueKey('compact-$_selectedIndex'),
                          index: _selectedIndex,
                          children: pages,
                        ),
                      ),
                      bottomNavigationBar: NavigationBar(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                        destinations: [
                          NavigationDestination(
                            icon: const Icon(Icons.home_outlined),
                            selectedIcon: const Icon(Icons.home),
                            label: s.navHome,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.celebration_outlined),
                            selectedIcon: const Icon(Icons.celebration),
                            label: s.navFestivals,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.calendar_month_outlined),
                            selectedIcon: const Icon(Icons.calendar_month),
                            label: s.navCalendar,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.checklist_outlined),
                            selectedIcon: const Icon(Icons.checklist),
                            label: s.navActivities,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.person_outline),
                            selectedIcon: const Icon(Icons.person),
                            label: s.navProfile,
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
                          destinations: [
                            NavigationRailDestination(
                              icon: const Icon(Icons.home_outlined),
                              selectedIcon: const Icon(Icons.home),
                              label: Text(s.navHome),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.celebration_outlined),
                              selectedIcon: const Icon(Icons.celebration),
                              label: Text(s.navFestivals),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.calendar_month_outlined),
                              selectedIcon: const Icon(Icons.calendar_month),
                              label: Text(s.navCalendar),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.checklist_outlined),
                              selectedIcon: const Icon(Icons.checklist),
                              label: Text(s.navActivities),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.person_outline),
                              selectedIcon: const Icon(Icons.person),
                              label: Text(s.navProfile),
                            ),
                          ],
                        ),
                        const VerticalDivider(width: 1),
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: AppSpacing.fastAnimation,
                            child: IndexedStack(
                              key: ValueKey('wide-$_selectedIndex'),
                              index: _selectedIndex,
                              children: pages,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
