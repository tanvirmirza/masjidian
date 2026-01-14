import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/prayer_log.dart';
import '../repositories/prayer_tracker_repository.dart';

class SavePrayerLog extends UseCase<void, SavePrayerLogParams> {
  final PrayerTrackerRepository repository;

  SavePrayerLog(this.repository);

  @override
  Future<Either<Failure, void>> call(SavePrayerLogParams params) {
    return repository.savePrayerLog(params.prayerLog);
  }
}

class SavePrayerLogParams {
  final PrayerLog prayerLog;

  SavePrayerLogParams({required this.prayerLog});
}

class GetPrayerLogs extends UseCase<List<PrayerLog>, GetPrayerLogsParams> {
  final PrayerTrackerRepository repository;

  GetPrayerLogs(this.repository);

  @override
  Future<Either<Failure, List<PrayerLog>>> call(GetPrayerLogsParams params) {
    return repository.getPrayerLogs(params.userId);
  }
}

class GetPrayerLogsParams {
  final String userId;

  GetPrayerLogsParams({required this.userId});
}

class GetPrayerLogsByDate
    extends UseCase<List<PrayerLog>, GetPrayerLogsByDateParams> {
  final PrayerTrackerRepository repository;

  GetPrayerLogsByDate(this.repository);

  @override
  Future<Either<Failure, List<PrayerLog>>> call(GetPrayerLogsByDateParams params) {
    return repository.getPrayerLogsByDate(params.userId, params.date);
  }
}

class GetPrayerLogsByDateParams {
  final String userId;
  final DateTime date;

  GetPrayerLogsByDateParams({
    required this.userId,
    required this.date,
  });
}
