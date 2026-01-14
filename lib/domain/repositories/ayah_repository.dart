import 'package:dartz/dartz.dart';
import '../entities/ayah.dart';
import '../../core/errors/failures.dart';

abstract class AyahRepository {
  Future<Either<Failure, Ayah>> getMoodBasedAyah(String mood);
  Future<Either<Failure, Ayah>> getAyahOfDay();
}
