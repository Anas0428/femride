import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/mobile/complete_profile/driver_complete_profile.dart';
import 'package:femride/mobile/complete_profile/rider_complete_profile.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MakeChoiceScreen extends StatefulWidget {
  const MakeChoiceScreen({super.key});

  @override
  State<MakeChoiceScreen> createState() => _MakeChoiceScreenState();
}

class _MakeChoiceScreenState extends State<MakeChoiceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    decoration: const BoxDecoration(
                      color: AppColors.appThemeColor,
                    ),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: Get.height * 0.08,
                            ),
                            textWidget(
                              text: ' FEMRIDER',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                'assets/c_images/rider.png',
                                height: Get.height * 0.2,
                                // width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                        // const SizedBox(
                        //   height: 50,
                        // ),
                        Expanded(
                          child: Column(
                            children: [
                              SizedBox(
                                height: Get.height * 0.08,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  "Safe rides, strong connections. FEMRIDER, your journey awaits—tap below to get started.",
                                  style: TextStyle(
                                    color: AppColors.whiteColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('users')
                                      .doc(FirebaseAuth
                                          .instance.currentUser!.uid)
                                      .set({
                                    'rider': true,
                                    'driver': false,
                                  }, SetOptions(merge: true));
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RiderCompleteProfileScreen(),
                                    ),
                                  );
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 30,
                                    vertical: 7,
                                  ),
                                  child: Text(
                                    "Find Captain",
                                    style: TextStyle(
                                      color: AppColors.appThemeColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    decoration: BoxDecoration(
                      color: AppColors.appThemeColor.withOpacity(0.6),
                    ),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: Get.height * 0.08,
                            ),
                            textWidget(
                              text: 'CAPTAIN',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Image.asset(
                              'assets/c_images/driver.png',
                              height: Get.height * 0.2,
                              // width: 100,
                              fit: BoxFit.cover,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 50,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                child: Text(
                                  "Please hit the button below if you're a FEMRIDER Captain to log in and start accepting rides or manage your current trips. ",
                                  style: TextStyle(
                                    color: AppColors.whiteColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('drivers')
                                      .doc(FirebaseAuth
                                          .instance.currentUser!.uid)
                                      .set({
                                    'driver': true,
                                    'rider': false,
                                  }, SetOptions(merge: true));
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const DriverCompleteProfileScreen(),
                                    ),
                                  );
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: Text(
                                    "Find Riders",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.appThemeColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                'assets/c_images/logo.png',
                fit: BoxFit.cover,
              ),
            )
          ],
        ),
      ),
    );
  }
}
