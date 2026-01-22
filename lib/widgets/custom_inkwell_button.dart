import 'package:flutter/material.dart';

class CustomInkWellButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CustomInkWellButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(text, style: const TextStyle(color: Colors.blue)),
    );
  }
}
