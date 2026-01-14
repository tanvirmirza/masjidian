import 'package:hive/hive.dart';

///part 'ayah_model.g.dart';

@HiveType(typeId: 3)
class AyahModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String surahName;

  @HiveField(2)
  final int surahNumber;

  @HiveField(3)
  final int ayahNumber;

  @HiveField(4)
  final String arabicText;

  @HiveField(5)
  final String translation;

  @HiveField(6)
  final String? tafsir;

  @HiveField(7)
  final String? audioUrl;

  @HiveField(8)
  final List<String>? relatedMoods;

  @HiveField(9)
  final DateTime? suggestedDate;

  AyahModel({
    required this.id,
    required this.surahName,
    required this.surahNumber,
    required this.ayahNumber,
    required this.arabicText,
    required this.translation,
    this.tafsir,
    this.audioUrl,
    this.relatedMoods,
    this.suggestedDate,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      id: json['id'] ?? '',
      surahName: json['surahName'] ?? '',
      surahNumber: json['surahNumber'] ?? 0,
      ayahNumber: json['ayahNumber'] ?? 0,
      arabicText: json['arabicText'] ?? '',
      translation: json['translation'] ?? '',
      tafsir: json['tafsir'],
      audioUrl: json['audioUrl'],
      relatedMoods: List<String>.from(json['relatedMoods'] ?? []),
      suggestedDate: json['suggestedDate'] != null 
        ? DateTime.parse(json['suggestedDate']) 
        : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surahName': surahName,
      'surahNumber': surahNumber,
      'ayahNumber': ayahNumber,
      'arabicText': arabicText,
      'translation': translation,
      'tafsir': tafsir,
      'audioUrl': audioUrl,
      'relatedMoods': relatedMoods,
      'suggestedDate': suggestedDate?.toIso8601String(),
    };
  }
}
