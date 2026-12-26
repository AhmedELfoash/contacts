import 'package:flutter/material.dart';
import 'package:contact/app_colors.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: app_Colors.darkblueColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: app_Colors.darkblueColor, fontSize: 11),
          ),
        ),
      ],
    );
  }
}
