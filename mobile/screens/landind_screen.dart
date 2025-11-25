import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/mobile/complete_profile/driver_complete_profile.dart';
import 'package:femride/mobile/complete_profile/rider_complete_profile.dart';
import 'package:femride/mobile/driver_bottom_bar_screens/driver_bottom_screen.dart';
import 'package:femride/mobile/make_choice/make_choice_screen.dart';
import 'package:femride/mobile/screens/auth/sign_in.dart';
import 'package:femride/utils/styles.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class LandingScreen extends StatelessWidget {
  LandingScreen({super.key});
  Future<FirebaseApp> intialize = Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: intialize,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Text("${snapshot.error}"),
          );
        }
        if (snapshot.connectionState == ConnectionState.done) {
          return StreamBuilder(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (BuildContext context, AsyncSnapshot streamsnapshot) {
                if (streamsnapshot.hasError) {
                  return Scaffold(
                    body: Text("${streamsnapshot.error}"),
                  );
                }
                if (streamsnapshot.connectionState == ConnectionState.active) {
                  User? user = streamsnapshot.data;
                  if (user == null) {
                    return const LoginScreen();
                  } else {
                    // Fetch the user from both collections to check if they are a driver or user
                    return FutureBuilder<DocumentSnapshot>(
                      future: FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid) // Check in users collection
                          .get(),
                      builder: (context, userSnapshot) {
                        if (userSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        if (userSnapshot.hasError) {
                          return Scaffold(
                            body: Text("${userSnapshot.error}"),
                          );
                        }

                        if (userSnapshot.hasData &&
                            userSnapshot.data != null &&
                            userSnapshot.data!.exists) {
                          // If the document exists in the 'users' collection, check for missing data
                          var userData = userSnapshot.data!;
                          if (_isFieldMissing(userData, [
                            'image',
                            'first',
                            'last',
                            'dob',
                            'blocked',
                            'blockedMe'
                          ])) {
                            // Navigate to the RiderCompleteProfileScreen if any info is missing
                            return const RiderCompleteProfileScreen();
                          }
                          return const Text('User Profile Complete');
                        } else {
                          // If not found in the 'users' collection, check the 'drivers' collection
                          return FutureBuilder<DocumentSnapshot>(
                            future: FirebaseFirestore.instance
                                .collection('drivers')
                                .doc(user.uid) // Check in drivers collection
                                .get(),
                            builder: (context, driverSnapshot) {
                              if (driverSnapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }
                              if (driverSnapshot.hasError) {
                                return Scaffold(
                                  body: Text("${driverSnapshot.error}"),
                                );
                              }

                              if (driverSnapshot.hasData &&
                                  driverSnapshot.data != null &&
                                  driverSnapshot.data!.exists) {
                                // If the document exists in the 'drivers' collection, check for missing data
                                var driverData = driverSnapshot.data!;
                                if (_isFieldMissing(
                                  driverData,
                                  [
                                    'image',
                                    'first',
                                    'last',
                                    'dob',
                                    'location',
                                    'driverLicenseNumber',
                                    'licenseExpiryDate',
                                    'yearsOfExperience',
                                    'blocked',
                                    'blockedMe',
                                  ],
                                )) {
                                  // Navigate to the DriverCompleteProfileScreen if any info is missing
                                  return const DriverCompleteProfileScreen();
                                }
                                return const DriverBottomBarScreen();
                              } else {
                                // If user is neither in users nor drivers collection, show MakeChoiceScreen
                                return const MakeChoiceScreen();
                              }
                            },
                          );
                        }
                      },
                    );
                  }
                }

                return Scaffold(
                  body: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Checking Authentication....',
                          style: TextStyleBold.boldStyle(),
                        ),
                        const CircularProgressIndicator(),
                      ],
                    ),
                  ),
                );
              });
        }

        return Scaffold(
          body: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'INITIALIZATION...',
                  style: TextStyleBold.boldStyle(),
                ),
                const CircularProgressIndicator(),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper function to check if any required fields are missing or null
  bool _isFieldMissing(DocumentSnapshot snapshot, List<String> fields) {
    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    for (var field in fields) {
      // Check if field is missing or is null or empty
      if (!data.containsKey(field) ||
          data[field] == null ||
          data[field].toString().isEmpty) {
        return true;
      }
    }
    return false;
  }
}
