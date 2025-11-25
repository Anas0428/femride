import 'package:femride/mobile/driver_bottom_bar_screens/screens/driver_profile_screen.dart';
import 'package:femride/mobile/driver_bottom_bar_screens/screens/vehicle_scree.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DriverBottomBarScreen extends StatefulWidget {
  const DriverBottomBarScreen({super.key});

  @override
  _DriverBottomBarScreenState createState() => _DriverBottomBarScreenState();
}

class _DriverBottomBarScreenState extends State<DriverBottomBarScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    VehicleScreen(uid: FirebaseAuth.instance.currentUser!.uid),
    DriverProfileScreen(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Driver Dashboard"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF7469B6),
              ),
              child: Text(
                'Driver Menu',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.directions_car),
              title: const Text('Vehicles'),
              onTap: () {
                onTabTapped(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                onTabTapped(1);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTabTapped,
        selectedItemColor: const Color(0xFF7469B6),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'Vehicles',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
