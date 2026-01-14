import 'package:equatable/equatable.dart';

class Ayah extends Equatable {
  final String id;
  final String surahName;
  final int surahNumber;
  final int ayahNumber;
  final String arabicText;
  final String translation;
  final String? tafsir;
  final String? audioUrl;
  final List<String>? relatedMoods;
  final DateTime? suggestedDate;

  const Ayah({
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

  String get fullReference => '$surahName $ayahNumber';

  Ayah copyWith({
    String? id,
    String? surahName,
    int? surahNumber,
    int? ayahNumber,
    String? arabicText,
    String? translation,
    String? tafsir,
    String? audioUrl,
    List<String>? relatedMoods,
    DateTime? suggestedDate,
  }) {
    return Ayah(
      id: id ?? this.id,
      surahName: surahName ?? this.surahName,
      surahNumber: surahNumber ?? this.surahNumber,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      arabicText: arabicText ?? this.arabicText,
      translation: translation ?? this.translation,
      tafsir: tafsir ?? this.tafsir,
      audioUrl: audioUrl ?? this.audioUrl,
      relatedMoods: relatedMoods ?? this.relatedMoods,
      suggestedDate: suggestedDate ?? this.suggestedDate,
    );
  }

  @override
  List<Object?> get props => [
    id,
    surahName,
    surahNumber,
    ayahNumber,
    arabicText,
    translation,
    tafsir,
    audioUrl,
    relatedMoods,
    suggestedDate,
  ];
}
