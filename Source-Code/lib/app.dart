import 'package:material_ui/material_ui.dart';

import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/evacuation_map_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/warning_signs_screen.dart';
import 'theme/app_theme.dart';

class WaveguardApp extends StatefulWidget {
  const WaveguardApp({super.key});

  @override
  State<WaveguardApp> createState() => _WaveguardAppState();
}

class _WaveguardAppState extends State<WaveguardApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onViewSigns: () => setState(() => _selectedIndex = 1),
        onOpenMap: () => setState(() => _selectedIndex = 2),
        onOpenChecklist: () => setState(() => _selectedIndex = 3),
        onOpenGuide: () => setState(() => _selectedIndex = 4),
      ),
      const WarningSignsScreen(),
      const EvacuationMapScreen(),
      const ChecklistScreen(),
      const SafetyGuideScreen(),
    ];

    final mainShell = Scaffold(
      key: const ValueKey('main_shell'),
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.warning_amber_outlined),
            selectedIcon: Icon(Icons.warning_amber),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Checklist',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Guide',
          ),
        ],
      ),
    );

    return MaterialApp(
      title: 'Waveguard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                onFinished: () => setState(() => _showSplash = false),
              )
            : mainShell,
      ),
    );
  }
}
