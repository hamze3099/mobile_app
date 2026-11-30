import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'about_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final AppState appState;

  const ProfileScreen({super.key, required this.appState});

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.logout, color: Colors.redAccent),
              SizedBox(width: 8),
              Text('Log Out'),
            ],
          ),
          content: const Text(
            'Are you sure you want to log out of Wayfinder? You can log back in at any time.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(ctx);
                appState.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginScreen(appState: appState),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Log Out'),
            ),
          ],
        );
      },
    );
  }

  void _showEditAvatarDialog(BuildContext context) {
    final controller = TextEditingController(text: appState.user.avatarUrl);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.add_a_photo_outlined),
              SizedBox(width: 8),
              Text('Profile Photo'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Provide an image URL to set your custom profile photo, or remove it to keep default initial.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'https://example.com/avatar.jpg',
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          actions: [
            if (appState.user.avatarUrl.isNotEmpty)
              TextButton(
                onPressed: () {
                  appState.updateProfile(avatarUrl: '');
                  Navigator.pop(ctx);
                },
                child: const Text('Remove Photo', style: TextStyle(color: Colors.redAccent)),
              ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                appState.updateProfile(avatarUrl: controller.text.trim());
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = appState.user;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About Wayfinder',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            // User Avatar & Badges
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: user.avatarUrl.isNotEmpty ? NetworkImage(user.avatarUrl) : null,
                    backgroundColor: theme.colorScheme.primary.withAlpha(40),
                    child: user.avatarUrl.isEmpty
                        ? Text(
                            user.name.trim().isNotEmpty ? user.name.trim()[0].toUpperCase() : '?',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: () => _showEditAvatarDialog(context),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: theme.colorScheme.primary,
                        child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              user.name.isNotEmpty ? user.name : 'Wayfinder Traveler',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              user.email.isNotEmpty ? user.email : 'traveler@wayfinder.com',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withAlpha(25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${user.memberTier} • ${user.travelStyle.isNotEmpty ? user.travelStyle : 'Explorer'}',
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Profile Metrics Row
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.withAlpha(40)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildMetric('Trips Planned', '${appState.trips.length}'),
                  Container(height: 30, width: 1, color: Colors.grey.withAlpha(60)),
                  _buildMetric('Saved Places', '${appState.favoriteDestinations.length}'),
                  Container(height: 30, width: 1, color: Colors.grey.withAlpha(60)),
                  _buildMetric('Countries', '${user.countriesVisited}'),
                ],
              ),
            ),
            const SizedBox(height: 26),

            // Preferences & Settings Section
            _buildSectionHeader('Preferences & Preferences'),
            const SizedBox(height: 10),
            _buildSettingsContainer([
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text('Dark Mode Theme'),
                subtitle: Text(appState.isDarkMode ? 'Dark enabled' : 'Light enabled'),
                trailing: Switch(
                  value: appState.isDarkMode,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (val) => appState.toggleTheme(),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text('Trip Reminders & Alerts'),
                subtitle: const Text('Receive itinerary notifications'),
                trailing: Switch(
                  value: appState.notificationsEnabled,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (val) => appState.toggleNotifications(),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.currency_exchange),
                title: const Text('Preferred Currency'),
                subtitle: Text(appState.selectedCurrency),
                trailing: DropdownButton<String>(
                  value: appState.selectedCurrency,
                  underline: const SizedBox(),
                  items: ['USD (\$)', 'EUR (€)', 'GBP (£)', 'JPY (¥)']
                      .map((curr) => DropdownMenuItem(value: curr, child: Text(curr)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) appState.setCurrency(val);
                  },
                ),
              ),
            ]),
            const SizedBox(height: 22),

            // General & App Information
            _buildSectionHeader('Support & Information'),
            const SizedBox(height: 10),
            _buildSettingsContainer([
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About Wayfinder'),
                subtitle: const Text('App mission, team, and version'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutScreen()),
                  );
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.smart_toy_outlined),
                title: const Text('Travel AI Guide'),
                subtitle: const Text('Ask packing, visa, and flight advice'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () => appState.setNavIndex(6),
              ),
            ]),
            const SizedBox(height: 32),

            // LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _showLogoutConfirmation(context),
                icon: const Icon(Icons.logout),
                label: const Text('Log Out of Wayfinder'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
      ),
    );
  }

  Widget _buildSettingsContainer(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(15),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(children: children),
    );
  }
}

