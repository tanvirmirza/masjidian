import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class ArQiblaPage extends StatefulWidget {
  const ArQiblaPage({super.key});

  @override
  State<ArQiblaPage> createState() => _ArQiblaPageState();
}

class _ArQiblaPageState extends State<ArQiblaPage> {
  double _qiblaDirection = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getQiblaDirection();
  }

  Future<void> _getQiblaDirection() async {
    try {
      final permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      final position = await Geolocator.getCurrentPosition();
      
      // Qibla calculation (approximate)
      // For actual implementation, use a proper library
      final qibla = _calculateQibla(position.latitude, position.longitude);
      
      setState(() {
        _qiblaDirection = qibla;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  double _calculateQibla(double latitude, double longitude) {
    // Kaaba coordinates
    const double meccaLat = 21.4225;
    const double meccaLng = 39.8263;

    final double lat1 = latitude * (3.14159 / 180);
    final double lon1 = longitude * (3.14159 / 180);
    final double lat2 = meccaLat * (3.14159 / 180);
    final double lon2 = meccaLng * (3.14159 / 180);

    final double y = (sin(lon2 - lon1)) *
        (cos(lat2));
    final double x = (cos(lat1) * sin(lat2)) -
        (sin(lat1) * cos(lat2) * cos(lon2 - lon1));

    var bearing = (atan2(y, x) * (180 / 3.14159)) + 360;
    bearing = bearing % 360;

    return bearing;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AR Qibla Finder'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey[200],
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Compass Circle
                        CustomPaint(
                          painter: CompassPainter(
                            heading: _qiblaDirection,
                          ),
                          size: Size.infinite,
                        ),
                        // Qibla Arrow
                        Transform.rotate(
                          angle: (_qiblaDirection * 3.14159) / 180,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_upward,
                                size: 48,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Qibla Direction',
                                style:
                                    Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Info Card
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            'Qibla Direction',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${_qiblaDirection.toStringAsFixed(1)}°',
                            style:
                                Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _getDirection(_qiblaDirection),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ElevatedButton(
                    onPressed: _getQiblaDirection,
                    child: const Text('Recalculate'),
                  ),
                ),
              ],
            ),
    );
  }

  String _getDirection(double bearing) {
    if (bearing < 45) return 'North';
    if (bearing < 135) return 'East';
    if (bearing < 225) return 'South';
    if (bearing < 315) return 'West';
    return 'North';
  }
}

class CompassPainter extends CustomPainter {
  final double heading;

  CompassPainter({required this.heading});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Draw circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Draw cardinal directions
    _drawDirection(canvas, center, radius, 'N', 0);
    _drawDirection(canvas, center, radius, 'E', 90);
    _drawDirection(canvas, center, radius, 'S', 180);
    _drawDirection(canvas, center, radius, 'W', 270);
  }

  void _drawDirection(
    Canvas canvas,
    Offset center,
    double radius,
    String direction,
    double angle,
  ) {
    final angleRad = (angle * 3.14159) / 180;
    final x = center.dx + radius * sin(angleRad);
    final y = center.dy - radius * cos(angleRad);

    final textPainter = TextPainter(
      text: TextSpan(
        text: direction,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(x - textPainter.width / 2, y - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(CompassPainter oldDelegate) {
    return oldDelegate.heading != heading;
  }
}
