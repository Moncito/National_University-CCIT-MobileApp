import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_dialogs.dart';
import '../main.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {
    if (usernameController.text.isEmpty || passwordController.text.length < 6) {
      showErrorDialog(context, 'Please enter a valid username and password.');
      return;
    }

    context.read<UserProvider>().setUsername(usernameController.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/nu_logo.png',
                height: 100,
                width: 60,
              ),
              const SizedBox(width: 50),
              Expanded(
                child: Text(
                  'NATIONAL UNIVERSITY\nCOLLEGE OF COMPUTING AND\nINFORMATION TECHNOLOGY',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A1E5E),
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
            const SizedBox(height: 32),
            CustomTextFormField(
              controller: usernameController,
              hintText: 'Username',
            ),
            const SizedBox(height: 16),
            CustomTextFormField(
              controller: passwordController,
              hintText: 'Password',
              isPassword: true,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Login',
              onPressed: login,
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                );
              },
              child: const Text(
                'Create an Account',
                style: TextStyle(color: Color(0xFFD4AF37)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
