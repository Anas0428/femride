import 'package:femride/mobile/controller/RiderScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DriverProfileScreen extends StatelessWidget {
  final FirebaseAuth _auth = FirebaseAuth.instance;

   DriverProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = _auth.currentUser;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF7469B6),
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Name: ${user?.displayName ?? "Unknown"}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Email: ${user?.email ?? "Unknown"}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                await _auth.signOut();
                Get.offAllNamed('/login');
              },
              child: const Text("Logout"),
            ),
             ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RiderScreen()),
            );
          },
          child: const Text('Start rides'),
        ),

          ],
        ),
      ),
    );
  }
}
