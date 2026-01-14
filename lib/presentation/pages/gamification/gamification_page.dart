import 'package:flutter/material.dart';

class GamificationPage extends StatelessWidget {
  const GamificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final badgesList = [
      {
        'title': 'Fajr Champion',
        'description': '10 Fajr prayers in Jamaat',
        'icon': Icons.wb_sunny,
      },
      {
        'title': '7-Day Hero',
        'description': '7-day prayer streak',
        'icon': Icons.calendar_month,
      },
      {
        'title': 'Month Master',
        'description': '30-day prayer streak',
        'icon': Icons.star,
      },
      {
        'title': 'Reflection Seeker',
        'description': '10 Muhasabah entries',
        'icon': Icons.lightbulb,
      },
      {
        'title': 'Mosque Regular',
        'description': '50 Jamaat attendances',
        'icon': Icons.mosque_sharp,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Badges & Streaks'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Stats Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem(
                      context,
                      icon: Icons.whatshot,
                      label: 'Current Streak',
                      value: '7',
                    ),
                    _buildStatItem(
                      context,
                      icon: Icons.flag,
                      label: 'Longest Streak',
                      value: '21',
                    ),
                    _buildStatItem(
                      context,
                      icon: Icons.card_giftcard,
                      label: 'Total Badges',
                      value: '3',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Available Badges',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: badgesList.length,
              itemBuilder: (context, index) {
                final badge = badgesList[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          badge['icon'] as IconData,
                          size: 48,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          badge['title'] as String,
                          style: Theme.of(context).textTheme.labelLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          badge['description'] as String,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: Colors.grey[600]),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }
}
