import 'package:equatable/equatable.dart';

class PrayerLog extends Equatable {
  final String id;
  final String userId;
  final String prayerName;
  final DateTime date;
  final bool prayed;
  final bool inJamaat;
  final String? mosqueId;
  final String? notes;

  const PrayerLog({
    required this.id,
    required this.userId,
    required this.prayerName,
    required this.date,
    required this.prayed,
    this.inJamaat = false,
    this.mosqueId,
    this.notes,
  });

  PrayerLog copyWith({
    String? id,
    String? userId,
    String? prayerName,
    DateTime? date,
    bool? prayed,
    bool? inJamaat,
    String? mosqueId,
    String? notes,
  }) {
    return PrayerLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      prayerName: prayerName ?? this.prayerName,
      date: date ?? this.date,
      prayed: prayed ?? this.prayed,
      inJamaat: inJamaat ?? this.inJamaat,
      mosqueId: mosqueId ?? this.mosqueId,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    prayerName,
    date,
    prayed,
    inJamaat,
    mosqueId,
    notes,
  ];
}
