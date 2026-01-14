import 'package:hive/hive.dart';

///part 'muhasabah_model.g.dart';

@HiveType(typeId: 4)
class MuhasabahModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final Map<String, bool> responses; // Question -> Answer

  @HiveField(4)
  final String? mood;

  @HiveField(5)
  final String? reflection;

  @HiveField(6)
  final int? spiritualScore;

  @HiveField(7)
  final List<String>? achievementBadges;

  MuhasabahModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.responses,
    this.mood,
    this.reflection,
    this.spiritualScore,
    this.achievementBadges,
  });

  factory MuhasabahModel.fromJson(Map<String, dynamic> json) {
    return MuhasabahModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      responses: Map<String, bool>.from(json['responses'] ?? {}),
      mood: json['mood'],
      reflection: json['reflection'],
      spiritualScore: json['spiritualScore'],
      achievementBadges: List<String>.from(json['achievementBadges'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'responses': responses,
      'mood': mood,
      'reflection': reflection,
      'spiritualScore': spiritualScore,
      'achievementBadges': achievementBadges,
    };
  }
}
