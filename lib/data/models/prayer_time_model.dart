import 'package:hive/hive.dart';

//part 'prayer_time_model.g.dart';

@HiveType(typeId: 2)
class PrayerTimeModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String mosqueId;

  @HiveField(2)
  final String prayerName;

  @HiveField(3)
  final DateTime jammatTime;

  @HiveField(4)
  final DateTime endTime;

  @HiveField(5)
  final int attendanceCount;

  @HiveField(6)
  final DateTime updatedAt;

  @HiveField(7)
  final String? updatedByImamId;

  PrayerTimeModel({
    required this.id,
    required this.mosqueId,
    required this.prayerName,
    required this.jammatTime,
    required this.endTime,
    this.attendanceCount = 0,
    required this.updatedAt,
    this.updatedByImamId,
  });

  factory PrayerTimeModel.fromJson(Map<String, dynamic> json) {
    return PrayerTimeModel(
      id: json['id'] ?? '',
      mosqueId: json['mosqueId'] ?? '',
      prayerName: json['prayerName'] ?? '',
      jammatTime: DateTime.parse(json['jammatTime'] ?? DateTime.now().toIso8601String()),
      endTime: DateTime.parse(json['endTime'] ?? DateTime.now().toIso8601String()),
      attendanceCount: json['attendanceCount'] ?? 0,
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      updatedByImamId: json['updatedByImamId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mosqueId': mosqueId,
      'prayerName': prayerName,
      'jammatTime': jammatTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'attendanceCount': attendanceCount,
      'updatedAt': updatedAt.toIso8601String(),
      'updatedByImamId': updatedByImamId,
    };
  }
}
