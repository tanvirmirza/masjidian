import 'package:equatable/equatable.dart';

class Muhasabah extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final Map<String, bool> responses; // Question -> Answer
  final String? mood;
  final String? reflection;
  final int? spiritualScore;
  final List<String>? achievementBadges;

  const Muhasabah({
    required this.id,
    required this.userId,
    required this.date,
    required this.responses,
    this.mood,
    this.reflection,
    this.spiritualScore,
    this.achievementBadges,
  });

  int get positiveAnswers => responses.values.where((v) => v).length;
  
  double get completionPercentage => 
    (positiveAnswers / responses.length) * 100;

  Muhasabah copyWith({
    String? id,
    String? userId,
    DateTime? date,
    Map<String, bool>? responses,
    String? mood,
    String? reflection,
    int? spiritualScore,
    List<String>? achievementBadges,
  }) {
    return Muhasabah(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      responses: responses ?? this.responses,
      mood: mood ?? this.mood,
      reflection: reflection ?? this.reflection,
      spiritualScore: spiritualScore ?? this.spiritualScore,
      achievementBadges: achievementBadges ?? this.achievementBadges,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    date,
    responses,
    mood,
    reflection,
    spiritualScore,
    achievementBadges,
  ];
}
