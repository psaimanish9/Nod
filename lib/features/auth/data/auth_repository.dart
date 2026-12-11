import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nod/core/network/dio_provider.dart';
import 'package:nod/features/auth/data/models/user_model.dart';

class AuthRepository {
  final Dio _dio;
  AuthRepository(this._dio);

  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      "/auth/login",
      data: {'username': username, 'password': password, 'expireInMins': 30},
    );
    return UserModel.fromJson(response.data);
  }

  Future<UserModel> getMe() async {
    final response = await _dio.get("/auth/me");
    return UserModel.fromJson(response.data);
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(dioProvider));
});
