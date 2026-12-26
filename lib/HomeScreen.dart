import 'package:contact/app_colors.dart';

import 'package:contact/data_of_user.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'card info.dart';

class Homescreen extends StatefulWidget {
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List Contacts = [];

  void addContact() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return data_of_user(contacts: Contacts);
      },
    );
    setState(() {});
  }

  void deleteContact(int index) {
    setState(() {
      Contacts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 5,
        title: Image.asset("assets/images/Group 33638.png", width: 150),
        backgroundColor: app_Colors.darkblueColor,
      ),
      backgroundColor: app_Colors.darkblueColor,
      body: Contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animations/Empty.json',
              width: 250,
              height: 250,
            ),
            Text(
              "There is No Contacts Added Here",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: app_Colors.goldColor,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 150),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: 290,
        ),
        itemCount: Contacts.length,
        itemBuilder: (context, index) {
          return cardinfo(
            contact: Contacts[index],
            onDelete: () => deleteContact(index),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          if (Contacts.isNotEmpty) ...[
            FloatingActionButton(
              heroTag: 'deleteLast',
              onPressed: () => deleteContact(Contacts.length - 1),
              backgroundColor: const Color(0xffF93E3E),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            const SizedBox(height: 10),
          ],
          FloatingActionButton(
            heroTag: 'add',
            onPressed: addContact,
            backgroundColor: app_Colors.goldColor,
            child: const Icon(Icons.add, color: Colors.black),
          ),
        ],
      ),
    );
  }
}