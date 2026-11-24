import 'package:flutter/material.dart';

import 'config/app_config.dart';
import 'screens/admin/admin_screen.dart';
import 'screens/home_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/scoreboard_screen.dart';
import 'screens/standings_screen.dart';
import 'widgets/admin_pin_dialog.dart';

class IntramsApp extends StatelessWidget {
  const IntramsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<_TabItem> _tabs = [
    _TabItem(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
    _TabItem(label: 'Schedule', icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month),
    _TabItem(label: 'Scores', icon: Icons.scoreboard_outlined, selectedIcon: Icons.scoreboard),
    _TabItem(label: 'Standings', icon: Icons.leaderboard_outlined, selectedIcon: Icons.leaderboard),
  ];

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _openAdmin() async {
    final unlocked = await showDialog<bool>(
      context: context,
      builder: (_) => const AdminPinDialog(),
    );

    if (unlocked == true && mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AdminScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = _tabs[_selectedIndex];

    final Widget body = switch (_selectedIndex) {
      0 => HomeScreen(onNavigate: _selectTab),
      1 => const ScheduleScreen(),
      2 => const ScoreboardScreen(),
      3 => const StandingsScreen(),
      _ => Center(
          child: Text(
            '${currentTab.label} screen coming soon',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.lock_outline),
            tooltip: 'Admin',
            onPressed: _openAdmin,
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const _TabItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}