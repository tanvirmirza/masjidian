import 'package:hive/hive.dart';
import '../../models/muhasabah_model.dart';

abstract class MuhasabahLocalDataSource {
  Future<void> saveMuhasabah(MuhasabahModel muhasabah);
  Future<MuhasabahModel?> getMuhasabahByDate(String userId, DateTime date);
  Future<List<MuhasabahModel>> getMuhasabahLogs(String userId);
  Future<void> deleteMuhasabah(String muhasabahId);
}

class MuhasabahLocalDataSourceImpl implements MuhasabahLocalDataSource {
  static const String boxName = 'muhasabah';
  
  final HiveInterface hive;

  MuhasabahLocalDataSourceImpl({required this.hive});

  @override
  Future<void> saveMuhasabah(MuhasabahModel muhasabah) async {
    final box = await hive.openBox<MuhasabahModel>(boxName);
    await box.put(muhasabah.id, muhasabah);
  }

  @override
  Future<MuhasabahModel?> getMuhasabahByDate(String userId, DateTime date) async {
    final box = await hive.openBox<MuhasabahModel>(boxName);
    try {
      final result = box.values.firstWhere((m) =>
          m.userId == userId &&
          m.date.year == date.year &&
          m.date.month == date.month &&
          m.date.day == date.day);
      return result;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<MuhasabahModel>> getMuhasabahLogs(String userId) async {
    final box = await hive.openBox<MuhasabahModel>(boxName);
    return box.values
        .where((m) => m.userId == userId)
        .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Future<void> deleteMuhasabah(String muhasabahId) async {
    final box = await hive.openBox<MuhasabahModel>(boxName);
    await box.delete(muhasabahId);
  }
}
