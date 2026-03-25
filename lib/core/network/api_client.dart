import 'package:dio/dio.dart';

import '../app_constants.dart';
import 'api_exception.dart';
import 'api_config.dart';

class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiConfig.baseUrl,
                connectTimeout: ApiConfig.connectTimeout,
                receiveTimeout: ApiConfig.receiveTimeout,
                headers: ApiConfig.defaultHeaders,
              ),
            ) {
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: false,
        responseBody: false,
        error: true,
      ),
    );
  }

  final Dio _dio;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
        options: headers != null ? Options(headers: headers) : null,
      );
      final data = response.data;
      if (data == null) {
        throw const ResponseFormatException(AppStrings.unexpectedResponse);
      }
      return data;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ResponseFormatException(AppStrings.unexpectedResponse);
    }
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      final responseData = response.data;
      if (responseData == null) {
        throw const ResponseFormatException(AppStrings.unexpectedResponse);
      }
      return responseData;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ResponseFormatException(AppStrings.unexpectedResponse);
    }
  }

  ApiException _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException(AppStrings.connectionTimeout);
      case DioExceptionType.connectionError:
        return const NetworkException(AppStrings.noInternet);
      case DioExceptionType.badResponse:
        final status = e.response?.statusCode;
        final serverMessage = _extractServerMessage(e.response?.data);
        if (status == 401) {
          return UnauthorizedException(
            serverMessage ?? AppStrings.invalidCredentials,
            statusCode: 401,
          );
        }
        if (status != null && status >= 500) {
          return ServerException(
            serverMessage ?? AppStrings.serverError,
            statusCode: status,
          );
        }
        if (status == 404) {
          return ServerException(
            serverMessage ?? AppStrings.resourceNotFound,
            statusCode: 404,
          );
        }
        return ServerException(
          serverMessage ??
              AppStrings.unexpectedStatusCode(status ?? 0),
          statusCode: status,
        );
      case DioExceptionType.cancel:
        return const NetworkException(AppStrings.requestCancelled);
      default:
        return const ApiException(AppStrings.genericError);
    }
  }

  String? _extractServerMessage(Object? data) {
    if (data is Map) {
      final v = data['message'];
      if (v is String && v.trim().isNotEmpty) return v.trim();
    }
    return null;
  }
}
