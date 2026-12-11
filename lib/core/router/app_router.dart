import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nod/features/auth/presentation/auth_controller.dart';
import 'package:nod/features/auth/presentation/home_screen.dart';
import 'package:nod/features/auth/presentation/login_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ValueNotifier<int>(0);
  ref.onDispose(refreshNotifier.dispose);

  ref.listen(authControllerProvider, (_, _) {
    refreshNotifier.value++;
  });

  final router = GoRouter(
    initialLocation: "/",
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;

      if (authState.isLoading) return null;

      final isLoggedIn = authState.value != null;
      final isAuthRoute = location == "/login";

      if (!isLoggedIn) {
        return location == "/login" ? null : "/login";
      }

      if (isAuthRoute) {
        return "/";
      }

      return null;
    },
    routes: [
      GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),
      GoRoute(path: "/", builder: (context, state) => const HomeScreen()),
    ],
  );

  return router;
});
