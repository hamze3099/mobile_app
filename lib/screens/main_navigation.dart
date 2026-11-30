import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'home_screen.dart';
import 'destinations_screen.dart';
import 'trip_planner_screen.dart';
import 'map_screen.dart';
import 'dashboard_screen.dart';
import 'profile_screen.dart';
import 'chatbot_screen.dart';
import 'about_screen.dart';
import 'login_screen.dart';

class MainNavigation extends StatefulWidget {
  final AppState appState;

  const MainNavigation({super.key, required this.appState});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = widget.appState.user;
    final currentIndex = widget.appState.currentNavIndex;

    // Pages corresponding to indices 0..6
    final List<Widget> pages = [
      HomeScreen(appState: widget.appState),
      DestinationsScreen(appState: widget.appState),
      TripPlannerScreen(appState: widget.appState),
      MapScreen(appState: widget.appState),
      DashboardScreen(appState: widget.appState),
      ProfileScreen(appState: widget.appState),
      ChatbotScreen(appState: widget.appState),
    ];

    // Safe clamped index
    final safeIndex = (currentIndex >= 0 && currentIndex < pages.length) ? currentIndex : 0;

    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        return Scaffold(
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                UserAccountsDrawerHeader(
                  accountName: Text(
                    user.name.isNotEmpty ? user.name : 'Wayfinder Traveler',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  accountEmail: Text(user.email.isNotEmpty ? user.email : 'traveler@wayfinder.com'),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: user.avatarUrl.isNotEmpty ? NetworkImage(user.avatarUrl) : null,
                    backgroundColor: Colors.white,
                    child: user.avatarUrl.isEmpty
                        ? Text(
                            user.name.trim().isNotEmpty ? user.name.trim()[0].toUpperCase() : '?',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : null,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [theme.colorScheme.primary, theme.colorScheme.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home_outlined),
                  title: const Text('Home'),
                  selected: safeIndex == 0,
                  onTap: () {
                    widget.appState.setNavIndex(0);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.explore_outlined),
                  title: const Text('Explore Destinations'),
                  selected: safeIndex == 1,
                  onTap: () {
                    widget.appState.setNavIndex(1);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.add_task_outlined),
                  title: const Text('Trip Planner'),
                  selected: safeIndex == 2,
                  onTap: () {
                    widget.appState.setNavIndex(2);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.map_outlined),
                  title: const Text('Destinations Map'),
                  selected: safeIndex == 3,
                  onTap: () {
                    widget.appState.setNavIndex(3);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.dashboard_outlined),
                  title: const Text('Dashboard'),
                  selected: safeIndex == 4,
                  onTap: () {
                    widget.appState.setNavIndex(4);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.smart_toy_outlined),
                  title: const Text('AI Travel Assistant'),
                  selected: safeIndex == 6,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'AI',
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  onTap: () {
                    widget.appState.setNavIndex(6);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Profile & Settings'),
                  selected: safeIndex == 5,
                  onTap: () {
                    widget.appState.setNavIndex(5);
                    Navigator.pop(context);
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About Wayfinder'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AboutScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.redAccent),
                  title: const Text('Log Out', style: TextStyle(color: Colors.redAccent)),
                  onTap: () {
                    Navigator.pop(context);
                    widget.appState.logout();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(appState: widget.appState),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          body: IndexedStack(
            index: safeIndex,
            children: pages,
          ),
          floatingActionButton: safeIndex != 6
              ? FloatingActionButton.extended(
                  onPressed: () => widget.appState.setNavIndex(6),
                  icon: const Icon(Icons.smart_toy, color: Colors.white),
                  label: const Text('AI Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  backgroundColor: theme.colorScheme.primary,
                  elevation: 4,
                )
              : null,
          bottomNavigationBar: NavigationBar(
            selectedIndex: safeIndex > 4 ? (safeIndex == 5 ? 0 : 0) : safeIndex,
            onDestinationSelected: (index) {
              widget.appState.setNavIndex(index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore),
                label: 'Explore',
              ),
              NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: 'Planner',
              ),
              NavigationDestination(
                icon: Icon(Icons.map_outlined),
                selectedIcon: Icon(Icons.map),
                label: 'Map',
              ),
              NavigationDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
            ],
          ),
        );
      },
    );
  }
}

