import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/charts/drivers_progress_chart.dart';
import 'package:femride/web/charts/users_chart.dart';
import 'package:femride/web/dashboard_screens/drivers_screens.dart';
import 'package:femride/web/dashboard_screens/user_lists_screens/users_list_screen.dart';
import 'package:femride/web/services/firestore_services.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  static const String id = 'dashboard';

  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  //  DashboardScreen({ Key? key }) : super(key: key);
  int totalUsers = 0;
  int totalDrivers = 0;
  int totalRides = 0;
  int _refreshKey = 0; // Key to force chart refresh

  late Future<List<int>> driversPerMonthFuture;

  @override
  void initState() {
    super.initState();
    _fetchCounts();
    _fetchDriverRegistrations();
    driversPerMonthFuture = getDriversPerMonth();
  }

  void _refreshDashboard() {
    setState(() {
      _refreshKey++;
      driversPerMonthFuture = getDriversPerMonth();
    });
    _fetchCounts();
    _fetchDriverRegistrations();
  }

  Future<List<int>> getDriversPerMonth() async {
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('drivers').get();
    List<int> driversPerMonth = List<int>.filled(
        12, 0); // Initialize list to hold counts for each month

    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;
      Timestamp registrationDate = data['registrationDate'];
      DateTime date = registrationDate.toDate();
      int month = date.month -
          1; // Months are 1-indexed, so subtract 1 for zero-based index
      driversPerMonth[month] += 1;
    }
    return driversPerMonth;
  }

  final FirestoreService _firestoreService = FirestoreService();

  Map<String, int> monthlyRegistrations =
      {}; // To hold the count of registrations per month
  bool isLoading = true;

  Future<void> _fetchDriverRegistrations() async {
    try {
      Map<String, int> data =
          await _firestoreService.fetchDriverRegistrations();
      setState(() {
        monthlyRegistrations = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error fetching driver registrations: $e");
    }
  }

  Future<void> _fetchCounts() async {
    totalUsers = await _firestoreService.getCollectionCount('users');
    totalDrivers = await _firestoreService.getCollectionCount('drivers');
    totalRides = await _firestoreService.getCollectionCount('rides');

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.appThemeColor,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.02,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Page Title
                    // Text(
                    //   "Overview",
                    //   style: TextStyle(
                    //     fontSize: screenWidth * 0.025,
                    //     fontWeight: FontWeight.bold,
                    //     color: Colors.black87,
                    //   ),
                    // ),
                    SizedBox(height: screenHeight * 0.02),

                    // Dashboard Widgets
                    SizedBox(
                      height: screenHeight / 2,
                      child: GridView.count(
                        crossAxisCount: screenWidth > 800 ? 3 : 2,
                        crossAxisSpacing: screenWidth * 0.01,
                        mainAxisSpacing: screenHeight * 0.01,
                        children: [
                          InkWell(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const UsersListScreen(),
                                ),
                              );
                              // Refresh data when returning
                              _refreshDashboard();
                            },
                            child: _buildStatCard(
                                "Total Users",
                                totalUsers.toString(),
                                Icons.people,
                                Colors.blue,
                                context),
                          ),
                          InkWell(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const DriverManagementScreen(),
                                ),
                              );
                              // Refresh data when returning
                              _refreshDashboard();
                            },
                            child: _buildStatCard(
                                "Total Drivers",
                                totalDrivers.toString(),
                                Icons.directions_car,
                                Colors.green,
                                context),
                          ),
                          _buildStatCard("Rides", totalRides.toString(),
                              Icons.attach_money, Colors.amber, context),
                          // Column(
                          //   children: [
                          //
                          //   ],
                          // )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.whiteColor,
                          ),
                          child: textWidget(
                              text: 'Drivers Monthly Reg. Progress',
                              color: AppColors.secondaryColor),
                        ),
                        Container(
                          decoration: const BoxDecoration(),
                          height: 240,
                          width: MediaQuery.of(context).size.width,
                          child: DriverChartScreen(key: ValueKey(_refreshKey)),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.whiteColor,
                          ),
                          child: textWidget(
                              text: 'Users Monthly Reg. Progress',
                              color: AppColors.secondaryColor),
                        ),
                        SizedBox(
                          height: 200,
                          width: MediaQuery.of(context).size.width,
                          child: UserChartScreen(key: ValueKey(_refreshKey)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // Stat Card Widget
  Widget _buildStatCard(String title, String value, IconData icon, Color color,
      BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      color: AppColors.secondaryColor,
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.02),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: screenWidth * 0.07, color: color),
            SizedBox(height: screenHeight * 0.01),
            Text(
              title,
              style: TextStyle(
                fontSize: screenWidth * 0.022,
                fontWeight: FontWeight.bold,
                color: AppColors.whiteColor,
              ),
            ),
            SizedBox(height: screenHeight * 0.005),
            Text(
              value,
              style: TextStyle(
                fontSize: screenWidth * 0.025,
                fontWeight: FontWeight.w700,
                color: AppColors.whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }


  // Widget _buildBarChart() {
  // List<String> months = monthlyRegistrations.keys.toList();
  // List<int> registrations = monthlyRegistrations.values.toList();

  // return Container(
  //   height: 300,
  //   child: BarChart(
  //     BarChartData(
  //       alignment: BarChartAlignment.spaceBetween,
  //       barTouchData: BarTouchData(
  //         touchTooltipData: BarTouchTooltipData(),
  //         touchCallback: (FlTouchEvent event, BarTouchResponse? response) {
  //           if (response != null) {
  //             print(response.spot); // Handle the touch response
  //           }
  //         },
  //       ),
  //       titlesData: const FlTitlesData(show: true),
  //       borderData: FlBorderData(show: true),
  //       gridData: FlGridData(
  //           show: true, drawHorizontalLine: true, horizontalInterval: 1),
  //       barGroups: List.generate(months.length, (index) {
  //         return BarChartGroupData(
  //           x: index,
  //           barRods: [
  //             BarChartRodData(
  //               toY: registrations[index].toDouble(),
  //               gradient: LinearGradient(
  //                 colors: [
  //                   Colors.blueAccent,
  //                   Colors.purple
  //                 ], // Gradient colors
  //                 begin: Alignment.bottomLeft,
  //                 end: Alignment.topRight,
  //               ),
  //               width: 15,
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //           ],
  //         );
  //       }),
  //     ),
  //   ),
  // );
  // }
}
