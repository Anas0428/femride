import 'dart:io';

import 'package:femride/mobile/controller/auth_controller.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/widgets/ecobutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../widgets/my_widgets.dart';

class RiderCompleteProfileScreen extends StatefulWidget {
  const RiderCompleteProfileScreen({super.key});

  @override
  _RiderCompleteProfileScreenState createState() =>
      _RiderCompleteProfileScreenState();
}

class _RiderCompleteProfileScreenState
    extends State<RiderCompleteProfileScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<Null> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      initialDatePickerMode: DatePickerMode.day,
      firstDate: DateTime(1950),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      dob.text = '${picked.day}-${picked.month}-${picked.year}';
    }
  }

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController homeController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  // late LatLng addressLatLng;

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

  File? profileImage;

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
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: Get.width * 0.05),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(
                  height: Get.width * 0.1,
                ),
                Container(
                  width: 120,
                  height: 120,
                  margin: const EdgeInsets.only(top: 35),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColors.appThemeColor,
                    borderRadius: BorderRadius.circular(70),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xff7DDCFB),
                        Color(0xffBC67F2),
                        Color(0xffACF6AF),
                        Color(0xffF95549),
                      ],
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 56,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage(
                      "assets/c_images/logo.png",
                    ),
                  ),
                ),
                SizedBox(
                  height: Get.width * 0.1,
                ),
                const Text(
                  'Please upload all the required fileds due to privacy reasons the profile picture is optional if you want to upload one please sign and you will be able to change it in profile sectuion if you want to',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: Get.width * 0.1,
                ),
                textField(
                    text: 'First Name',
                    controller: firstNameController,
                    validator: (String input) {
                      if (firstNameController.text.isEmpty) {
                        Get.snackbar(
                          'Warning',
                          'First Name is required.',
                          colorText: Colors.white,
                          backgroundColor: AppColors.secondaryColor,
                        );
                        return '';
                      }
                    }),
                textField(
                  text: 'Last Name',
                  controller: lastNameController,
                  validator: (String input) {
                    if (lastNameController.text.isEmpty) {
                      Get.snackbar(
                        'Warning',
                        'Last Name is required.',
                        colorText: Colors.white,
                        backgroundColor: AppColors.secondaryColor,
                      );
                      return '';
                    }
                  },
                ),
                textField(
                  text: 'Address....',
                  controller: locationController,
                  validator: (String input) {
                    if (locationController.text.isEmpty) {
                      Get.snackbar(
                        'Warning',
                        'Address is required.',
                        colorText: Colors.white,
                        backgroundColor: AppColors.secondaryColor,
                      );
                      return '';
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 48,
                  child: TextField(
                    controller: dob,
                    // enabled: false,
                    onTap: () {
                      FocusScope.of(context).requestFocus(FocusNode());

                      _selectDate(context);
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.only(top: 10, left: 10),
                      suffixIcon: const Icon(Icons.cake_outlined),
                      // Image.asset(
                      //   'assets/calender.png',
                      //   cacheHeight: 20,
                      // ),
                      hintText: 'Date Of Birth(Optional)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      fillColor: AppColors.whiteColor,
                      filled: true,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Obx(
                  () => authController.isProfileInformationLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : Container(
                          height: 50,
                          margin: EdgeInsets.only(top: Get.height * 0.02),
                          width: Get.width,
                          child: CustomButton(
                            buttonColor: AppColors.blackColor,
                            titleColor: Colors.white,
                            title: 'Save',
                            onTap: () async {
                              if (!formKey.currentState!.validate()) {
                                return;
                              }

                              if (locationController.text.isEmpty ||
                                  descriptionController.text.isEmpty ||
                                  firstNameController.text.isEmpty ||
                                  lastNameController.text.isEmpty) {
                                Get.snackbar(
                                  'Opps',
                                  "Please fill all the required fields",
                                );
                              } else {
                                authController
                                    .isProfileInformationLoading(true);
                                String imageUrl =
                                    'https://firebasestorage.googleapis.com/v0/b/muscle-hub.appspot.com/o/feride.png?alt=media&token=4676f745-a086-4d22-9856-fc523308d147';

                                authController.uploadProfileDataRider(
                                  imageUrl,
                                  firstNameController.text.trim(),
                                  lastNameController.text.trim(),
                                  dob.text.trim(),
                                  [],
                                  [],
                                );
                                // authController
                                // .isProfileInformationLoading(false);
                              }
                            },
                          ),
                        ),
                ),
                SizedBox(
                  height: Get.height * 0.03,
                ),
                SizedBox(
                  width: Get.width * 0.8,
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                            text: 'By signing up, you agree our ',
                            style: TextStyle(
                                color: Color(0xff262628), fontSize: 12)),
                        TextSpan(
                          text: 'terms, Data policy and cookies policy',
                          style: TextStyle(
                            color: Color(0xff262628),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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

  TextFieldWidget(String title, IconData iconData,
      TextEditingController controller, Function validator,
      {Function? onTap, bool readOnly = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xffA7A7A7)),
        ),
        const SizedBox(
          height: 6,
        ),
        Container(
          width: Get.width,
          // height: 50,
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    spreadRadius: 1,
                    blurRadius: 1)
              ],
              borderRadius: BorderRadius.circular(8)),
          child: TextFormField(
            readOnly: readOnly,
            onTap: () => onTap!(),
            validator: (input) => validator(input),
            controller: controller,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xffA7A7A7)),
            decoration: InputDecoration(
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Icon(
                  iconData,
                  color: AppColors.appThemeColor,
                ),
              ),
              border: InputBorder.none,
            ),
          ),
        )
      ],
    );
  }
}
