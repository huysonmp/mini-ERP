import 'package:flutter/material.dart';
import '../widgets/sidebar_menu.dart';
import 'dashboard_screen.dart';
import 'inventory_screen.dart';
import 'orders_screen.dart';
import 'analytics_screen.dart';
import 'alerts_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const InventoryScreen(),
    const OrdersScreen(),
    const AnalyticsScreen(),
    const AlertsScreen(),
    const Scaffold(body: Center(child: Text('Cài đặt'))), // Placeholder
  ];

  void _onItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Close drawer on mobile after selection
    if (Scaffold.of(context).hasDrawer &&
        Scaffold.of(context).isDrawerOpen) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: 280,
              child: SidebarMenu(
                selectedIndex: _selectedIndex,
                onItemSelected: _onItemSelected,
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: _screens[_selectedIndex],
            ),
          ],
        ),
      );
    }

    // Mobile Layout
    return Scaffold(
      drawer: SidebarMenu(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
          Navigator.pop(context); // Close drawer
        },
      ),
      body: _screens[_selectedIndex],
    );
  }
}
