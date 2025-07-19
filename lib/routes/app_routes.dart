import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/features/auth/ui/screens/login_screen.dart';
import 'package:josuesos/features/auth/ui/screens/skill_picker_screen.dart';
import 'routes_name.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesName.login,
    routes: [
      GoRoute(
        path: RoutesName.login,
        builder: (context, state) => LoginScreen(),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(child: Text('Page not found')),
      );
    },
  );
}
