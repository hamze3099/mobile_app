import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/stat_card.dart';
import '../widgets/trip_card.dart';

class DashboardScreen extends StatelessWidget {
  final AppState appState;

  const DashboardScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = appState.user;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Plan New Trip',
            onPressed: () => appState.setNavIndex(2),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    AppTheme.primaryDark,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: user.avatarUrl.isNotEmpty ? NetworkImage(user.avatarUrl) : null,
                    backgroundColor: Colors.white24,
                    child: user.avatarUrl.isEmpty
                        ? Text(
                            user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name.isNotEmpty ? user.name : 'Traveler',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.travelStyle.isNotEmpty ? user.travelStyle : 'Explorer',
                          style: TextStyle(
                            color: Colors.white.withAlpha(210),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.amber.withAlpha(200),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            user.memberTier,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Statistics Grid (4 Cards)
            const Text(
              'Trip Overview & Metrics',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: [
                StatCard(
                  title: 'Planned Trips',
                  value: '${appState.trips.length}',
                  icon: Icons.flight_takeoff,
                  color: Colors.blue,
                ),
                StatCard(
                  title: 'Saved Destinations',
                  value: '${appState.favoriteDestinations.length}',
                  icon: Icons.favorite,
                  color: Colors.redAccent,
                ),
                StatCard(
                  title: 'Budget Managed',
                  value: '\$${appState.totalBudgetManaged}',
                  icon: Icons.account_balance_wallet,
                  color: Colors.green,
                ),
                StatCard(
                  title: 'Countries Visited',
                  value: '${user.countriesVisited}',
                  icon: Icons.public,
                  color: Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Quick Operations Hub
            const Text(
              'Quick Shortcuts',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildHubCard(
                    icon: Icons.edit_calendar,
                    label: 'Create Plan',
                    color: Colors.teal,
                    isDark: isDark,
                    onTap: () => appState.setNavIndex(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildHubCard(
                    icon: Icons.explore,
                    label: 'Explore',
                    color: Colors.indigo,
                    isDark: isDark,
                    onTap: () => appState.setNavIndex(1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildHubCard(
                    icon: Icons.map,
                    label: 'Map Pins',
                    color: Colors.amber.shade800,
                    isDark: isDark,
                    onTap: () => appState.setNavIndex(3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Active Trips Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Active & Scheduled Trips',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => appState.setNavIndex(2),
                  child: const Text('Add Trip'),
                ),
              ],
            ),
            const SizedBox(height: 8),

            if (appState.trips.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.withAlpha(40)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.flight, size: 48, color: Colors.grey),
                    const SizedBox(height: 10),
                    const Text(
                      'No Active Itineraries',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'You do not have any planned itineraries right now.',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: () => appState.setNavIndex(2),
                      child: const Text('Start Trip Planner'),
                    ),
                  ],
                ),
              )
            else
              Column(
                children: appState.trips.map((trip) {
                  return TripCard(
                    trip: trip,
                    onTap: () => appState.setNavIndex(2),
                    onDelete: () => appState.deleteTrip(trip.id),
                  );
                }).toList(),
              ),

            const SizedBox(height: 24),

            // Recent Travel Activity Timeline
            const Text(
              'Recent Travel Activity',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildActivityItem(
              icon: Icons.auto_awesome,
              title: 'AI Travel Assistant Consulted',
              subtitle: 'Inquired about travel packing and flight optimization',
              time: '2 hours ago',
              color: Colors.purple,
            ),
            _buildActivityItem(
              icon: Icons.favorite,
              title: 'Destination Favorited',
              subtitle: 'Added Santorini, Greece to wishlist',
              time: 'Yesterday',
              color: Colors.redAccent,
            ),
            _buildActivityItem(
              icon: Icons.add_task,
              title: 'Itinerary Created',
              subtitle: 'Spring Blossoms & Temples in Kyoto, Japan',
              time: '2 days ago',
              color: Colors.teal,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHubCard({
    required IconData icon,
    required String label,
    required Color color,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withAlpha(40)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withAlpha(25),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withAlpha(25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

