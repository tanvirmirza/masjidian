import 'package:equatable/equatable.dart';

class PrayerTime extends Equatable {
  final String id;
  final String mosqueId;
  final String prayerName;
  final DateTime jammatTime;
  final DateTime endTime;
  final int attendanceCount;
  final DateTime updatedAt;
  final String? updatedByImamId;

  const PrayerTime({
    required this.id,
    required this.mosqueId,
    required this.prayerName,
    required this.jammatTime,
    required this.endTime,
    this.attendanceCount = 0,
    required this.updatedAt,
    this.updatedByImamId,
  });

  bool get isActive {
    final now = DateTime.now();
    return now.isAfter(jammatTime) && now.isBefore(endTime);
  }

  Duration get timeRemaining {
    final now = DateTime.now();
    if (now.isBefore(jammatTime)) {
      return jammatTime.difference(now);
    } else if (now.isBefore(endTime)) {
      return endTime.difference(now);
    }
    return Duration.zero;
  }

  PrayerTime copyWith({
    String? id,
    String? mosqueId,
    String? prayerName,
    DateTime? jammatTime,
    DateTime? endTime,
    int? attendanceCount,
    DateTime? updatedAt,
    String? updatedByImamId,
  }) {
    return PrayerTime(
      id: id ?? this.id,
      mosqueId: mosqueId ?? this.mosqueId,
      prayerName: prayerName ?? this.prayerName,
      jammatTime: jammatTime ?? this.jammatTime,
      endTime: endTime ?? this.endTime,
      attendanceCount: attendanceCount ?? this.attendanceCount,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedByImamId: updatedByImamId ?? this.updatedByImamId,
    );
  }

  @override
  List<Object?> get props => [
    id,
    mosqueId,
    prayerName,
    jammatTime,
    endTime,
    attendanceCount,
    updatedAt,
    updatedByImamId,
  ];
}
