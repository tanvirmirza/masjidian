import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/mosque.dart';
import '../repositories/mosque_repository.dart';

class GetNearbyMosques extends UseCase<List<Mosque>, GetNearbyMosquesParams> {
  final MosqueRepository repository;

  GetNearbyMosques(this.repository);

  @override
  Future<Either<Failure, List<Mosque>>> call(GetNearbyMosquesParams params) {
    return repository.getNearbyMosques(params.latitude, params.longitude);
  }
}

class GetNearbyMosquesParams {
  final double latitude;
  final double longitude;

  GetNearbyMosquesParams({
    required this.latitude,
    required this.longitude,
  });
}

class GetMosqueDetails extends UseCase<Mosque, GetMosqueDetailsParams> {
  final MosqueRepository repository;

  GetMosqueDetails(this.repository);

  @override
  Future<Either<Failure, Mosque>> call(GetMosqueDetailsParams params) {
    return repository.getMosqueDetails(params.mosqueId);
  }
}

class GetMosqueDetailsParams {
  final String mosqueId;

  GetMosqueDetailsParams({required this.mosqueId});
}
