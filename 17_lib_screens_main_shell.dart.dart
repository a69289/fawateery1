import 'package:flutter/material.dart';
import '../theme.dart';
import 'calendar_screen.dart';
import 'home_screen.dart';
import 'more_screen.dart';
import 'reports_screen.dart';

/// Bottom navigation: الرئيسية / التقويم / التقارير / المزيد
class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const CalendarScreen(),
      const ReportsScreen(),
      const MoreScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(color: AppColors.shadow, blurRadius: 16)
        ]),
        child: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: AppColors.green),
                label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.calendar_today_outlined),
                selectedIcon:
                    Icon(Icons.calendar_today, color: AppColors.green),
                label: 'التقويم'),
            NavigationDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart, color: AppColors.green),
                label: 'التقارير'),
            NavigationDestination(
                icon: Icon(Icons.grid_view),
                selectedIcon: Icon(Icons.grid_view, color: AppColors.green),
                label: 'المزيد'),
          ],
        ),
      ),
    );
  }
}
