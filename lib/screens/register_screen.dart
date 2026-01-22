import 'package:flutter/material.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_dialogs.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final mobileNumber = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  bool isStrongPassword(String value) {
    final hasUppercase = value.contains(RegExp(r'[A-Z]'));
    final hasLowercase = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    final hasSpecial =
        value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    return value.length >= 8 &&
        hasUppercase &&
        hasLowercase &&
        hasDigit &&
        hasSpecial;
  }

  void register() {
    if (firstName.text.isEmpty ||
        lastName.text.isEmpty ||
        mobileNumber.text.isEmpty ||
        username.text.isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty) {
      showErrorDialog(
        context,
        'All fields are required to continue.',
      );
      return;
    }

    if (!isStrongPassword(password.text)) {
      showErrorDialog(
        context,
        'Password should be 8 characters, a mixture of letters and numbers consisting of at least one special character with uppercase and lowercase letters.',
      );
      return;
    }

    if (mobileNumber.text.length != 11 ||
        !RegExp(r'^[0-9]+$').hasMatch(mobileNumber.text)) {
      showErrorDialog(
        context,
        'The mobile number must be 11 digits.',
      );
      return;
    }

    if (password.text != confirmPassword.text) {
      showErrorDialog(
        context,
        'Passwords do not match.',
      );
      return;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 70),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/nu_logo.png',
                  height: 80,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'NATIONAL UNIVERSITY\nCOLLEGE OF COMPUTING AND\nINFORMATION TECHNOLOGY',
                    style: const TextStyle(
                      fontSize: 22,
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
            const Text(
              'Register Here',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            CustomTextFormField(
              controller: firstName,
              hintText: 'First Name',
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              controller: lastName,
              hintText: 'Last Name',
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              controller: mobileNumber,
              hintText: 'Mobile Number',
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              controller: username,
              hintText: 'Username',
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              controller: password,
              hintText: 'Password',
              isPassword: true,
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Please confirm your password below:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 8),
            CustomTextFormField(
              controller: confirmPassword,
              hintText: 'Confirm Password',
              isPassword: true,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Register',
              onPressed: register,
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Back to Login',
                style: TextStyle(color: Color(0xFFD4AF37)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
