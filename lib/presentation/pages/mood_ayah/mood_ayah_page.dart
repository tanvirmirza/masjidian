import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masjidian/core/constants/app_constants.dart';
import '../../bloc/ayah/ayah_bloc.dart';

class MoodAyahPage extends StatefulWidget {
  const MoodAyahPage({super.key});

  @override
  State<MoodAyahPage> createState() => _MoodAyahPageState();
}

class _MoodAyahPageState extends State<MoodAyahPage> {
  String? _selectedMood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood-Based Ayah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'How are you feeling today?',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AppConstants.moods.map((mood) {
                final isSelected = _selectedMood == mood;
                return ChoiceChip(
                  label: Text(mood),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedMood = selected ? mood : null;
                    });
                    if (selected) {
                      context.read<AyahBloc>().add(
                            GetMoodBasedAyahEvent(mood: mood),
                          );
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            BlocBuilder<AyahBloc, AyahState>(
              builder: (context, state) {
                if (state is AyahLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is AyahLoaded) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            state.ayah.fullReference,
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              state.ayah.arabicText,
                              style: const TextStyle(
                                fontSize: 24,
                                fontFamily: 'Amiri',
                                height: 2,
                                
                                //textDirection: TextDirection.rtl,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Translation',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.ayah.translation,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.justify,
                          ),
                          if (state.ayah.tafsir != null) ...[
                            const SizedBox(height: 16),
                            Text(
                              'Tafsir',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.ayah.tafsir!,
                              style: Theme.of(context).textTheme.bodySmall,
                              textAlign: TextAlign.justify,
                            ),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                icon: const Icon(Icons.share),
                                label: const Text('Share'),
                                onPressed: () {
                                  // TODO: Implement share
                                },
                              ),
                              ElevatedButton.icon(
                                icon: const Icon(Icons.bookmark),
                                label: const Text('Save'),
                                onPressed: () {
                                  // TODO: Implement save
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is AyahError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Error: ${state.message}'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            if (_selectedMood != null) {
                              context.read<AyahBloc>().add(
                                    GetMoodBasedAyahEvent(mood: _selectedMood!),
                                  );
                            }
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
