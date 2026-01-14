import 'package:dartz/dartz.dart';
import '../entities/mosque.dart';
import '../../core/errors/failures.dart';

abstract class MosqueRepository {
  Future<Either<Failure, List<Mosque>>> getNearbyMosques(
    double latitude,
    double longitude,
  );
  Future<Either<Failure, Mosque>> getMosqueDetails(String mosqueId);
}
