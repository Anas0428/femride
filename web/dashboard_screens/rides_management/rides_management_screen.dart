import 'package:femride/web/dashboard_screens/rides_management/no_ride_screen.dart';
import 'package:flutter/material.dart';

class RidesManagementScreen extends StatefulWidget {
  static const String id = 'ridemanagment';

  const RidesManagementScreen({super.key});

  @override
  State<RidesManagementScreen> createState() => _RidesManagementScreenState();
}

class _RidesManagementScreenState extends State<RidesManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return const NoRidesScreen();
  }
}
