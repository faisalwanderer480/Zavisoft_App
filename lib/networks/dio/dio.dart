import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../endpoints.dart';
import '../exception_handler/data_source.dart';

final Dio _dio = Dio(
  BaseOptions(
    baseUrl: fakestoreBaseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {
      NetworkConstants.CONTENT_TYPE: NetworkConstants.ACCEPT_TYPE,
      NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
    },
  ),
)..interceptors.add(_AuthInterceptor());

class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    if (token != null) {
      options.headers[NetworkConstants.AUTHORIZATION] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      throw DataSource.UNAUTHORISED.getFailure();
    }
    handler.next(err);
  }
}

/// GET request — matches your existing getHttp(endpoint) usage
Future<Response> getHttp(String endpoint) async {
  try {
    return await _dio.get(endpoint);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionError) {
      throw DataSource.NO_INTERNET.getFailure();
    }
    throw DataSource.DEFAULT.getFailure();
  }
}

/// POST request — matches your postHttp(endpoint, data) usage
Future<Response> postHttp(String endpoint, Map<String, dynamic> data) async {
  try {
    return await _dio.post(endpoint, data: data);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionError) {
      throw DataSource.NO_INTERNET.getFailure();
    }
    throw DataSource.DEFAULT.getFailure();
  }
}
