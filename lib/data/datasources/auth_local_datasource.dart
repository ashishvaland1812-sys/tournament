import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getStoredUser();
  Future<void> clearUser();
  Future<bool> hasToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  const AuthLocalDataSourceImpl({required this.secureStorage});

  static const _userKey = 'stored_user';

  @override
  Future<void> saveUser(UserModel user) async {
    await secureStorage.write(
      key: _userKey,
      value: jsonEncode(user.toJson()),
    );
    await secureStorage.write(
      key: AppConstants.tokenKey,
      value: user.accessToken,
    );
  }

  @override
  Future<UserModel?> getStoredUser() async {
    final userJson = await secureStorage.read(key: _userKey);
    if (userJson == null) return null;
    return UserModel.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
  }

  @override
  Future<void> clearUser() async {
    await secureStorage.delete(key: _userKey);
    await secureStorage.delete(key: AppConstants.tokenKey);
  }

  @override
  Future<bool> hasToken() async {
    final token = await secureStorage.read(key: AppConstants.tokenKey);
    return token != null && token.isNotEmpty;
  }
}
