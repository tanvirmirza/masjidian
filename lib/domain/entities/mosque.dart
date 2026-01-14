import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';

class Mosque extends Equatable {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String? imageUrl;
  final String? description;
  final String? imamId;
  final String? phoneNumber;
  final int reviews;
  final double rating;
  final DateTime createdAt;
  final CrowdLevel? currentCrowdLevel;

  const Mosque({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.imageUrl,
    this.description,
    this.imamId,
    this.phoneNumber,
    this.reviews = 0,
    this.rating = 0.0,
    required this.createdAt,
    this.currentCrowdLevel,
  });

  double getDistance(double userLatitude, double userLongitude) {
    return Geolocator.distanceBetween(
      userLatitude,
      userLongitude,
      latitude,
      longitude,
    ) / 1000; // Convert to km
  }

  Mosque copyWith({
    String? id,
    String? name,
    String? address,
    double? latitude,
    double? longitude,
    String? imageUrl,
    String? description,
    String? imamId,
    String? phoneNumber,
    int? reviews,
    double? rating,
    DateTime? createdAt,
    CrowdLevel? currentCrowdLevel,
  }) {
    return Mosque(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      imamId: imamId ?? this.imamId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      reviews: reviews ?? this.reviews,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      currentCrowdLevel: currentCrowdLevel ?? this.currentCrowdLevel,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    address,
    latitude,
    longitude,
    imageUrl,
    description,
    imamId,
    phoneNumber,
    reviews,
    rating,
    createdAt,
    currentCrowdLevel,
  ];
}

enum CrowdLevel {
  quiet,
  moderate,
  crowded,
}
