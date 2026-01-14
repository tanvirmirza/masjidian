import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import '../../bloc/mosque/mosque_bloc.dart';
import '../../widgets/common/mosque_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedTab = 0; // 0 = List, 1 = Map
  late Position _userPosition;

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    try {
      final permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      final position = await Geolocator.getCurrentPosition();
      setState(() {
        _userPosition = position;
      });

      if (mounted) {
        context.read<MosqueBloc>().add(
              GetNearbyMosquesEvent(
                latitude: position.latitude,
                longitude: position.longitude,
              ),
            );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error getting location: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Masjidian'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Switcher
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTab = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedTab == 0
                                ? Theme.of(context).colorScheme.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.list,
                            color: _selectedTab == 0
                                ? Theme.of(context).colorScheme.primary
                                : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'List',
                            style: TextStyle(
                              color: _selectedTab == 0
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.grey,
                              fontWeight: _selectedTab == 0
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Expanded(
                //   child: GestureDetector(
                //     onTap: () => setState(() => _selectedTab = 1),
                //     child: Container(
                //       padding: const EdgeInsets.symmetric(vertical: 12),
                //       decoration: BoxDecoration(
                //         border: Border(
                //           bottom: BorderSide(
                //             color: _selectedTab == 1
                //                 ? Theme.of(context).colorScheme.primary
                //                 : Colors.transparent,
                //             width: 2,
                //           ),
                //         ),
                //       ),
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         children: [
                //           Icon(
                //             Icons.map,
                //             color: _selectedTab == 1
                //                 ? Theme.of(context).colorScheme.primary
                //                 : Colors.grey,
                //           ),
                //           const SizedBox(width: 8),
                //           Text(
                //             'Map',
                //             style: TextStyle(
                //               color: _selectedTab == 1
                //                   ? Theme.of(context).colorScheme.primary
                //                   : Colors.grey,
                //               fontWeight: _selectedTab == 1
                //                   ? FontWeight.bold
                //                   : FontWeight.normal,
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          // Content
          // Expanded(
          //   child: _selectedTab == 0 ? _buildListView() : _buildMapView(),
          // ),
        ],
      ),
      
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/ar-qibla');
        },
        label: const Text('AR Qibla'),
        icon: const Icon(Icons.compass_calibration),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Text(
                'Masjidian',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.mood),
              title: const Text('Mood & Ayah'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/mood-ayah');
              },
            ),
            ListTile(
              leading: const Icon(Icons.library_books),
              title: const Text('Daily Muhasabah'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/muhasabah');
              },
            ),
            ListTile(
              leading: const Icon(Icons.assessment),
              title: const Text('Prayer Tracker'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/prayer-tracker');
              },
            ),
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text('Badges & Streaks'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/gamification');
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Contributors'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/contributors');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement logout
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView() {
    return BlocBuilder<MosqueBloc, MosqueState>(
      builder: (context, state) {
        if (state is MosqueLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is NearbyMosquesLoaded) {
          if (state.mosques.isEmpty) {
            return const Center(child: Text('No mosques found'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.mosques.length,
            itemBuilder: (context, index) {
              final mosque = state.mosques[index];
              return MosqueCard(mosque: mosque);
            },
          );
        } else if (state is MosqueError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${state.message}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _getUserLocation,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return const Center(child: Text('Please enable location services'));
      },
    );
  }

  Widget _buildMapView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.map, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          const Text('Map View - Integration with Google Maps'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement Google Maps integration
            },
            child: const Text('Enable Map'),
          ),
        ],
      ),
    );
  }
}
