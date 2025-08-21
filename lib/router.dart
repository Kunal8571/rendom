import 'package:flutter/material.dart';

// Screens
import 'features/auth/presentation/auth_screen.dart';
import 'features/chat/presentation/chat_screen.dart';
import 'features/calls/presentation/call_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/stories/presentation/stories_screen.dart';

class AppRoutes {
  static const auth = '/auth';
  static const chat = '/chat';
  static const calls = '/calls';
  static const profile = '/profile';
  static const stories = '/stories';
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.auth:
        return _fade(const AuthScreen());
      case AppRoutes.chat:
        return _slide(const ChatScreen());
      case AppRoutes.calls:
        return _slide(const CallScreen());
      case AppRoutes.profile:
        return _slide(const ProfileScreen());
      case AppRoutes.stories:
        return _slide(const StoriesScreen());
      default:
        return _fade(const AuthScreen());
    }
  }

  static PageRouteBuilder _fade(Widget child) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => child,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 250),
    );
  }

  static PageRouteBuilder _slide(Widget child) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => child,
      transitionsBuilder: (_, animation, __, child) {
        final offsetAnim =
            Tween<Offset>(begin: const Offset(0.04, 0), end: Offset.zero)
                .animate(animation);
        return SlideTransition(position: offsetAnim, child: child);
      },
      transitionDuration: const Duration(milliseconds: 260),
    );
  }
}
