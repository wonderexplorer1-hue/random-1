import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/features/auth/ui/screens/login_screen.dart';
import '../features/profile/ui/screen/profile_screen.dart';
import 'package:josuesos/features/auth/ui/screens/skill_picker_screen.dart';
import 'routes_name.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesName.profileScreen,
    routes: [
      GoRoute(
        path: RoutesName.login,
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute( path: RoutesName.profileScreen,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],

    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(child: Text('Page not found')),
      );
    },

  );
}
