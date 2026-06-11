import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';
import 'polished_owner_dashboard_screen.dart';
import 'property_management_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;
  const MainNavigationScreen({super.key, this.initialIndex = 0});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _currentIndex;
  late List<Widget> _screens;
  late bool _isOwner;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    
    // Determine user role dynamically
    final user = AppState().currentUser;
    _isOwner = user?.role == 'OWNER';

    if (_isOwner) {
      _screens = [
        PolishedOwnerDashboardScreen(
          onNavigateToProperties: () {
            setState(() {
              _currentIndex = 1; // Switch to Properties tab
            });
          },
        ),
        const PropertyManagementScreen(),
        const ProfileScreen(),
      ];
    } else {
      _screens = [
        HomeScreen(
          onNavigateToSearch: () {
            setState(() {
              _currentIndex = 1; // Switch to Map Search tab
            });
          },
        ),
        const MapScreen(),
        BookingsScreen(
          onExploreTap: () {
            setState(() {
              _currentIndex = 0; // Switch to Home tab
            });
          },
        ),
        const ProfileScreen(),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF280357).withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: _isOwner
                ? const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.dashboard_outlined),
                      activeIcon: Icon(Icons.dashboard, color: AppColors.primary),
                      label: 'Dashboard',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_work_outlined),
                      activeIcon: Icon(Icons.home_work, color: AppColors.primary),
                      label: 'Properties',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline),
                      activeIcon: Icon(Icons.person, color: AppColors.primary),
                      label: 'Profile',
                    ),
                  ]
                : const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_outlined),
                      activeIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.search),
                      activeIcon: Icon(Icons.search, color: AppColors.primary),
                      label: 'Search',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.bookmark_border),
                      activeIcon: Icon(Icons.bookmark),
                      label: 'Bookings',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline),
                      activeIcon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
          ),
        ),
      ),
    );
  }
}

