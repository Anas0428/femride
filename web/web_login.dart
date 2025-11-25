//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/services/firebase_services.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/web_main_Screen.dart';
//import 'package:femride/utils/styles.dart';
import 'package:femride/widgets/ecobutton.dart';
import 'package:femride/widgets/ecodialouge.dart';
import 'package:femride/widgets/ecofiled.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class WebLoginScreen extends StatefulWidget {
  static const String id = "weblogin";

  const WebLoginScreen({super.key});

  // WebLoginScreen({Key? key}) : super(key: key);

  @override
  State<WebLoginScreen> createState() => _WebLoginScreenState();
}

class _WebLoginScreenState extends State<WebLoginScreen> {
  TextEditingController usernameC = TextEditingController();

  TextEditingController passwordC = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool formStateLoading = false;

  submit(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        formStateLoading = true;
      });

      await FirebaseServices.adminSignIn(usernameC.text).then((value) async {
        if (value["username"] == usernameC.text &&
            value["password"] == passwordC.text) {
          try {
            UserCredential user =
                await FirebaseAuth.instance.signInAnonymously();
            // ignore: unnecessary_null_comparison
            if (user != null) {
              Navigator.pushReplacementNamed(context, WebMainPage.id);
            }
          } catch (e) {
            setState(() {
              formStateLoading = false;
            });
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return EcoDialouge(
                  title: e.toString(),
                );
              },
            );
          }
        }
      });
      // Navigator.push(context, MaterialPageRoute(builder: ((context) =>WebMainPage())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appThemeColor,
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          decoration: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
                topRight: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              border: Border.all(
                color: AppColors.secondaryColor,
                width: 5,
              )),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/c_images/logo.png',
                    color: AppColors.whiteColor,
                    fit: BoxFit.cover,
                    width: 400,
                  ),
                  const Text(
                    ' Admin SignIn',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Login to your account',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  EcoTextField(
                    controller: usernameC,
                    hintText: 'username..',
                    validate: (v) {
                      if (v!.isEmpty) {
                        return " Enter valid username ";
                      } else {
                        return null;
                      }
                    },
                  ),
                  EcoTextField(
                    controller: passwordC,
                    hintText: 'Password..',
                    validate: (v) {
                      if (v!.isEmpty) {
                        return " Password should'nt be empty ";
                      } else {
                        return null;
                      }
                    },
                  ),
                  EcoButton(
                    isLoading: formStateLoading,
                    isLoginButton: true,
                    title: "Login",
                    onPressed: () {
                      submit(context);
                      print(usernameC);
                      print(passwordC);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
