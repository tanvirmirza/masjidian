import 'package:hive/hive.dart';
import '../../models/prayer_log_model.dart';

abstract class PrayerLogLocalDataSource {
  Future<void> savePrayerLog(PrayerLogModel log);
  Future<List<PrayerLogModel>> getPrayerLogs(String userId);
  Future<void> deletePrayerLog(String logId);
  Future<List<PrayerLogModel>> getPrayerLogsByDate(String userId, DateTime date);
}

class PrayerLogLocalDataSourceImpl implements PrayerLogLocalDataSource {
  static const String boxName = 'prayer_logs';
  
  final HiveInterface hive;

  PrayerLogLocalDataSourceImpl({required this.hive});

  @override
  Future<void> savePrayerLog(PrayerLogModel log) async {
    final box = await hive.openBox<PrayerLogModel>(boxName);
    await box.put(log.id, log);
  }

  @override
  Future<List<PrayerLogModel>> getPrayerLogs(String userId) async {
    final box = await hive.openBox<PrayerLogModel>(boxName);
    return box.values
        .where((log) => log.userId == userId)
        .toList();
  }

  @override
  Future<void> deletePrayerLog(String logId) async {
    final box = await hive.openBox<PrayerLogModel>(boxName);
    await box.delete(logId);
  }

  @override
  Future<List<PrayerLogModel>> getPrayerLogsByDate(String userId, DateTime date) async {
    final box = await hive.openBox<PrayerLogModel>(boxName);
    return box.values
        .where((log) =>
            log.userId == userId &&
            log.date.year == date.year &&
            log.date.month == date.month &&
            log.date.day == date.day)
        .toList();
  }
}
