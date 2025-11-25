import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/models/driver_model.dart';
import 'package:flutter/material.dart';

class DriverDetailedScreenWeb extends StatelessWidget {
  final DriverModel driver;

  const DriverDetailedScreenWeb({super.key, required this.driver});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${driver.first}  ${driver.first}'),
        backgroundColor: AppColors.appThemeColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Picture (Optional)
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage:
                    NetworkImage(driver.image), // Assume driver has image URL
              ),
            ),
            const SizedBox(height: 16),

            // Driver Name
            Text(
              '${driver.first} ${driver.last}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Driver Email
            Text(
              'Email: ${driver.email}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Driver License Number
            Text(
              'Driver License #: ${driver.driverLicenseNumber}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // License Expiry Date
            Text(
              'License Expiry Date: ${driver.licenseExpiryDate}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Years of Experience
            Text(
              'Years of Experience: ${driver.yearsOfExperience}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Driver Location
            Text(
              'Location: ${driver.location}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Rating
            Row(
              children: [
                Text(
                  'Rating: ${driver.rating}',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 10),
                Text(
                  '(${driver.ratingCount} reviews)',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Blocked Status
            Text(
              'Blocked: ${driver.blocked == 'true' ? 'Yes' : 'No'}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Blocked By Me Status
            Text(
              'Blocked Me: ${driver.blockedMe == 'true' ? 'Yes' : 'No'}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),

            // Actions Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Handle Blocked action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Block action color
                  ),
                  child: const Text('Block Driver'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Handle Suspend action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange, // Suspend action color
                  ),
                  child: const Text('Suspend Driver'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
