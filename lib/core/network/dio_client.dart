// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:schoolo_teacher/core/error/exception.dart';
// import 'package:schoolo_teacher/core/utils/api_config.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class DioClient {
//   final Dio _dio;
//   bool _isRefreshing = false;

//   DioClient([Dio? dio]) : _dio = dio ?? Dio() {
//     _setupDio();
//   }

//   void _setupDio() {
//     _dio.options = BaseOptions(
//       baseUrl: ApiConfig.baseUrl,
//       connectTimeout: const Duration(seconds: 30),
//       receiveTimeout: const Duration(seconds: 30),
//       headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//       },
//     );

//     _dio.interceptors.add(InterceptorsWrapper(
//       onRequest: _onRequest,
//       onError: _onError,
//     ));
//   }

//   Future<void> _onRequest(
//       RequestOptions options, RequestInterceptorHandler handler) async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('access_token');

//     if (token != null) {
//       options.headers['Authorization'] = 'Bearer $token';
//       debugPrint('Attached Token: $token');
//     }
//     handler.next(options);
//   }

//   Future<void> _onError(
//       DioException error, ErrorInterceptorHandler handler) async {
//     if (error.response?.statusCode == 401 && !_isRefreshing) {
//       _isRefreshing = true;
//       try {
//         final newToken = await _refreshToken();
//         if (newToken != null) {
//           error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
//           final response = await _dio.fetch(error.requestOptions);
//           handler.resolve(response);
//           return;
//         }
//       } catch (e) {
//         handler.reject(error);
//       } finally {
//         _isRefreshing = false;
//       }
//     }
//     handler.next(error);
//   }

//   Future<String?> _refreshToken() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final refreshToken = prefs.getString('refresh_token');
//       if (refreshToken == null) return null;

//       final response = await Dio().post(
//         '${ApiConfig.baseUrl}/accounts/token/refresh/',
//         data: {'refresh': refreshToken},
//       );

//       if (response.statusCode == 200) {
//         final newAccessToken = response.data['access'];
//         await prefs.setString('access_token', newAccessToken);
//         debugPrint('Token Refreshed: $newAccessToken');
//         return newAccessToken;
//       }
//     } catch (e) {
//       debugPrint('Token Refresh Failed: $e');
//       await _clearSession();
//     }
//     return null;
//   }

//   Future<void> _clearSession() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('access_token');
//     await prefs.remove('refresh_token');
//   }

//   // Basic HTTP Methods
//   Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
//     try {
//       return await _dio.get(path, queryParameters: queryParams);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }

//   Future<Response> post(String path, dynamic data) async {
//     try {
//       return await _dio.post(path, data: data);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }
//  Future<Response> postWithToken(String path, dynamic data,  Options options,) async {
//     try {
//       return await _dio.post(path, data: data, options: options,);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }
//    Future<Response> postWithTokenn(String path, dynamic data) async {
//     final token = await accessToken;
//     if (token == null) {
//       throw Exception('Token is missing');
//     }
//     return await _dio.post(
//       path,
//       data: data,
//       options: Options(headers: {'Authorization': 'Bearer $token'}),
//     );
//   }

//    Future<String?> get accessToken async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('access_token'); // أو أي مفتاح تخزين آخر تستخدمه
//   }
//   Future<Response> gett(
//     String path, {
//     Map<String, dynamic>? queryParams,
//     required Options options,
//   }) async {
//     try {
//       return await _dio.get(
//         path,
//         queryParameters: queryParams,
//         options: options,
//       );
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }
//    Future<Response> patch(
//     String path,

//     Options options,
//   ) async {
//     try {
//       return await _dio.patch(
//         path,
//         options: options,
//       );
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }

//   Future<Response> put(String path, dynamic data, Options options) async {
//     try {
//       return await _dio.put(path, data: data, options: options);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }

//   Future<Response> delete(String path,  Options options,) async {
//     try {
//       return await _dio.delete(path, options: options,);
//     } on DioException catch (e) {
//       throw _handleError(e);
//     }
//   }
//   ServerException _handleError(DioException e) {
//   final response = e.response;
//   String errorMessage = 'An unexpected error occurred';

//   if (response != null) {
//     errorMessage = _parseErrorResponse(response.data) ??
//         'Server error: ${response.statusCode} - ${response.statusMessage}';

