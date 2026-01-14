import 'package:hive/hive.dart';

///part 'prayer_log_model.g.dart';

@HiveType(typeId: 5)
class PrayerLogModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String prayerName;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final bool prayed;

  @HiveField(5)
  final bool inJamaat;

  @HiveField(6)
  final String? mosqueId;

  @HiveField(7)
  final String? notes;

  PrayerLogModel({
    required this.id,
    required this.userId,
    required this.prayerName,
    required this.date,
    required this.prayed,
    this.inJamaat = false,
    this.mosqueId,
    this.notes,
  });

  factory PrayerLogModel.fromJson(Map<String, dynamic> json) {
    return PrayerLogModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      prayerName: json['prayerName'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      prayed: json['prayed'] ?? false,
      inJamaat: json['inJamaat'] ?? false,
      mosqueId: json['mosqueId'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'prayerName': prayerName,
      'date': date.toIso8601String(),
      'prayed': prayed,
      'inJamaat': inJamaat,
      'mosqueId': mosqueId,
      'notes': notes,
    };
  }
}
