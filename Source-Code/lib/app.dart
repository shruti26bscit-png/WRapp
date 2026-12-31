import 'package:material_ui/material_ui.dart';

import 'core/app_language.dart';
import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/evacuation_map_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/warning_signs_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_container.dart';

class WaveguardApp extends StatefulWidget {
  const WaveguardApp({super.key});

  @override
  State<WaveguardApp> createState() => _WaveguardAppState();
}

class _WaveguardAppState extends State<WaveguardApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = 0;
  String _languageCode = 'en';

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(_languageCode);
    final language = AppLanguages.byCode(_languageCode);

    final destinations = <Widget>[
      DashboardScreen(
        languageCode: _languageCode,
        onLanguageChanged: (code) => setState(() => _languageCode = code),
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

    final mainShell = Directionality(
      key: const ValueKey('main_shell'),
      textDirection: language.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: ResponsiveContainer(
          child: IndexedStack(index: _selectedIndex, children: destinations),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.shield_outlined),
              selectedIcon: const Icon(Icons.shield),
              label: strings.get('nav_home'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.warning_amber_outlined),
              selectedIcon: const Icon(Icons.warning_amber),
              label: strings.get('nav_alerts'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.map_outlined),
              selectedIcon: const Icon(Icons.map),
              label: strings.get('nav_map'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.checklist_outlined),
              selectedIcon: const Icon(Icons.checklist),
              label: strings.get('nav_checklist'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: strings.get('nav_guide'),
            ),
          ],
        ),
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
