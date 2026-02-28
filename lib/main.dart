import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'screens/recommendation_screen.dart';
import 'screens/scan_voice_screen.dart';
import 'screens/ticketing_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AkwabaTrustExploreApp());
}

class AkwabaTrustExploreApp extends StatelessWidget {
  const AkwabaTrustExploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akwaba Trust & Explore',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B6E4F)),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    RecommendationScreen(),
    ScanVoiceScreen(),
    TicketingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) => setState(() => _selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map), label: 'Explorer'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'IA'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner), label: 'Scan & Voix'),
          NavigationDestination(icon: Icon(Icons.confirmation_num), label: 'Billets'),
        ],
      ),
    );
  }
}
