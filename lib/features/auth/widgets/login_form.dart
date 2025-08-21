import 'package:flutter/material.dart';
import '../../../core/utils/validators.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_input.dart';

class LoginForm extends StatefulWidget {
  final void Function({required String email}) onSuccess;
  const LoginForm({super.key, required this.onSuccess});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _key = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_key.currentState!.validate()) return;
    setState(() => _loading = true);

    // 🔜 Backend will go here. For now, simulate success.
    await Future.delayed(const Duration(milliseconds: 500));
    widget.onSuccess(email: _email.text.trim());

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppInput(
            controller: _email,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: Validators.email,
            prefix: const Icon(Icons.email_outlined),
          ),
          const SizedBox(height: 12),
          AppInput(
            controller: _password,
            label: 'Password',
            obscure: true,
            validator: Validators.password,
            prefix: const Icon(Icons.lock_outline),
          ),
          const SizedBox(height: 18),
          AppButton(
            label: 'Continue',
            icon: Icons.login,
            loading: _loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
