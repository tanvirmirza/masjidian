import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();

  late Dio _dio;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: AppConstants.defaultTimeoutSeconds),
        receiveTimeout: const Duration(seconds: AppConstants.defaultTimeoutSeconds),
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    );

    // Add logging interceptor in debug mode
    _dio.interceptors.add(LoggingInterceptor());
  }

  Dio get dio => _dio;

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void removeAuthToken() {
    _dio.options.headers.remove('Authorization');
  }
}

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('REQUEST: ${options.method} ${options.path}');
    print('HEADERS: ${options.headers}');
    if (options.data != null) {
      print('DATA: ${options.data}');
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('RESPONSE: ${response.statusCode}');
    print('DATA: ${response.data}');
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('ERROR: ${err.message}');
    print('ERROR TYPE: ${err.type}');
    return handler.next(err);
  }
}