//     // معالجة حالات خاصة
//     if (response.statusCode == 413) {
//       errorMessage = 'File size exceeds the allowed limit';
//     } else if (response.statusCode == 415) {
//       errorMessage = 'Unsupported media type';
//     }
//   } else if (e.type == DioExceptionType.connectionTimeout) {
//     errorMessage = 'Connection timeout. Please check your internet connection';
//   } else if (e.type == DioExceptionType.connectionError) {
//     errorMessage = 'No internet connection';
//   } else if (e.type == DioExceptionType.receiveTimeout) {
//     errorMessage = 'Server response timeout';
//   }

//   return ServerException(message: errorMessage);
// }
//   String? _parseErrorResponse(dynamic responseData) {
//     if (responseData is Map<String, dynamic>) {
//       return responseData['detail'] ??
//           responseData['message'] ??
//           responseData['error']?.toString();
//     }
//     return responseData?.toString();
//   }

// }
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/utils/api_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DioClient {
  final Dio _dio;
  bool _isRefreshing = false;

  DioClient([Dio? dio]) : _dio = dio ?? Dio() {
    _setupDio();
  }

  void _setupDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // إضافة Logging Interceptor للطباعة
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
        logPrint: (object) => debugPrint(object.toString()),
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      debugPrint('Attached Token: $token');
    }
    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;
      try {
        final newToken = await _refreshToken();
        if (newToken != null) {
          error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
          final response = await _dio.fetch(error.requestOptions);
          handler.resolve(response);
          return;
        }
      } catch (e) {
        handler.reject(error);
      } finally {
        _isRefreshing = false;
      }
    }
    handler.next(error);
  }

  Future<String?> _refreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final refreshToken = prefs.getString('refresh_token');
      if (refreshToken == null) return null;

      final response = await Dio().post(
        '${ApiConfig.baseUrl}/accounts/token/refresh/',
        data: {'refresh': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access'];
        await prefs.setString('access_token', newAccessToken);
        debugPrint('Token Refreshed: $newAccessToken');
        return newAccessToken;
      }
    } catch (e) {
      debugPrint('Token Refresh Failed: $e');
      await _clearSession();
    }
    return null;
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }

  // Basic HTTP Methods
  Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
    try {
      return await _dio.get(path, queryParameters: queryParams);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(String path, dynamic data) async {
    try {
      return await _dio.post(path, data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> postWithToken(
    String path,
    dynamic data,
    Options options,
  ) async {
    try {
      return await _dio.post(path, data: data, options: options);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> postWithTokenn(String path, dynamic data) async {
    final token = await accessToken;
    if (token == null) {
      throw Exception('Token is missing');
    }
    return await _dio.post(
      path,
      data: data,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<String?> get refreshToken async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('refresh_token'); // أو أي مفتاح تخزين آخر تستخدمه
  }
  

  Future<String?> get accessToken async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token'); // أو أي مفتاح تخزين آخر تستخدمه
  }

  Future<Response> gett(
    String path, {
    Map<String, dynamic>? queryParams,
    required Options options,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParams,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> patch(String path, Options options) async {
    try {
      return await _dio.patch(path, options: options);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> put(String path, dynamic data, Options options) async {
    try {
      return await _dio.put(path, data: data, options: options);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> delete(String path, Options options) async {
    try {
      return await _dio.delete(path, options: options);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  ServerException _handleError(DioException e) {
    final response = e.response;
    String errorMessage = 'An unexpected error occurred';

    if (response != null) {
      errorMessage =
          _parseErrorResponse(response.data) ??
          'Server error: ${response.statusCode} - ${response.statusMessage}';

      // معالجة حالات خاصة
      if (response.statusCode == 413) {
        errorMessage = 'File size exceeds the allowed limit';
      } else if (response.statusCode == 415) {
        errorMessage = 'Unsupported media type';
      }
    } else if (e.type == DioExceptionType.connectionTimeout) {
      errorMessage =
          'Connection timeout. Please check your internet connection';
    } else if (e.type == DioExceptionType.connectionError) {
      errorMessage = 'No internet connection';
    } else if (e.type == DioExceptionType.receiveTimeout) {
      errorMessage = 'Server response timeout';
    }

    return ServerException(message: errorMessage);
  }

  String? _parseErrorResponse(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      return responseData['detail'] ??
          responseData['message'] ??
          responseData['error']?.toString();
    }
    return responseData?.toString();
  }
}
