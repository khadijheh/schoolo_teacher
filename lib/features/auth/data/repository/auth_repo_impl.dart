import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/error/exception.dart';
import 'package:schoolo_teacher/core/error/failure.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_api_service.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/domain/repositories/auth_repo.dart';

import '../models/auth_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<Either<Failure, TokenModel>> login(LoginModel loginModel) async {
    try {
      final result = await remoteDataSource.login(loginModel);
      return result.fold((failure) => Left(failure), (tokenModel) async {
        try {
          await localDataSource.cacheToken(tokenModel);
          return Right(tokenModel);
        } catch (e) {
          return Left(CacheFailure('Failed to cache token'));
        }
      });
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, TokenModel>> getToken() async {
    try {
      final token = await localDataSource.getToken();
      return Right(token!);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> sendOtp(String phoneNumber) async {
    try {
      final result = await remoteDataSource.sendOtp(phoneNumber);

      return result.fold((failure) => Left(failure), (_) => const Right(null));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp(
    String phoneNumber,
    String otp,
    String purpose,
  ) async {
    try {
      debugPrint('Starting OTP verification for $phoneNumber with OTP: $otp');

      // 1. التحقق من صحة OTP قبل الإرسال
      final otpNumber = int.tryParse(otp);
      if (otpNumber == null) {
        debugPrint('Invalid OTP format: $otp');
        return Left(ServerFailure('OTP must be a valid number'));
      }

      // 2. استدعاء الـ remoteDataSource
      final result = await remoteDataSource.verifyOtp(
        phoneNumber,
        otpNumber.toString(),
        purpose,
      );

      return result.fold(
        (failure) {
          debugPrint('OTP verification failed with error: ${failure.message}');
          return Left(failure);
        },
        (response) {
          debugPrint('OTP successfully verified for $phoneNumber');
          return const Right(null);
        },
      );
    } on FormatException catch (e) {
      debugPrint('Format exception during OTP verification: $e');
      return Left(ServerFailure('Invalid OTP format'));
    } on DioException catch (e) {
      debugPrint('Network error during OTP verification: ${e.response?.data}');
      return Left(
        ServerFailure(e.response?.data?['message'] ?? 'Network error occurred'),
      );
    } catch (e, stackTrace) {
      debugPrint('Unexpected error: $e\nStack trace: $stackTrace');
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, TokenModel>> resetPassword(
    String phoneNumber,
    String newPassword,
    String confirmPassword,
  ) async {
    try {
      final response = await remoteDataSource.resetPassword(
        phoneNumber,
        newPassword,
        confirmPassword,
      );
      debugPrint('now the password reset 0000000000000000000000000000000000');
      return response.fold((failure) => Left(failure), (tokenModel) async {
        await localDataSource.cacheToken(tokenModel);
        debugPrint('0000000000000000000000000now the password reset ');

        return Right(tokenModel);
      });
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.response?.data?['detail'] ??
          e.message ??
          'Password reset failed';
      return Left(ServerFailure(errorMessage));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }@override
Future<Either<Failure, void>> logout( ) async {
  try {
    debugPrint('[AuthRepo] Starting logout process');
    
    // 1. محاولة تسجيل الخروج من الخادم
    try {
      await remoteDataSource.logout();
      debugPrint('[AuthRepo] Server logout successful');
    } catch (e) {
      debugPrint('[AuthRepo] Server logout failed: $e');
      // نستمر في عملية مسح البيانات المحلية حتى لو فشل الاتصال بالخادم
    }
    
    // 2. مسح البيانات المحلية في جميع الأحوال
    await localDataSource.clearAllData();
    debugPrint('[AuthRepo] Local data cleared successfully');
    
    return const Right(null);
  } catch (e) {
    debugPrint('[AuthRepo] Unexpected error during logout: $e');
    // في حالة أي خطأ غير متوقع، نمسح البيانات المحلية
    await localDataSource.clearAllData();
    return Left(ServerFailure('Unexpected error during logout: ${e.toString()}'));
  }
}}