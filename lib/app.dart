import 'package:flutter/material.dart';

import '../core/config/app_config.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../features/admin/admin_screen.dart';
import '../features/admin/widgets/admin_pin_dialog.dart';
import '../features/home/home_screen.dart';
import '../features/schedule/schedule_screen.dart';
import '../features/scoreboard/scoreboard_screen.dart';
import '../features/standings/standings_screen.dart';

class IntramsApp extends StatefulWidget {
  const IntramsApp({super.key});

  @override
  State<IntramsApp> createState() => _IntramsAppState();
}

class _IntramsAppState extends State<IntramsApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      home: ModernShell(
        themeMode: _themeMode,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}

class ModernShell extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onThemeToggle;

  const ModernShell({super.key, required this.themeMode, required this.onThemeToggle});

  @override
  State<ModernShell> createState() => _ModernShellState();
}

class _ModernShellState extends State<ModernShell> {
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
      0 => const HomeScreen(),
      1 => const ScheduleScreen(),
      2 => const ScoreboardScreen(),
      3 => const StandingsScreen(),
      _ => _ComingSoon(tab: currentTab.label),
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
          IconButton(
            icon: Icon(
              widget.themeMode == ThemeMode.dark
                  ? Icons.brightness_7_outlined
                  : Icons.brightness_6_outlined,
            ),
            tooltip: widget.themeMode == ThemeMode.dark ? 'Light mode' : 'Dark mode',
            onPressed: widget.onThemeToggle,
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

class _ComingSoon extends StatelessWidget {
  final String tab;

  const _ComingSoon({required this.tab});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.construction_outlined, size: 64, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            '$tab screen',
            style: AppTextStyles.headlineMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coming soon',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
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
