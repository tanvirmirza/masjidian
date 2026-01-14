import 'package:hive/hive.dart';

///part 'badge_model.g.dart';

@HiveType(typeId: 6)
class BadgeModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String iconUrl;

  @HiveField(4)
  final DateTime earnedAt;

  @HiveField(5)
  final String type;

  BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.earnedAt,
    required this.type,
  });

  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      iconUrl: json['iconUrl'] ?? '',
      earnedAt: DateTime.parse(json['earnedAt'] ?? DateTime.now().toIso8601String()),
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconUrl': iconUrl,
      'earnedAt': earnedAt.toIso8601String(),
      'type': type,
    };
  }
}

@HiveType(typeId: 7)
class StreakModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String streakType;

  @HiveField(3)
  final int currentCount;

  @HiveField(4)
  final int longestCount;

  @HiveField(5)
  final DateTime lastUpdated;

  @HiveField(6)
  final DateTime startDate;

  StreakModel({
    required this.id,
    required this.userId,
    required this.streakType,
    required this.currentCount,
    required this.longestCount,
    required this.lastUpdated,
    required this.startDate,
  });

  factory StreakModel.fromJson(Map<String, dynamic> json) {
    return StreakModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      streakType: json['streakType'] ?? '',
      currentCount: json['currentCount'] ?? 0,
      longestCount: json['longestCount'] ?? 0,
      lastUpdated: DateTime.parse(json['lastUpdated'] ?? DateTime.now().toIso8601String()),
      startDate: DateTime.parse(json['startDate'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'streakType': streakType,
      'currentCount': currentCount,
      'longestCount': longestCount,
      'lastUpdated': lastUpdated.toIso8601String(),
      'startDate': startDate.toIso8601String(),
    };
  }
}
