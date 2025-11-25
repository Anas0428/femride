import 'package:femride/mobile/controller/auth_controller.dart';
import 'package:femride/mobile/screens/auth/signup.dart';
//import 'package:femride/mobile/screens/auth/signup.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/widgets/ecobutton.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  int selectedRadio = 0;
  TextEditingController forgetEmailController = TextEditingController();

  void setSelectedRadio(int val) {
    setState(() {
      selectedRadio = val;
    });
  }

  bool isSignUp = false;

  late AuthController authController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    authController = Get.put(AuthController());
  }

  @override
  Widget build(BuildContext context) {
    // final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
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
                Image.asset(
                  'assets/c_images/logo.png',
                )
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
            const SizedBox(
              height: 50,
            ),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  myTextField(
                      bool: false,
                      icon: const Icon(Icons.mail),
                      //  'assets/mail.png',
                      text: 'e.g anas@gmail.com',
                      validator: (String input) {
                        if (input.isEmpty) {
                          Get.snackbar('Warning', 'Email is required.',
                              colorText: Colors.white,
                              backgroundColor: AppColors.secondaryColor);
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
                      text: 'Password',
                      validator: (String input) {
                        if (input.isEmpty) {
                          Get.snackbar('Warning', 'Password is required.',
                              colorText: Colors.white,
                              backgroundColor: AppColors.secondaryColor);
                          return '';
                        }

                        if (input.length < 6) {
                          Get.snackbar(
                              'Warning', 'Password should be 6+ characters.',
                              colorText: Colors.white,
                              backgroundColor: AppColors.secondaryColor);
                          return '';
                        }
                      },
                      controller: passwordController),
                  const SizedBox(height: 10),
                  Obx(() => authController.isLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : Container(
                          height: 50,
                          margin:
                              EdgeInsets.symmetric(vertical: Get.height * 0.04),
                          width: Get.width,
                          child: CustomButton(
                            title: 'Login',
                            titleColor: AppColors.whiteColor,
                            buttonColor: AppColors.blackColor,
                            onTap: () {
                              if (!formKey.currentState!.validate()) {
                                return;
                              }

                              authController.login(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim());
                            },
                          ),
                        )),
                  // const SizedBox(height: 10),
                ],
              ),
            ),

            InkWell(
              onTap: () {
                Get.defaultDialog(
                  titlePadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  title: 'Forget Password?',
                  content: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    width: Get.width,
                    child: Column(
                      children: [
                        myTextField(
                            bool: false,
                            icon: const Icon(Icons.lock),
                            //  'assets/lock.png',
                            text: 'Please type your email',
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
              child: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(
                  top: Get.height * 0.02,
                ),
                child: myText(
                  text: 'forget password?',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: AppColors.whiteColor)),
                TextButton(
                  onPressed: () {
                    Get.off(const RegistrationScreen());
                    
                  },
                  child: const Text(
                    'Registration',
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
