import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/mobile/make_choice/make_choice_screen.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as path;

import '../vehicles/screens/add_vehicle_screen.dart';

class AuthController extends GetxController {
  FirebaseAuth auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  Future<void> login({String? email, String? password}) async {
    isLoading(true);

    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      // Login successful, you can access userCredential.user for user information
      print('Login successful: ${userCredential.user?.uid}');
      isLoading(false);
      // Navigator.pushAndfemrideoveUntil((context), newRoute, (route) => false)
      Get.offAll(() =>  const AddVehicleScreen(), predicate: (route) => false);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        // Handle user-not-found error
        print('No user found for the provided email address.');

        Get.snackbar(
          'Error',
          'No user found for the provided email address.',
          backgroundColor: AppColors.whiteColor,
          colorText: AppColors.appThemeColor,
        );
        isLoading(false);

        // You may want to show a message to the user indicating that the email is not registered.
      } else if (e.code == 'wrong-password') {
        // Handle wrong-password error
        print('Wrong password provided for the user.');
        Get.snackbar(
          'Error',
          'Wrong password provided for the user.',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
        isLoading(false);

        // You may want to show a message to the user indicating that the password is incorrect.
      } else {
        Get.snackbar(
          'Error',
          'Please Check your network Connection and try later',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
        isLoading(false);

        // Handle other FirebaseAuthException errors
        print('Error during login: ${e.message}');
        // You may want to show a generic error message to the user.
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Unexpected error during login',
        backgroundColor: AppColors.appThemeColor,
        colorText: AppColors.whiteColor,
      );
      isLoading(false);

      // Handle other unexpected errors
      print('Unexpected error during login: $e');
      // You may want to show a generic error message to the user.
    }
  }

  void signUp(
      {String? email, String? password, required BuildContext context}) async {
    isLoading(true);

    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      // Signup successful
      print('Signup successful: ${userCredential.user?.uid}');
      isLoading(false);
      Get.offAll(() => const MakeChoiceScreen(), predicate: (route) => false);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        print('The email address is already in use by another account.');
        Get.snackbar(
          'Error',
          'The email address is already in use by another account.',
          backgroundColor: AppColors.whiteColor,
          colorText: AppColors.appThemeColor,
        );
      } else if (e.code == 'invalid-email') {
        print('The email address is not valid.');
        Get.snackbar(
          'Error',
          'The email address is not valid.',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
      } else if (e.code == 'operation-not-allowed') {
        print('Email/password accounts are not enabled.');
        Get.snackbar(
          'Error',
          'Email/password accounts are not enabled.',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
      } else if (e.code == 'weak-password') {
        print('The password is too weak.');
        Get.snackbar(
          'Error',
          'The password is too weak.',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
      } else {
        print('Error during signup: ${e.message}');
        Get.snackbar(
          'Error',
          'An unknown error occurred. Please try again.',
          backgroundColor: AppColors.appThemeColor,
          colorText: AppColors.whiteColor,
        );
      }
      isLoading(false);
    } catch (e) {
      print('Unexpected error during signup: $e');
      Get.snackbar(
        'Error',
        'Unexpected error during signup',
        backgroundColor: AppColors.appThemeColor,
        colorText: AppColors.whiteColor,
      );
      isLoading(false);
    }
  }

  void forgetPassword(String email) {
    auth.sendPasswordResetEmail(email: email).then((value) {
      Get.back();
      Get.snackbar('Email Sent', 'We have sent password reset email');
    }).catchError((e) {
      print("Error in sending password reset email is $e");
    });
  }

  var isProfileInformationLoading = false.obs;

  uploadProfileDataRider(
    String imageUrl,
    String firstName,
    String lastName,
    String dob,
    List blocked,
    List blockedMe,
  ) {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    // ignore: unused_local_variable
    List unreadMessages = [];

    FirebaseFirestore.instance.collection('users').doc(uid).set({
      'image': imageUrl,
      'first': firstName,
      'last': lastName,
      'dob': dob,
      // 'location': address,
      'rating': 0.0,
      'ratingCount': 0,
      'blocked_me': blockedMe,
      'blocked': blocked,
      // 'unreadMessages': unreadMessages,

      // 'gender': gender,
      // 'address': address,
      // 'addressLatLng':
      //     GeoPoint(addressLatLng.latitude, addressLatLng.longitude),
    }, SetOptions(merge: true)).then(
      (value) {
        isProfileInformationLoading(false);
        Get.offAll(() => const AddVehicleScreen());//bauqasim
        //Get.offAll(() => BottomPage());
      },
    );
  }

  Future<String> uploadImageToFirebaseStorage(File image) async {
    String imageUrl = '';
    String fileName = path.basename(image.path);

    var reference =
        FirebaseStorage.instance.ref().child('profileImages/$fileName');
    UploadTask uploadTask = reference.putFile(image);
    TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
    await taskSnapshot.ref.getDownloadURL().then((value) {
      imageUrl = value;
    }).catchError((e) {
      print("Error happen $e");
    });

    return imageUrl;
  }

  // Function to upload profile data with the image URL
  void uploadProfileDataDriver(
    String imageUrl,
    String firstName,
    String lastName,
    String dob,
    String address,
    String driverLicenseNumber,
    String licenseExpiryDate,
    int yearsOfExperience,
    List<String> blocked,
    List<String> blockedMe,
  ) {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance.collection('drivers').doc(uid).set({
      'image': imageUrl,
      'first': firstName,
      'last': lastName,
      'dob': dob,
      'location': address,
      'driverLicenseNumber': driverLicenseNumber,
      'licenseExpiryDate': licenseExpiryDate,
      'yearsOfExperience': yearsOfExperience,
      'blocked': blocked,
      'blockedMe': blockedMe,
      'rating': 0.0,
      'ratingCount': 0,
    }, SetOptions(merge: true)).then((value) {
      isProfileInformationLoading(
          false); // Set loading state to false after upload
      //Get.offAll(() => BottomPage()); // Navigate to the BottomPage bauqasim
      Get.offAll(() => const AddVehicleScreen());
    });
  }
}
