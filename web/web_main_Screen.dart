import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/courses_screens/addcourses/add_course_screen.dart';
import 'package:femride/web/courses_screens/all_certifications_screen.dart';
import 'package:femride/web/courses_screens/all_courses_screen.dart';
import 'package:femride/web/courses_screens/feedback_screen.dart';
import 'package:femride/web/dashboard_screen.dart';
import 'package:femride/web/dashboard_screens/complaints_managemnt/compalin_management_screen.dart';
import 'package:femride/web/dashboard_screens/drivers_screens.dart';
import 'package:femride/web/dashboard_screens/rides_management/rides_management_screen.dart';
import 'package:femride/web/dashboard_screens/user_lists_screens/users_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';

class WebMainPage extends StatefulWidget {
  static const String id = "webmain";

  const WebMainPage({super.key});

  @override
  State<WebMainPage> createState() => _WebMainPageState();
}

class _WebMainPageState extends State<WebMainPage> {
  Widget selectedScreen = const DashboardScreen();

  chooseScreen(route) async {
    switch (route) {
      case DashboardScreen.id:
        setState(() {
          selectedScreen = const DashboardScreen();
        });
        break;

      case DriverManagementScreen.id:
        setState(() {
          selectedScreen = const DriverManagementScreen();
        });
        break;

      case UsersListScreen.id:
        setState(() {
          selectedScreen = UsersListScreen();
        });
        break;

      case RidesManagementScreen.id:
        setState(() {
          selectedScreen = const RidesManagementScreen();
        });
        break;

      case ComplaintListScreen.id:
        setState(() {
          selectedScreen = ComplaintListScreen();
        });
        break;

      case AddCourseScreen.id:
        setState(() {
          selectedScreen = const AddCourseScreen();
        });
        break;
      case AllCoursesScreen.id:
        setState(() {
          selectedScreen = const AllCoursesScreen();
        });
        break;

      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      backgroundColor: AppColors.appThemeColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      sideBar: SideBar(
        backgroundColor: AppColors.secondaryColor,
        textStyle: const TextStyle(
          color: AppColors.whiteColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        onSelected: ((item) {
          chooseScreen(item.route);
        }),
        items: const [
          AdminMenuItem(
            title: "Dashboard",
            icon: Icons.dashboard,
            route: DashboardScreen.id,
          ),
          AdminMenuItem(
            title: "Manage Drivers",
            icon: Icons.car_rental,
            route: DriverManagementScreen.id,
          ),
          
          AdminMenuItem(
            title: "Manage Users",
            icon: Icons.person,
            route: UsersListScreen.id,
          ),
          AdminMenuItem(
            title: "Manage Rides",
            icon: Icons.dangerous,
            route: RidesManagementScreen.id,
          ),
          AdminMenuItem(
            title: "Complaint Box",
            icon: Icons.shop_two_outlined,
            route: ComplaintListScreen.id,
          ),
          // Driving School section
          AdminMenuItem(
            title: "Driving School",
            icon: Icons.directions_car,
            route: "", // No route here, just a header
            children: [
              AdminMenuItem(
                title: "Add Course",
                icon: Icons.add,
                route: AddCourseScreen.id,
              ),
              AdminMenuItem(
                title: "All Courses",
                icon: Icons.book,
                route: AllCoursesScreen.id,
              ),
              AdminMenuItem(
            title: "Manage Instructor",
            icon: Icons.book,
            route: DriverManagementScreen.id,
          ),
              AdminMenuItem(
                title: "Certifications",
                icon: Icons.verified,
                route: CertificationsScreen.id,
              ),
              AdminMenuItem(
                title: "Feedback",
                icon: Icons.feedback,
                route: FeedbackScreen.id,
              ),
            ],
          ),
        ],
        selectedRoute: WebMainPage.id,
      ),
      body: selectedScreen,
    );
  }
}
