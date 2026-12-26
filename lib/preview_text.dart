import 'package:flutter/material.dart';

class PreviewText extends StatelessWidget {
  final String value;
  final String placeholder;

  const PreviewText({super.key, required this.value, required this.placeholder});

  @override
  Widget build(BuildContext context) {
    return Text(
      value.isEmpty ? placeholder : value,
      style: const TextStyle(color: Colors.white, fontSize: 15),
    );
  }
}

