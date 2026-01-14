import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/ayah.dart';
import '../../domain/repositories/ayah_repository.dart';
import '../datasources/remote/remote_data_source.dart';

class AyahRepositoryImpl implements AyahRepository {
  final RemoteDataSource remoteDataSource;

  AyahRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Ayah>> getMoodBasedAyah(String mood) async {
    try {
      final remoteData = await remoteDataSource.getMoodBasedAyah(mood);
      return Right(Ayah(
        id: remoteData.id,
        surahName: remoteData.surahName,
        surahNumber: remoteData.surahNumber,
        ayahNumber: remoteData.ayahNumber,
        arabicText: remoteData.arabicText,
        translation: remoteData.translation,
        tafsir: remoteData.tafsir,
        audioUrl: remoteData.audioUrl,
        relatedMoods: remoteData.relatedMoods,
        suggestedDate: remoteData.suggestedDate,
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Ayah>> getAyahOfDay() async {
    try {
      final remoteData = await remoteDataSource.getAyahOfDay();
      return Right(Ayah(
        id: remoteData.id,
        surahName: remoteData.surahName,
        surahNumber: remoteData.surahNumber,
        ayahNumber: remoteData.ayahNumber,
        arabicText: remoteData.arabicText,
        translation: remoteData.translation,
        tafsir: remoteData.tafsir,
        audioUrl: remoteData.audioUrl,
        relatedMoods: remoteData.relatedMoods,
        suggestedDate: remoteData.suggestedDate,
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
