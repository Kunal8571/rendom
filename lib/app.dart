import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rendom/features/chat/presentation/chat_tile.dart';
import 'features/auth/presentation/auth_screen.dart';
import 'features/chat/presentation/chat_tile.dart'; // ✅ Correct import
import 'data/repositories/auth_repository.dart';

// Define App Colors
class AppColors {
  static const primary = Color(0xFF3B82F6); // Blue tone
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: MaterialApp(
        title: 'Rendom',
        debugShowCheckedModeBanner: false,
        theme: ThemeData( // ✅ Fixed theme
          primarySwatch: Colors.blue,
          brightness: Brightness.light,
        ),
        home: Builder(
          builder: (context) {
            final authRepo = RepositoryProvider.of<AuthRepository>(context);
            return StreamBuilder(
              stream: authRepo.authStateChanges, // ✅ Use provided repo
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SplashScreen();
                }

                if (snapshot.hasData) {
                  return const ChatList();
                }

                return const AuthScreen();
              },
            );
          },
        ),
      ),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            // App logo with animation
            Hero(
              tag: 'app-logo',
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.chat_rounded,
                  size: 60,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Rendom',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Connect with the world',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const Spacer(),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
