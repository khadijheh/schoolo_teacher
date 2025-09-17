import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheTokenData({
    required String accessToken,
    required String refreshToken,
    required int userId,
    required String phoneNumber,
    required String userRole,
  });
  // Token Management
  Future<void> cacheToken(TokenModel token);
  Future<TokenModel?> getToken();
  Future<void> clearToken();
  Future<void> cacheAccessToken(String accessToken);
  Future<String?> getRefreshToken();
  // Teacher Profile Management
  Future<void> cacheTeacherProfile(TeacherModel teacher);
  Future<TeacherModel?> getTeacherProfile();
  Future<void> clearTeacherProfile();
  Future<bool> hasValidToken();
  // Combined Operations
  Future<void> clearAllCache();
  Future<void> clearAllData();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});
  @override
  Future<bool> hasValidToken() async {
    try {
      final token = await getToken();
      return token != null && token.access.isNotEmpty;
    } catch (e) {
      debugPrint('[LocalDS] Error checking token validity: $e');
      return false;
    }
  }

  @override
  Future<void> cacheTokenData({
    required String accessToken,
    required String refreshToken,
    required int userId,
    required String phoneNumber,
    required String userRole,
  }) async {
    try {
      debugPrint('[LocalDS] Caching token data for user: $phoneNumber');

      await Future.wait([
        sharedPreferences.setString('access_token', accessToken),
        sharedPreferences.setString('refresh_token', refreshToken),
        sharedPreferences.setInt('user_id', userId),
        sharedPreferences.setString('phone_number', phoneNumber),
        sharedPreferences.setString('user_role', userRole),
      ]);

      debugPrint('[LocalDS] Token data cached successfully');
    } catch (e) {
      debugPrint('[LocalDS] Error caching token data: $e');
      await clearToken();
      throw CacheException(message: 'Failed to cache token data');
    }
  }

  // =============== Token Management ===============
  @override
  Future<void> cacheAccessToken(String accessToken) async {
    try {
      debugPrint('[LocalDataSource] Caching access token only');
      await sharedPreferences.setString('access_token', accessToken);
    } catch (e) {
      debugPrint('[LocalDataSource] Error caching access token: $e');
      throw CacheException(
        message: 'Failed to cache access token: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> cacheToken(TokenModel token) async {
    try {
      if (token.access.isEmpty || token.refresh.isEmpty) {
        throw CacheException(message: 'Invalid token data');
      }

      debugPrint('[LocalDataSource] Caching token data');
      await Future.wait([
        sharedPreferences.setString('access_token', token.access),
        sharedPreferences.setString('refresh_token', token.refresh),
        sharedPreferences.setInt('user_id', token.userId),
        if (token.phoneNumber.isNotEmpty)
          sharedPreferences.setString('phone_number', token.phoneNumber),
        if (token.userRole.isNotEmpty)
          sharedPreferences.setString('user_role', token.userRole),
      ]);
    } catch (e) {
      debugPrint('[LocalDataSource] Error caching token: $e');
      await clearToken(); // تنظيف أي بيانات جزئية
      throw CacheException(message: 'Failed to cache token: ${e.toString()}');
    }
  }

  @override
  Future<TokenModel?> getToken() async {
    try {
      debugPrint('[LocalDataSource] Retrieving token data');
      final access = sharedPreferences.getString('access_token');
      final refresh = sharedPreferences.getString('refresh_token');

      if (access == null || refresh == null) {
        debugPrint('[LocalDataSource] Token not found in cache');
        return null;
      }

    final userId = sharedPreferences.getInt('user_id');
    if (userId == null || userId == 0) { // التحقق من صحة userId
      debugPrint('[LocalDataSource] Invalid user ID: $userId');
      return null;
    }
      return TokenModel(
        sharedPreferences.getString('phone_number') ?? "",
        sharedPreferences.getString('user_role') ?? "",
        access: access,
        refresh: refresh,
        userId: userId,
      );
    } catch (e) {
      debugPrint('[LocalDataSource] Error getting token: $e');
      await clearToken(); // تنظيف التوكن غير الصالح
      throw CacheException(message: 'Failed to get token: ${e.toString()}');
    }
  }

  @override
  Future<void> clearToken() async {
    try {
      debugPrint('[LocalDataSource] Clearing token data');
      await sharedPreferences.remove('access_token');
      await sharedPreferences.remove('refresh_token');
      await sharedPreferences.remove('user_id');
      await sharedPreferences.remove('phone_number');
      await sharedPreferences.remove('user_role');
    } catch (e) {
      debugPrint('[LocalDataSource] Error clearing token: $e');
      throw CacheException(message: 'Failed to clear token: ${e.toString()}');
    }
  }

  // في ملف auth_local_datasource.dart
  @override
  Future<String?> getRefreshToken() async {
    try {
      debugPrint('[LocalDataSource] Retrieving refresh token');
      return sharedPreferences.getString('refresh_token');
    } catch (e) {
      debugPrint('[LocalDataSource] Error getting refresh token: $e');
      throw CacheException(
        message: 'Failed to get refresh token: ${e.toString()}',
      );
    }
  }

  // =============== Teacher Profile Management ===============
  @override
  Future<void> cacheTeacherProfile(TeacherModel? teacher) async {
    if (teacher == null) {
      debugPrint('Attempted to cache null teacher profile');
      return;
    }

    try {
      final teacherJson = teacher.toJson();
      if (teacherJson.isEmpty) {
        throw CacheException(message: 'Empty teacher data');
      }

      // تحقق من أن الحقول الأساسية موجودة
      if (teacherJson['phone_number'] == null ||
          teacherJson['first_name'] == null) {
        throw CacheException(message: 'Incomplete teacher data');
      }

      await sharedPreferences.setString(
        'teacher_profile',
        jsonEncode(teacherJson),
      );
    } catch (e) {
      debugPrint('Error caching teacher: $e');
      throw CacheException(
        message: 'Failed to cache teacher profile: ${e.toString()}',
      );
    }
  }

  @override
  Future<TeacherModel?> getTeacherProfile() async {
    try {
      debugPrint('[LocalDataSource] Retrieving teacher profile');
      final teacherString = sharedPreferences.getString('teacher_profile');

      if (teacherString == null || teacherString.isEmpty) {
        debugPrint('[LocalDataSource] No teacher profile found');
        return null;
      }

      final decoded = jsonDecode(teacherString);
      if (decoded is! Map<String, dynamic>) {
        await clearTeacherProfile();
        throw CacheException(message: 'Invalid teacher profile format');
      }

      // تحقق من أن الحقول الأساسية موجودة
      if (decoded['phone_number'] == null || decoded['first_name'] == null) {
        debugPrint('[LocalDataSource] Incomplete teacher profile data');
        return null;
      }

      return TeacherModel.fromJson(decoded);
    } catch (e) {
      debugPrint('[LocalDataSource] Error getting teacher profile: $e');
      await clearTeacherProfile();
      throw CacheException(
        message: 'Failed to get teacher profile: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> clearTeacherProfile() async {
    try {
      debugPrint('[LocalDataSource] Clearing teacher profile');
      await sharedPreferences.remove('teacher_profile');
    } catch (e) {
      debugPrint('[LocalDataSource] Error clearing teacher profile: $e');
      throw CacheException(
        message: 'Failed to clear teacher profile: ${e.toString()}',
      );
    }
  }

  // =============== Combined Operations ===============
  @override
  Future<void> clearAllCache() async {
    try {
      debugPrint('[LocalDataSource] Clearing all cached data');
      await clearToken();
      await clearTeacherProfile();
    } catch (e) {
      debugPrint('[LocalDataSource] Error clearing all cache: $e');
      throw CacheException(
        message: 'Failed to clear all cache: ${e.toString()}',
      );
    }
  }

@override
Future<void> clearAllData() async {
  try {
    debugPrint('[LocalDataSource] Clearing all user data');
    await Future.wait([
      clearToken(),
      clearTeacherProfile(),
      // مسح أي بيانات أخرى مخزنة بشكل صحيح
      sharedPreferences.remove('user_id'),
      sharedPreferences.remove('phone_number'),
      sharedPreferences.remove('user_role'),
    ]);
    debugPrint('[LocalDataSource] All user data cleared successfully');
  } catch (e) {
    debugPrint('[LocalDataSource] Error clearing all data: $e');
    throw CacheException(
      message: 'Failed to clear all data: ${e.toString()}',
    );
  }
}
}
