import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/mosque.dart';
import '../../domain/repositories/mosque_repository.dart';
import '../datasources/local/mosque_local_data_source.dart';
import '../datasources/remote/remote_data_source.dart';

class MosqueRepositoryImpl implements MosqueRepository {
  final RemoteDataSource remoteDataSource;
  final MosqueLocalDataSource localDataSource;

  MosqueRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Mosque>>> getNearbyMosques(
    double latitude,
    double longitude,
  ) async {
    try {
      final remoteData = await remoteDataSource.getNearbyMosques(latitude, longitude);
      await localDataSource.cacheMosques(remoteData);
      
      return Right(remoteData
          .map((model) => Mosque(
                id: model.id,
                name: model.name,
                address: model.address,
                latitude: model.latitude,
                longitude: model.longitude,
                imageUrl: model.imageUrl,
                description: model.description,
                imamId: model.imamId,
                phoneNumber: model.phoneNumber,
                reviews: model.reviews,
                rating: model.rating,
                createdAt: model.createdAt,
                currentCrowdLevel: _crowdLevelFromString(model.currentCrowdLevel),
              ))
          .toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Mosque>> getMosqueDetails(String mosqueId) async {
    try {
      final remoteData = await remoteDataSource.getMosqueDetails(mosqueId);
      return Right(Mosque(
        id: remoteData.id,
        name: remoteData.name,
        address: remoteData.address,
        latitude: remoteData.latitude,
        longitude: remoteData.longitude,
        imageUrl: remoteData.imageUrl,
        description: remoteData.description,
        imamId: remoteData.imamId,
        phoneNumber: remoteData.phoneNumber,
        reviews: remoteData.reviews,
        rating: remoteData.rating,
        createdAt: remoteData.createdAt,
        currentCrowdLevel: _crowdLevelFromString(remoteData.currentCrowdLevel),
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  CrowdLevel? _crowdLevelFromString(String? level) {
    if (level == null) return null;
    switch (level) {
      case 'quiet':
        return CrowdLevel.quiet;
      case 'moderate':
        return CrowdLevel.moderate;
      case 'crowded':
        return CrowdLevel.crowded;
      default:
        return null;
    }
  }
}
