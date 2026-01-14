import 'package:hive/hive.dart';

///part 'mosque_model.g.dart';

@HiveType(typeId: 1)
class MosqueModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String address;

  @HiveField(3)
  final double latitude;

  @HiveField(4)
  final double longitude;

  @HiveField(5)
  final String? imageUrl;

  @HiveField(6)
  final String? description;

  @HiveField(7)
  final String? imamId;

  @HiveField(8)
  final String? phoneNumber;

  @HiveField(9)
  final int reviews;

  @HiveField(10)
  final double rating;

  @HiveField(11)
  final DateTime createdAt;

  @HiveField(12)
  final String? currentCrowdLevel;

  MosqueModel({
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

  factory MosqueModel.fromJson(Map<String, dynamic> json) {
    return MosqueModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      imageUrl: json['imageUrl'],
      description: json['description'],
      imamId: json['imamId'],
      phoneNumber: json['phoneNumber'],
      reviews: json['reviews'] ?? 0,
      rating: (json['rating'] ?? 0.0).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      currentCrowdLevel: json['currentCrowdLevel'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'imageUrl': imageUrl,
      'description': description,
      'imamId': imamId,
      'phoneNumber': phoneNumber,
      'reviews': reviews,
      'rating': rating,
      'createdAt': createdAt.toIso8601String(),
      'currentCrowdLevel': currentCrowdLevel,
    };
  }
}
