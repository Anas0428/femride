import 'dart:io';

import 'package:femride/mobile/controller/auth_controller.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/constants/colors.dart';
import '../../widgets/ecobutton.dart';

class DriverCompleteProfileScreen extends StatefulWidget {
  const DriverCompleteProfileScreen({super.key});

  @override
  _DriverCompleteProfileScreenState createState() =>
      _DriverCompleteProfileScreenState();
}

class _DriverCompleteProfileScreenState
    extends State<DriverCompleteProfileScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController driverLicenseNoController = TextEditingController();
  TextEditingController licenseExpiryDateController = TextEditingController();
  TextEditingController yearsOfExperienceController = TextEditingController();

  File? profileImage;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  Future<Null> selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.text = '${picked.day}-${picked.month}-${picked.year}';
    }
  }

  imagePickDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choose Image Source'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? image =
                      await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    profileImage = File(image.path);
                    setState(() {});
                    Navigator.pop(context);
                  }
                },
                child: const Icon(
                  Icons.camera_alt,
                  size: 30,
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              InkWell(
                  onTap: () async {
                    final ImagePicker picker = ImagePicker();
                    final XFile? image = await picker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (image != null) {
                      profileImage = File(image.path);
                      setState(() {});
                      Navigator.pop(context);
                    }
                  },
                  child: const Icon(Icons.image)
                  // Image.asset(
                  //   'assets/gallary.png',
                  //   width: 25,
                  //   height: 25,
                  // ),
                  ),
            ],
          ),
        );
      },
    );
  }

  late AuthController authController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    authController = Get.put(AuthController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appThemeColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        centerTitle: true,
        title: textWidget(
          text: 'Complete Profile',
          fontWeight: FontWeight.bold,
          color: AppColors.whiteColor,
          fontSize: 22,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () async {
                    // await authController.uploadProfilePicture(profileImage);
                    imagePickDialog();
                  },
                  child: profileImage != null
                      ? CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.white,
                          backgroundImage: FileImage(
                            profileImage!,
                          ),
                        )
                      : const CircleAvatar(
                          radius: 60,
                          backgroundColor: AppColors.whiteColor,
                          child: Icon(
                            Icons.camera_alt,
                            size: 50,
                            color: AppColors.secondaryColor,
                          ),
                        ),
                ),
                const SizedBox(height: 20),
                textField(
                  label: 'Enter First Name',
                  controller: firstNameController,
                ),
                textField(
                  label: 'Enter Last Name',
                  controller: lastNameController,
                ),
                textField(
                  label: 'Enter Date of Birth',
                  controller: dobController,
                  readOnly: true,
                  onTap: () => selectDate(context, dobController),
                ),
                textField(
                  label: 'Enter Address',
                  controller: addressController,
                ),
                textField(
                  label: 'Enter Driver License Number',
                  controller: driverLicenseNoController,
                ),
                textField(
                  label: 'Enter License Expiry Date',
                  controller: licenseExpiryDateController,
                  readOnly: true,
                  onTap: () => selectDate(context, licenseExpiryDateController),
                ),
                textField(
                  label: 'Enter Years of Experience',
                  controller: yearsOfExperienceController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                Obx(
                  () => authController.isProfileInformationLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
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
                              // Check if profileImage is null (image not selected)
                              if (profileImage == null) {
                                Get.snackbar(
                                  'Warning',
                                  "Profile Image is required.",
                                  colorText: Colors.white,
                                  backgroundColor: AppColors.appThemeColor,
                                );
                                return; // Exit early if image is not selected
                              }

                              // Form Validation
                              if (!formKey.currentState!.validate()) {
                                return; // Exit early if form validation fails
                              }

                              // Check if any required fields are empty
                              if (firstNameController.text.isEmpty ||
                                  lastNameController.text.isEmpty ||
                                  dobController.text.isEmpty ||
                                  addressController.text.isEmpty ||
                                  driverLicenseNoController.text.isEmpty ||
                                  licenseExpiryDateController.text.isEmpty ||
                                  yearsOfExperienceController.text.isEmpty) {
                                Get.snackbar(
                                  'Oops',
                                  "Please fill all the required fields",
                                  colorText: Colors.white,
                                  backgroundColor: AppColors.appThemeColor,
                                );
                                return;
                              }

                              // Show loading indicator
                              authController.isProfileInformationLoading(true);

                              // Upload the profile image and get the URL
                              String imageUrl = await authController
                                  .uploadImageToFirebaseStorage(profileImage!);

                              // Proceed to upload profile data
                              authController.uploadProfileDataDriver(
                                imageUrl,
                                firstNameController.text.trim(),
                                lastNameController.text.trim(),
                                dobController.text.trim(),
                                addressController.text.trim(),
                                driverLicenseNoController.text.trim(),
                                licenseExpiryDateController.text.trim(),
                                int.tryParse(
                                        yearsOfExperienceController.text) ??
                                    0,
                                [], // blocked list (empty for now)
                                [], // blockedMe list (empty for now)
                              );
                            },
                          ),
                        ),
                )
              ],
            ),
          ),
        ),
      ),
    );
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
}
