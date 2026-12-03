import 'package:material_ui/material_ui.dart';

import 'alerts/alerts_controller.dart';
import 'alerts/alerts_screen.dart';
import 'fleet/fleet_controller.dart';
import 'fleet/fleet_screen.dart';

class FleetApp extends StatelessWidget {
  const FleetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flota urządzeń',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00796B)),
        cardTheme: const CardThemeData(margin: EdgeInsets.zero),
      ),
      home: const HomeShell(),
    );
  }
}

/// Main layout: fleet and alerts. A side menu on wide screens,
/// a bottom bar on narrow ones (phones).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _fleet = FleetController();
  final _alerts = AlertsController();
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _fleet.start();
    _alerts.start();
  }

  @override
  void dispose() {
    _fleet.dispose();
    _alerts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final body = IndexedStack(
      index: _tab,
      children: [
        FleetScreen(fleet: _fleet, alerts: _alerts),
        AlertsScreen(fleet: _fleet, alerts: _alerts),
      ],
    );

    return ListenableBuilder(
      listenable: _alerts,
      builder: (context, _) {
        final alertIcon = Badge(
          isLabelVisible: _alerts.openCount > 0,
          label: Text('${_alerts.openCount}'),
          child: const Icon(Icons.notifications_outlined),
        );

        final wide = MediaQuery.sizeOf(context).width >= 800;
        if (wide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _tab,
                  onDestinationSelected: (i) => setState(() => _tab = i),
                  labelType: NavigationRailLabelType.all,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Icon(Icons.hub_outlined, size: 32),
                  ),
                  destinations: [
                    const NavigationRailDestination(
                      icon: Icon(Icons.grid_view_outlined),
                      label: Text('Flota'),
                    ),
                    NavigationRailDestination(
                      icon: alertIcon,
                      label: const Text('Alerty'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          );
        }

        return Scaffold(
          body: SafeArea(child: body),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tab,
            onDestinationSelected: (i) => setState(() => _tab = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                label: 'Flota',
              ),
              NavigationDestination(icon: alertIcon, label: 'Alerty'),
            ],
          ),
        );
      },
    );
  }
}
