import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/features/auth/ui/screens/login_screen.dart';
import 'package:josuesos/features/home/ui/screens/task/task_screen.dart';
import 'package:josuesos/features/home/ui/screens/task_history/task_history_screen.dart';
import '../features/profile/ui/screen/profile_screen.dart';
import 'package:josuesos/features/auth/ui/screens/skill_picker_screen.dart';
import 'routes_name.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesName.homeTask,
    routes: [
      GoRoute(
        path: RoutesName.login,
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: RoutesName.homeTask,
        builder: (context, state) => TaskScreen(),
      ),
      GoRoute(
        path: RoutesName.homeTaskHistory,
        builder: (context, state) => TaskHistoryScreen(),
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
