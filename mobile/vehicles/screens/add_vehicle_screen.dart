import 'dart:io';

import 'package:femride/utils/constants/colors.dart';
import 'package:femride/widgets/ecobutton.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../controller/vehicle_controller.dart';

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  _AddVehicleScreenState createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController engineCapacityController =
      TextEditingController();
  final TextEditingController registrationNumberController =
      TextEditingController();
  final VehicleController vehicleController = Get.put(VehicleController());

  File? vehicleImage;
  String vehicleType = 'Comfort'; // Default category

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        vehicleImage = File(pickedImage.path);
      });
    }
  }

  Widget textField({
    required String label,
    required TextEditingController controller,
    bool readOnly = false,
    Function()? onTap,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ), // Increased horizontal padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label, // Label text as instructions
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            keyboardType: keyboardType,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              return null;
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 11, horizontal: 5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appThemeColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        centerTitle: true,
        title: textWidget(
          text: 'Complete Vehicle Info',
          fontWeight: FontWeight.bold,
          color: AppColors.whiteColor,
          fontSize: 22,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                GestureDetector(
                  onTap: pickImage,
                  child: vehicleImage != null
                      ? Image.file(vehicleImage!, height: 150, width: 150)
                      : const CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.camera_alt, size: 50),
                        ),
                ),
                const SizedBox(height: 16),
                textField(
                  label: 'Model',
                  controller: modelController,
                ),
                textField(
                  label: 'Engine Capacity (cc)',
                  controller: engineCapacityController,
                  keyboardType: TextInputType.number,
                ),
                textField(
                  label: 'Registration Number',
                  controller: registrationNumberController,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: vehicleType,
                  items: ['Comfort', 'Business']
                      .map((type) =>
                          DropdownMenuItem(value: type, child: Text(type)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        vehicleType = value;
                      });
                    }
                  },
                  decoration: const InputDecoration(
                    labelText: "Vehicle Type",
                    fillColor: AppColors.whiteColor,
                    filled: true,
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                  () => vehicleController.isLoading.value
                      ? const CircularProgressIndicator()
                      : Container(
                          height: 50,
                          margin: EdgeInsets.only(
                            top: Get.height * 0.02,
                            left: Get.width * 0.03,
                            right: Get.width * 0.03,
                            bottom: Get.width * 0.03,
                          ),
                          width: Get.width,
                          child: CustomButton(
                            buttonColor: AppColors.blackColor,
                            titleColor: Colors.white,
                            title: 'Save',
                            onTap: () async {
                              if (!formKey.currentState!.validate()) return;
                              if (vehicleImage == null) {
                                Get.snackbar(
                                    "Error", "Vehicle image is required");
                                return;
                              }
                              final imageUrl = await vehicleController
                                  .uploadImage(vehicleImage!);

                              final engineCapacity =
                                  int.tryParse(engineCapacityController.text) ??
                                      0;

                              await vehicleController.saveVehicleInfo(
                                uid: FirebaseAuth.instance.currentUser!
                                    .uid, // Replace with the current user's UID
                                vehicleType: vehicleType,
                                model: modelController.text.trim(),
                                engineCapacity: engineCapacity,
                                registrationNumber:
                                    registrationNumberController.text.trim(),
                                imageUrl: imageUrl,
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
