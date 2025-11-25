import 'package:femride/firebase_options.dart';
//import 'package:femride/mobile/controller/rider_screen.dart';
// import 'package:femride/mobile/screens/landind_screen.dart';
import 'package:femride/mobile/screens/layout.dart';
import 'package:femride/web/courses_screens/addcourses/add_course_screen.dart';
import 'package:femride/web/courses_screens/all_certifications_screen.dart';
import 'package:femride/web/courses_screens/all_courses_screen.dart';
import 'package:femride/web/courses_screens/feedback_screen.dart';
import 'package:femride/web/dashboard_screen.dart';
import 'package:femride/web/dashboard_screens/complaints_managemnt/compalin_management_screen.dart';
import 'package:femride/web/dashboard_screens/drivers_screens.dart';
import 'package:femride/web/dashboard_screens/rides_management/rides_management_screen.dart';
import 'package:femride/web/dashboard_screens/user_lists_screens/users_list_screen.dart';
import 'package:femride/web/web_login.dart';
import 'package:femride/web/web_main_Screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
//import 'package:femride/mobile/controller/rider_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'FEMRIDE',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const LayoutScreen(),
        routes: {
          WebLoginScreen.id: (context) => const WebLoginScreen(),
          WebMainPage.id: (context) => const WebMainPage(),
          DashboardScreen.id: (context) => const DashboardScreen(),
          DriverManagementScreen.id: (context) => const DriverManagementScreen(),
          UsersListScreen.id: (context) => UsersListScreen(),
          RidesManagementScreen.id: (context) => const RidesManagementScreen(),
          ComplaintListScreen.id: (context) => ComplaintListScreen(),
          AddCourseScreen.id: (context) => const AddCourseScreen(),
          AllCoursesScreen.id: (context) => const AllCoursesScreen(),
          CertificationsScreen.id: (context) => const CertificationsScreen(),
          FeedbackScreen.id: (context) => FeedbackScreen(),
         // rider_screen.id: (context) => const rider_screen(),

        },
      ),
    );
  }
}
