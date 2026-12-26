import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:contact/app_colors.dart';
import 'package:contact/custom_text_field.dart';
import 'package:contact/preview_text.dart';

class data_of_user extends StatefulWidget {

  final List contacts;

  data_of_user({required this.contacts});

  @override
  State<data_of_user> createState() => _data_of_userState();
}

class _data_of_userState extends State<data_of_user> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  final ImagePicker picker = ImagePicker();
  File? selectedImage;

  void pickImage() async {
    var image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void addUser() {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        phoneController.text.isNotEmpty) {
      widget.contacts.add({
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'image': selectedImage,
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: app_Colors.darkblueColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        // يرفع المحتوى فوق الكيبورد
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Column(
                  children: [
                    selectedImage == null
                        ? const Icon(Icons.image, size: 90, color: Colors.white)
                        : ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.file(
                        selectedImage!,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton(
                      onPressed: pickImage,
                      icon: const Icon(Icons.add_a_photo, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PreviewText(value: nameController.text, placeholder: 'User Name'),
                      const Divider(color: Colors.white),
                      PreviewText(value: emailController.text, placeholder: 'example@email.com'),
                      const Divider(color: Colors.white),
                      PreviewText(value: phoneController.text, placeholder: '+20000000000'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            CustomTextField(
              controller: nameController,
              hint: 'Enter User Name',
              type: TextInputType.name,
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: emailController,
              hint: 'Enter User Email',
              type: TextInputType.emailAddress,
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: phoneController,
              hint: 'Enter User Phone',
              type: TextInputType.phone,
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: addUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: app_Colors.goldColor,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Enter User', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}