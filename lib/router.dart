import 'package:flutter/material.dart';
import 'features/auth/presentation/auth_screen.dart';
import 'features/chat/presentation/chat_tile.dart';
import 'features/chat/presentation/chat_screen.dart';
import 'features/calls/presentation/call_screen.dart';
import 'features/stories/presentation/stories_screen.dart';
import 'features/profile/presentation/profile_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const AuthScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => const ChatListScreen());
      case '/chat':
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(
            chatId: args['chatId'],
            recipient: args['recipient'],
          ),
        );
      case '/calls':
        return MaterialPageRoute(builder: (_) => const CallScreen());
      case '/stories':
        return MaterialPageRoute(builder: (_) => const StoriesScreen());
      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  static void navigateTo(BuildContext context, String routeName,
      {Map<String, dynamic>? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  static void navigateReplacement(BuildContext context, String routeName,
      {Map<String, dynamic>? arguments}) {
    Navigator.pushReplacementNamed(context, routeName, arguments: arguments);
  }

  static void navigateAndRemoveUntil(BuildContext context, String routeName,
      {Map<String, dynamic>? arguments}) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  static void pop(BuildContext context) {
    Navigator.pop(context);
  }

  static Future<dynamic> showDialog({
    required BuildContext context,
    required Widget dialog,
    bool barrierDismissible = true,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) => dialog,
    );
  }
}