import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/features/ai_mentor/ui/screen/ai_mentor_screen.dart';
import 'package:josuesos/features/auth/ui/screens/login_screen.dart';
import 'package:josuesos/features/chat/ui/screen/chat_screen.dart';
import 'package:josuesos/features/home/ui/screens/task/task_screen.dart';
import 'package:josuesos/features/home/ui/screens/task_history/task_history_screen.dart';
import '../features/parent/ui/parent_screen.dart';
import '../features/pick_skill/ui/pick_skill.dart';
import '../features/pick_skill/ui/selected_skill.dart';
import '../features/profile/ui/screen/profile_screen.dart';
import 'package:josuesos/features/auth/ui/screens/skill_picker_screen.dart';
import '../features/review/ui/screen/review_screen.dart';
import '../features/settings/ui/screen/settings_screen.dart';
import 'routes_name.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesName.selectedSkill,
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
      GoRoute( path: RoutesName.reviewScreen,
        builder: (context, state) => const ReviewScreen(),
      ),
      GoRoute( path: RoutesName.chatScreen,
        builder: (context, state) => const ChatScreen(),
      ),
      GoRoute( path: RoutesName.settingsScreen,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute( path: RoutesName.aiMentorScreen,
        builder: (context, state) => const AiMentorScreen(),
      ),
      GoRoute( path: RoutesName.parentScreen,
        builder: (context, state) =>  ParentScreen(),
      ),
      GoRoute( path: RoutesName.pickSkill,
        builder: (context, state) =>  PickSkill(),
      ),
      GoRoute( path: RoutesName.selectedSkill,
        builder: (context, state) =>  SelectedSkill(),
      ),
    ],

    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(child: Text('Page not found')),
      );
    },

  );
}
