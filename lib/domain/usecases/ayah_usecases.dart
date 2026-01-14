import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/ayah.dart';
import '../repositories/ayah_repository.dart';

class GetMoodBasedAyah extends UseCase<Ayah, GetMoodBasedAyahParams> {
  final AyahRepository repository;

  GetMoodBasedAyah(this.repository);

  @override
  Future<Either<Failure, Ayah>> call(GetMoodBasedAyahParams params) {
    return repository.getMoodBasedAyah(params.mood);
  }
}

class GetMoodBasedAyahParams {
  final String mood;

  GetMoodBasedAyahParams({required this.mood});
}

class GetAyahOfDay extends UseCase<Ayah, NoParams> {
  final AyahRepository repository;

  GetAyahOfDay(this.repository);

  @override
  Future<Either<Failure, Ayah>> call(NoParams params) {
    return repository.getAyahOfDay();
  }
}

class NoParams {
  const NoParams();
}
