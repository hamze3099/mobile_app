import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Wayfinder'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // App Logo
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [theme.colorScheme.primary, theme.colorScheme.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withAlpha(70),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.explore_rounded,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Wayfinder',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Version 1.0.0 (Release Build)',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),

            // Mission Statement Box
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.withAlpha(40)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: theme.colorScheme.primary, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Project Description',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Wayfinder is a smart travel planner mobile application designed to help users organize and plan their trips easily in one place. '
                    'The app allows users to explore travel destinations, view information about places they may want to visit, and create personalized travel plans based on their destination, travel dates, budget, and interests. '
                    'It also helps users manage their planned trips, view destinations on a map, and use a chatbot assistant page to ask travel-related questions and receive helpful guidance while planning their journeys. '
                    'These features make the travel-planning process simpler, clearer, and more convenient.',
                    style: TextStyle(fontSize: 13, height: 1.55),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Core Features List
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Key Application Features',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildFeatureTile(
              icon: Icons.travel_explore,
              title: 'Explore Destinations',
              description: 'Browse curated world cities, beaches, and nature retreats with budgets and seasonal advice.',
              theme: theme,
            ),
            _buildFeatureTile(
              icon: Icons.calendar_month,
              title: 'Personalized Trip Planner',
              description: 'Generate multi-day tailored itineraries based on travel dates, budget tiers, and traveler interests.',
              theme: theme,
            ),
            _buildFeatureTile(
              icon: Icons.map,
              title: 'Interactive Destinations Map',
              description: 'View destinations geographically on a visual map canvas with interactive pins and direct previews.',
              theme: theme,
            ),
            _buildFeatureTile(
              icon: Icons.smart_toy,
              title: 'AI Travel Chatbot Guide',
              description: 'Ask instant travel questions with ready presets for packing, cheap flights, food safety, and visas.',
              theme: theme,
            ),
            _buildFeatureTile(
              icon: Icons.dashboard_customize,
              title: 'Comprehensive Dashboard',
              description: 'Track planned trips, managed budgets, saved locations, and traveler statistics at a glance.',
              theme: theme,
            ),
            const SizedBox(height: 24),

            // Academic Project Information
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withAlpha(20),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.primary.withAlpha(50)),
              ),
              child: Column(
                children: [
                  const Text(
                    'CSCI410 Mobile Application Development',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Student: Hamze Chehadeh • Lebanese International University (LIU)',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pure Flutter Architecture • 100% In-Memory Responsive State',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required String description,
    required ThemeData theme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withAlpha(25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
