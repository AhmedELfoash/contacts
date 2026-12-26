import 'dart:io';
import 'package:flutter/material.dart';
import 'package:contact/app_colors.dart';

class cardinfo extends StatelessWidget {
  final Map<String, dynamic> contact;
  final VoidCallback onDelete;

  const cardinfo({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final File? image = contact['image'] as File?;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: app_Colors.goldColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                image == null
                    ? const ColoredBox(
                  color: Color(0xff29384D),
                  child: Icon(Icons.person, size: 70, color: Colors.white),
                )
                    : Image.file(image, fit: BoxFit.cover),
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 8,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: app_Colors.goldColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        contact['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: app_Colors.darkblueColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                infoRow(Icons.email, contact['email']),
                const SizedBox(height: 6),
                infoRow(Icons.phone_in_talk, contact['phone']),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, size: 16),
                  label: const Text('Delete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffF93E3E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: app_Colors.darkblueColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: app_Colors.darkblueColor, fontSize: 11),
          ),
        ),
      ],
    );
  }
}