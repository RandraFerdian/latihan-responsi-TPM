import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../theme/app_theme.dart';
import '../theme/font.dart';
import 'widgets/custom_textfield.dart';
import 'widgets/custom_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _fullNameController =
      TextEditingController(); // Untuk pelengkap visual UI
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthController _authController = AuthController();

  void _register() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username dan Password tidak boleh kosong!'),
        ),
      );
      return;
    }

    bool success = await _authController.register(username, password);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registrasi Berhasil! Silakan Login.')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Text('Create Account', style: AppFont.h1),
                  const SizedBox(height: 8),
                  const SizedBox(height: 36),

                  // Input Full Name
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Full Name', style: AppFont.h3),
                  ),
                  const SizedBox(height: 8),
                  CustomTextField(
                    controller: _fullNameController,
                    hintText: 'John Doe',
                    icon: Icons.person_outline_rounded,
                  ),
                  const SizedBox(height: 20),

                  // Input Username
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Username', style: AppFont.h3),
                  ),
                  const SizedBox(height: 8),
                  CustomTextField(
                    controller: _usernameController,
                    hintText: 'johndoe123',
                    icon: Icons.alternate_email_rounded,
                  ),
                  const SizedBox(height: 20),

                  // Input Password
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Password', style: AppFont.h3),
                  ),
                  const SizedBox(height: 8),
                  CustomTextField(
                    controller: _passwordController,
                    hintText: '••••••••',
                    icon: Icons.lock_open_rounded,
                    isPassword: true,
                  ),
                  const SizedBox(height: 32),

                  // Button Action
                  CustomButton(text: 'Register', onPressed: _register),
                  const SizedBox(height: 28),

                  // Footer Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: AppFont.body.copyWith(fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text(
                          'Log in',
                          style: AppFont.body.copyWith(
                            color: AppColors.primaryBlack,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
