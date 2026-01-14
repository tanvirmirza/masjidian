import 'package:dio/dio.dart';
import 'package:masjidian/core/constants/api_endpoints.dart';
import '../../models/mosque_model.dart';
import '../../models/ayah_model.dart';

abstract class RemoteDataSource {
  Future<List<MosqueModel>> getNearbyMosques(double lat, double lng);
  Future<MosqueModel> getMosqueDetails(String mosqueId);
  Future<void> updateMosqueJamaatTime(String mosqueId, Map<String, dynamic> data);
  Future<void> submitCrowdLevel(String mosqueId, String level);
  Future<AyahModel> getMoodBasedAyah(String mood);
  Future<AyahModel> getAyahOfDay();
  Future<void> markAttendance(String mosqueId, String prayerName);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final Dio dio;

  RemoteDataSourceImpl({required this.dio});

  @override
  Future<List<MosqueModel>> getNearbyMosques(double lat, double lng) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getMosques,
        queryParameters: {'lat': lat, 'lng': lng},
      );
      final List<dynamic> data = response.data['data'] ?? [];
      return data.map((m) => MosqueModel.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MosqueModel> getMosqueDetails(String mosqueId) async {
    try {
      final endpoint = ApiEndpoints.getMosqueDetails.replaceFirst('{id}', mosqueId);
      final response = await dio.get(endpoint);
      return MosqueModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateMosqueJamaatTime(String mosqueId, Map<String, dynamic> data) async {
    try {
      final endpoint = ApiEndpoints.updateMosqueJamaat.replaceFirst('{id}', mosqueId);
      await dio.put(endpoint, data: data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> submitCrowdLevel(String mosqueId, String level) async {
    try {
      final endpoint = ApiEndpoints.submitCrowdLevel.replaceFirst('{id}', mosqueId);
      await dio.post(endpoint, data: {'level': level});
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AyahModel> getMoodBasedAyah(String mood) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getMoodBasedAyah,
        queryParameters: {'mood': mood},
      );
      return AyahModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AyahModel> getAyahOfDay() async {
    try {
      final response = await dio.get(ApiEndpoints.getAyahOfDay);
      return AyahModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> markAttendance(String mosqueId, String prayerName) async {
    try {
      await dio.post(
        ApiEndpoints.markAttendance,
        data: {'mosqueId': mosqueId, 'prayerName': prayerName},
      );
    } catch (e) {
      rethrow;
    }
  }
}
