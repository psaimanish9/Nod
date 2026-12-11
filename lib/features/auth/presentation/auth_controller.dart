import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nod/core/storage/prefs_storage.dart';
import 'package:nod/core/storage/secure_storage.dart';
import 'package:nod/features/auth/data/auth_repository.dart';
import 'package:nod/features/auth/data/models/user_model.dart';

class AuthController extends AsyncNotifier<UserModel?> {
  @override
  FutureOr<UserModel?> build() async {
    final token = await ref.read(secureStorageProvider).getAcessToken();
    if (token == null || token.isEmpty) return null;

    try {
      return await ref.read(authRepositoryProvider).getMe();
    } catch (_) {
      await ref.read(secureStorageProvider).clearTokens();
      return null;
    }
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final user = await ref
          .read(authRepositoryProvider)
          .login(username: username, password: password);

      if (user.accessToken != null && user.refreshToken != null) {
        await ref
            .read(secureStorageProvider)
            .saveTokens(
              access_token: user.accessToken!,
              refresh_token: user.refreshToken!,
            );
      }

      await ref.read(prefsStorageProvider).saveLastLoggedUsername(username);

      return user;
    });
  }

  Future<void> logout() async {
    await ref.read(secureStorageProvider).clearTokens();
    state = const AsyncData(null);
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, UserModel?>(AuthController.new);
