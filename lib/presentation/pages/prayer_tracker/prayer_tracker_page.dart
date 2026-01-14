import 'package:flutter/material.dart';
import 'package:masjidian/core/constants/app_constants.dart';

class PrayerTrackerPage extends StatefulWidget {
  const PrayerTrackerPage({super.key});

  @override
  State<PrayerTrackerPage> createState() => _PrayerTrackerPageState();
}

class _PrayerTrackerPageState extends State<PrayerTrackerPage> {
  late Map<String, bool> _prayerStatus;

  @override
  void initState() {
    super.initState();
    _prayerStatus = {};
    for (var prayer in AppConstants.prayers) {
      _prayerStatus[prayer] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prayer Tracker'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Summary Card
            Card(
              color: Theme.of(context).colorScheme.primary,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Today\'s Prayer Status',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatColumn(
                          label: 'Prayed',
                          count: _prayerStatus.values
                              .where((v) => v)
                              .length
                              .toString(),
                          color: Colors.white,
                        ),
                        _buildStatColumn(
                          label: 'Remaining',
                          count: _prayerStatus.values
                              .where((v) => !v)
                              .length
                              .toString(),
                          color: Colors.white70,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Mark Your Prayers',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ..._prayerStatus.entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: entry.value
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey[300]!,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  color: entry.value
                      ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                      : Colors.transparent,
                ),
                child: CheckboxListTile(
                  title: Text(entry.key),
                  subtitle: const Text('Mark as prayed'),
                  value: entry.value,
                  onChanged: (value) {
                    setState(() {
                      _prayerStatus[entry.key] = value ?? false;
                    });
                  },
                ),
              );
            }),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Save Progress'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Prayer status saved!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn({
    required String label,
    required String count,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: color, fontSize: 12),
        ),
      ],
    );
  }
}
