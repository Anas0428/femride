import 'package:femride/mobile/controller/auth_controller.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/widgets/ecobutton.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();
  int selectedRadio = 0;
  TextEditingController forgetEmailController = TextEditingController();

  late AuthController authController;

  void setSelectedRadio(int val) {
    setState(() {
      selectedRadio = val;
    });
  }

  bool isSignUp = false;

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
      body: Form(
        key: formKey,
        child: ListView(
          children: [
            // const SizedBox(
            //   height: 50,
            // ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Image.asset(
                //   'assets/icons/icon.png',
                //   height: 30,
                //   width: 30,
                //   fit: BoxFit.cover,
                // ),
                Image.asset(
                  'assets/c_images/logo.png',
                  height: 150,
                  color: AppColors.whiteColor,
                ),
                // const SizedBox(
                //   width: 3,
                // ),
                // const Text(
                //   'rem',
                //   style: TextStyle(
                //     color: Colors.black,
                //     fontWeight: FontWeight.bold,
                //     fontSize: 26,
                //   ),
                // ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  const SizedBox(
                    height: 50,
                  ),
                  myTextField(
                      bool: false,
                      icon: const Icon(Icons.mail),
                      // 'assets/mail.png',
                      text: 'Email',
                      validator: (String input) {
                        if (input.isEmpty) {
                          Get.snackbar(
                            'Warning',
                            'Email is required.',
                            colorText: Colors.white,
                            backgroundColor: AppColors.secondaryColor,
                          );
                          return '';
                        }

                        if (!input.contains('@')) {
                          Get.snackbar('Warning', 'Email is invalid.',
                              colorText: Colors.white,
                              backgroundColor: AppColors.secondaryColor);
                          return '';
                        }
                      },
                      controller: emailController),
                  const SizedBox(height: 15),
                  myTextField(
                    bool: true,
                    icon: const Icon(Icons.lock),
                    // 'assets/lock.png',
                    text: 'password',
                    validator: (String input) {
                      if (input.isEmpty) {
                        Get.snackbar('Warning', 'Password is required.',
                            colorText: Colors.white,
                            backgroundColor: AppColors.secondaryColor);
                        return '';
                      }

                      if (input.length < 6) {
                        Get.snackbar(
                          'Warning',
                          'Password should be 6+ characters.',
                          colorText: Colors.white,
                          backgroundColor: AppColors.secondaryColor,
                        );
                        return '';
                      }
                    },
                    controller: passwordController,
                  ),
                  const SizedBox(height: 15),
                  myTextField(
                    bool: true,
                    icon: const Icon(Icons.lock),
                    //  'assets/lock.png',
                    text: 'Re-enter password',
                    validator: (input) {
                      if (input != passwordController.text.trim()) {
                        Get.snackbar(
                          'Warning',
                          'Confirm Password is not same as password.',
                          colorText: Colors.white,
                          backgroundColor: AppColors.secondaryColor,
                        );
                        return '';
                      }
                    },
                    controller: confirmPasswordController,
                  ),
                  const SizedBox(height: 20),
                  Obx(
                    () => authController.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator.adaptive(),
                          )
                        : Container(
                            height: 50,
                            margin: EdgeInsets.symmetric(
                              vertical: Get.height * 0.04,
                            ),
                            width: Get.width,
                            child: CustomButton(
                              // text: 'Sign Up',
                              title: 'Register',
                              titleColor: AppColors.whiteColor,
                              buttonColor: AppColors.blackColor,

                              onTap: () {
                                if (!formKey.currentState!.validate()) {
                                  return;
                                }

                                authController.signUp(
                                    context: context,
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim());
                              },
                            ),
                          ),
                  ),
                ],
              ),
            ),
            // const SizedBox(height: 10),

            Align(
                alignment: Alignment.center,
                child: TextButton(
                    onPressed: () {
                      Get.defaultDialog(
                        titlePadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        title: 'Forget Password?',
                        titleStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        content: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          width: Get.width,
                          child: Column(
                            children: [
                              myTextField(
                                  bool: false,
                                  icon: const Icon(Icons.lock),
                                  //  'assets/lock.png',
                                  text: 'enter your email',
                                  controller: forgetEmailController),
                              const SizedBox(
                                height: 10,
                              ),
                              MaterialButton(
                                color: AppColors.appThemeColor,
                                onPressed: () {
                                  authController.forgetPassword(
                                      forgetEmailController.text.trim());
                                },
                                minWidth: double.infinity,
                                child: const Text(
                                  "Send",
                                  style: TextStyle(
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'forget password?',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ))),
            // const OrSpacer(color: Colors.grey),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "have an account already?",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.whiteColor,
                      ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
