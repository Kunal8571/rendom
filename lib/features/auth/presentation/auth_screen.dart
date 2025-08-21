import 'package:flutter/material.dart';
import '../../../widgets/app_button.dart';
import '../widgets/login_form.dart';
import '../../../router.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  void _goChat(BuildContext context, {required String email}) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.chat, arguments: {
      'me': email,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rendom — Sign in')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 6),
                    const Text('Welcome back 👋',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 16),
                    LoginForm(onSuccess: ({required String email}) {
                      _goChat(context, email: email);
                    }),
                    const SizedBox(height: 14),
                    const Divider(height: 32),
                    AppButton(
                      label: 'Continue as guest',
                      icon: Icons.bolt_outlined,
                      onPressed: () => _goChat(context, email: 'guest@rendom.app'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
