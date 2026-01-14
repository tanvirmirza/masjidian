import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/prayer_log.dart';
import '../../domain/repositories/prayer_tracker_repository.dart';
import '../datasources/local/prayer_log_local_data_source.dart';

class PrayerTrackerRepositoryImpl implements PrayerTrackerRepository {
  final PrayerLogLocalDataSource localDataSource;

  PrayerTrackerRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, void>> savePrayerLog(PrayerLog log) async {
    try {
      final model = PrayerLogModelMapper.toModel(log);
      await localDataSource.savePrayerLog(model);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PrayerLog>>> getPrayerLogs(String userId) async {
    try {
      final logs = await localDataSource.getPrayerLogs(userId);
      return Right(logs
          .map((model) => PrayerLogModelMapper.toDomain(model))
          .toList());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PrayerLog>>> getPrayerLogsByDate(
    String userId,
    DateTime date,
  ) async {
    try {
      final logs = await localDataSource.getPrayerLogsByDate(userId, date);
      return Right(logs
          .map((model) => PrayerLogModelMapper.toDomain(model))
          .toList());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}

class PrayerLogModelMapper {
  static PrayerLog toDomain(dynamic model) {
    return PrayerLog(
      id: model.id,
      userId: model.userId,
      prayerName: model.prayerName,
      date: model.date,
      prayed: model.prayed,
      inJamaat: model.inJamaat,
      mosqueId: model.mosqueId,
      notes: model.notes,
    );
  }

  static dynamic toModel(PrayerLog domain) {
    // Return a map that can be used by the data source
    return {
      'id': domain.id,
      'userId': domain.userId,
      'prayerName': domain.prayerName,
      'date': domain.date,
      'prayed': domain.prayed,
      'inJamaat': domain.inJamaat,
      'mosqueId': domain.mosqueId,
      'notes': domain.notes,
    };
  }
}
