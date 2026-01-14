import 'package:flutter/material.dart';
import 'package:masjidian/core/constants/app_constants.dart';

class MuhasabahPage extends StatefulWidget {
  const MuhasabahPage({super.key});

  @override
  State<MuhasabahPage> createState() => _MuhasabahPageState();
}

class _MuhasabahPageState extends State<MuhasabahPage> {
  late Map<String, bool> _responses;
  String? _selectedMood;
  final TextEditingController _reflectionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _responses = {};
    for (var question in AppConstants.muhasabahQuestions) {
      _responses[question] = false;
    }
  }

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Muhasabah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Today\'s Reflection',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Take a moment to reflect on your day',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            Text(
              'How was your spiritual day?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: AppConstants.moods.map((mood) {
                final isSelected = _selectedMood == mood;
                return ChoiceChip(
                  label: Text(mood),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedMood = selected ? mood : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Text(
              'Daily Reflections',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ..._responses.entries.map((entry) {
              return CheckboxListTile(
                title: Text(entry.key),
                value: entry.value,
                onChanged: (value) {
                  setState(() {
                    _responses[entry.key] = value ?? false;
                  });
                },
              );
            }),
            const SizedBox(height: 24),
            Text(
              'Your Reflection',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _reflectionController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Share your thoughts and feelings...',
                labelText: 'Reflection',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // TODO: Save muhasabah
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Muhasabah saved!')),
                );
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Submit Reflection',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
