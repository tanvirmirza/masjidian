import 'package:flutter/material.dart';

class ContributorInfoPage extends StatelessWidget {
  const ContributorInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contributors = [
      {
        'name': 'Ahmed Hassan',
        'role': 'Lead Developer',
        'email': 'ahmed@example.com',
        'github': 'https://github.com/ahmed',
      },
      {
        'name': 'Fatima Al-Rashid',
        'role': 'UI/UX Designer',
        'email': 'fatima@example.com',
        'github': 'https://github.com/fatima',
      },
      {
        'name': 'Muhammad Khan',
        'role': 'Backend Developer',
        'email': 'muhammad@example.com',
        'github': 'https://github.com/muhammad',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contributors'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // About Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'About Masjidian',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Masjidian is a community-driven Islamic lifestyle app designed to help Muslims discover mosques, track prayers, and maintain spiritual consistency through gamification and AI-powered insights.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.language),
                      label: const Text('Visit Website'),
                      onPressed: () {
                        // TODO: Open website
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Development Team',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ...contributors.map((contributor) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            child: Text(
                              contributor['name']!.split(' ').first[0],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  contributor['name']!,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(
                                  contributor['role']!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.email, size: 16),
                              label: const Text('Email'),
                              onPressed: () {
                                // TODO: Open email
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.code, size: 16),
                              label: const Text('GitHub'),
                              onPressed: () {
                                // TODO: Open GitHub
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How to Contribute',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '1. Fork the repository on GitHub\n2. Create a feature branch\n3. Make your changes\n4. Submit a pull request\n\nVisit our GitHub for more details.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Open GitHub repo
                      },
                      child: const Text('View Repository'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
