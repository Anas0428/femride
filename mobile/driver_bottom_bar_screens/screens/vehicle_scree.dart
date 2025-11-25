import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class VehicleScreen extends StatefulWidget {
  final String uid;

  const VehicleScreen({super.key, required this.uid});

  @override
  _VehicleScreenState createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  DocumentSnapshot? vehicleData;

  @override
  void initState() {
    super.initState();
    _loadVehicleData();
  }

  _loadVehicleData() async {
    final vehicleSnapshot = await FirebaseFirestore.instance
        .collection('vehicles')
        .where('uid', isEqualTo: widget.uid)
        .limit(1)
        .get();

    if (vehicleSnapshot.docs.isNotEmpty) {
      setState(() {
        vehicleData = vehicleSnapshot.docs.first;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Vehicle'),
        centerTitle: true,
      ),
      body: vehicleData == null
          ? const Center(
              child: CircularProgressIndicator()) // Show loading indicator
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vehicle Image
                  Center(
                    child: vehicleData!['vehicleImageUrl'] != null
                        ? Image.network(
                            vehicleData!['vehicleImageUrl'],
                            height: 200,
                            width: 300,
                            fit: BoxFit.cover,
                          )
                        : const Icon(Icons.directions_car,
                            size: 150, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),

                  // Vehicle Details
                  _vehicleDetailCard('Vehicle Type',
                      vehicleData!['vehicleType']?.toString() ?? 'N/A'),
                  _vehicleDetailCard(
                      'Model', vehicleData!['model']?.toString() ?? 'N/A'),
                  _vehicleDetailCard('Engine Capacity',
                      vehicleData!['engineCapacity']?.toString() ?? 'N/A'),
                  _vehicleDetailCard('Registration Number',
                      vehicleData!['registrationNumber']?.toString() ?? 'N/A'),
                ],
              ),
            ),
    );
  }

  // Helper method for creating a card for each vehicle detail
  Widget _vehicleDetailCard(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListTile(
          title:
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(value),
        ),
      ),
    );
  }
}
