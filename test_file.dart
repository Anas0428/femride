import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.04,
          vertical: screenHeight * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Title
            Text(
              "Overview",
              style: TextStyle(
                fontSize: screenWidth * 0.025,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: screenHeight * 0.02),

            // Dashboard Widgets
            Expanded(
              child: GridView.count(
                crossAxisCount: screenWidth > 800 ? 3 : 2,
                crossAxisSpacing: screenWidth * 0.02,
                mainAxisSpacing: screenHeight * 0.02,
                children: [
                  _buildStatCard("Total Users", "1,250", Icons.people,
                      Colors.blue, context),
                  _buildStatCard("Total Rides", "3,850", Icons.directions_car,
                      Colors.green, context),
                  _buildStatCard("Revenue", "\$25,500", Icons.attach_money,
                      Colors.amber, context),

                  // Additional Widgets
                  _buildCustomWidget("Total Products", "230",
                      Icons.production_quantity_limits, context),
                  _buildCustomWidget(
                      "Pending Orders", "45", Icons.pending_actions, context),
                  _buildCustomWidget(
                      "Cancelled Orders", "12", Icons.cancel, context),
                ],
              ),
            ),
          ],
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
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: screenHeight * 0.005),
            Text(
              value,
              style: TextStyle(
                fontSize: screenWidth * 0.025,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Custom Widget for Additional Stats
  Widget _buildCustomWidget(
      String title, String value, IconData icon, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.02),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: screenWidth * 0.07, color: Colors.purple),
            SizedBox(height: screenHeight * 0.01),
            Text(
              title,
              style: TextStyle(
                fontSize: screenWidth * 0.022,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: screenHeight * 0.005),
            Text(
              value,
              style: TextStyle(
                fontSize: screenWidth * 0.025,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
