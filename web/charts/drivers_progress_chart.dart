import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DriverChartScreen extends StatefulWidget {
  const DriverChartScreen({super.key});

  @override
  _DriverChartScreenState createState() => _DriverChartScreenState();
}

class _DriverChartScreenState extends State<DriverChartScreen> {
  late Future<List<int>> driversPerMonthFuture;

  @override
  void initState() {
    super.initState();
    driversPerMonthFuture =
        getDriversPerMonth(); // Fetch the drivers count per month
  }

  Future<List<int>> getDriversPerMonth() async {
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('drivers').get();
    List<int> driversPerMonth = List<int>.filled(
        12, 0); // Initialize list to hold counts for each month

    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;
      if (data['registrationDate'] != null) {
        try {
          Timestamp registrationDate = data['registrationDate'];
          DateTime date = registrationDate.toDate();
          int month = date.month -
              1; // Months are 1-indexed, so subtract 1 for zero-based index
          if (month >= 0 && month < 12) {
            driversPerMonth[month] += 1;
          }
        } catch (e) {
          // Skip invalid dates
          continue;
        }
      } else {
        // If no registration date, use current month
        int month = DateTime.now().month - 1;
        if (month >= 0 && month < 12) {
          driversPerMonth[month] += 1;
        }
      }
    }
    return driversPerMonth;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Drivers Added Per Month")),
      body: FutureBuilder<List<int>>(
        future: driversPerMonthFuture, // Call the future here
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No Data Available'));
          } else {
            List<int> driversPerMonth = snapshot.data!; // Get the data

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: LineChart(
                LineChartData(
                  gridData:
                      const FlGridData(show: true, drawVerticalLine: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 8,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          return Text(
                            '${value.toInt()}',
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.bold),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          List<String> months = [
                            'Jan',
                            'Feb',
                            'Mar',
                            'Apr',
                            'May',
                            'Jun',
                            'Jul',
                            'Aug',
                            'Sep',
                            'Oct',
                            'Nov',
                            'Dec'
                          ];
                          return Text(
                            months[value.toInt()],
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.bold),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(
                      show: true, border: Border.all(color: Colors.black)),
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(12, (index) {
                        return FlSpot(index.toDouble(),
                            driversPerMonth[index].toDouble());
                      }),
                      isCurved: true,
                      color: AppColors.secondaryColor,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.secondaryColor.withOpacity(0.3),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
