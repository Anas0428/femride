import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/mobile/driver_bottom_bar_screens/driver_bottom_screen.dart';
import 'package:femride/mobile/vehicles/model/vehicle_model.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class VehicleController extends GetxController {
  var isLoading = false.obs;

  Future<String> uploadImage(File image) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('vehicle_images/${DateTime.now().toIso8601String()}');
      await ref.putFile(image);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception("Failed to upload image: $e");
    }
  }

  Future<void> saveVehicleInfo({
    required String uid,
    required String vehicleType,
    required String model,
    required int engineCapacity,
    required String registrationNumber,
    required String imageUrl,
  }) async {
    try {
      isLoading(true);
      final vehicleData = VehicleModel(
        uid: uid,
        vehicleType: vehicleType,
        model: model,
        engineCapacity: engineCapacity,
        registrationNumber: registrationNumber,
        vehicleImageUrl: imageUrl,
      );

      await FirebaseFirestore.instance
          .collection('vehicles')
          .doc(uid)
          .set(vehicleData.toMap());

      Get.snackbar("Success", "Vehicle information added successfully!",
          colorText: AppColors.whiteColor,
          backgroundColor: AppColors.secondaryColor);
      Get.offAll(const DriverBottomBarScreen());
    } catch (e) {
      Get.snackbar("Error", "Failed to save vehicle information: $e");
    } finally {
      isLoading(false);
    }
  }
}
