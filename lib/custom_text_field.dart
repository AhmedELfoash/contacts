import 'package:flutter/material.dart';
import 'package:contact/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType type;
  final VoidCallback onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.type,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.white),
    );

    return TextField(
      controller: controller,
      keyboardType: type,
      onChanged: (value) => onChanged(),
      style: const TextStyle(color: Colors.white),
      cursorColor: Colors.white,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: app_Colors.darkblueColor,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}

