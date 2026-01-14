import 'package:hive/hive.dart';
import '../../models/mosque_model.dart';

abstract class MosqueLocalDataSource {
  Future<void> cacheMosques(List<MosqueModel> mosques);
  Future<List<MosqueModel>> getCachedMosques();
  Future<void> clearCache();
}

class MosqueLocalDataSourceImpl implements MosqueLocalDataSource {
  static const String boxName = 'mosques';
  
  final HiveInterface hive;

  MosqueLocalDataSourceImpl({required this.hive});

  @override
  Future<void> cacheMosques(List<MosqueModel> mosques) async {
    final box = await hive.openBox<MosqueModel>(boxName);
    await box.clear();
    for (var mosque in mosques) {
      await box.put(mosque.id, mosque);
    }
  }

  @override
  Future<List<MosqueModel>> getCachedMosques() async {
    final box = await hive.openBox<MosqueModel>(boxName);
    return box.values.toList();
  }

  @override
  Future<void> clearCache() async {
    final box = await hive.openBox<MosqueModel>(boxName);
    await box.clear();
  }
}
