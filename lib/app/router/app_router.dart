import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nod/features/auth/presentation/screens/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: "/splash",
  routes: [
    // AUTHENTICATION
    GoRoute(
      path: "/splash",
      name: "splash",
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: "/login",
      name: "login",
      builder: (context, state) => Scaffold(),
    ),

    // AUTHENTICATED
    GoRoute(path: "/", name: "home", builder: (context, state) => Scaffold()),
    GoRoute(
      path: "/feed",
      name: "feed",
      builder: (context, state) => Scaffold(),
    ),
  ],

  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text("Page not found ${state.uri}"))),
);
