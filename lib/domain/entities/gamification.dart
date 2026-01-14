import 'package:equatable/equatable.dart';

class Badge extends Equatable {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final DateTime earnedAt;
  final String type; // fajr_hero, consistency_7, consistency_30, etc.

  const Badge({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.earnedAt,
    required this.type,
  });

  Badge copyWith({
    String? id,
    String? title,
    String? description,
    String? iconUrl,
    DateTime? earnedAt,
    String? type,
  }) {
    return Badge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      earnedAt: earnedAt ?? this.earnedAt,
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    iconUrl,
    earnedAt,
    type,
  ];
}

class Streak extends Equatable {
  final String id;
  final String userId;
  final String streakType; // fajr_jamaat, prayer_consistency, etc.
  final int currentCount;
  final int longestCount;
  final DateTime lastUpdated;
  final DateTime startDate;

  const Streak({
    required this.id,
    required this.userId,
    required this.streakType,
    required this.currentCount,
    required this.longestCount,
    required this.lastUpdated,
    required this.startDate,
  });

  Streak copyWith({
    String? id,
    String? userId,
    String? streakType,
    int? currentCount,
    int? longestCount,
    DateTime? lastUpdated,
    DateTime? startDate,
  }) {
    return Streak(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      streakType: streakType ?? this.streakType,
      currentCount: currentCount ?? this.currentCount,
      longestCount: longestCount ?? this.longestCount,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      startDate: startDate ?? this.startDate,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    streakType,
    currentCount,
    longestCount,
    lastUpdated,
    startDate,
  ];
}
