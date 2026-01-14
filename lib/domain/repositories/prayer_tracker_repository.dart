import 'package:dartz/dartz.dart';
import '../entities/prayer_log.dart';
import '../../core/errors/failures.dart';

abstract class PrayerTrackerRepository {
  Future<Either<Failure, void>> savePrayerLog(PrayerLog log);
  Future<Either<Failure, List<PrayerLog>>> getPrayerLogs(String userId);
  Future<Either<Failure, List<PrayerLog>>> getPrayerLogsByDate(
    String userId,
    DateTime date,
  );
}
