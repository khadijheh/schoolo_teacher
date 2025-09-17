import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TokenStorage {
  static const _tokenKey = 'auth_token';

  Future<void> saveToken(TokenModel token) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_tokenKey, json.encode(token.toJson()));
  }

  Future<TokenModel?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_tokenKey);
    if (jsonString == null) return null;
    try {
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      return TokenModel.fromJson(jsonMap);
    } catch (_) {
      return null;
    }
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}