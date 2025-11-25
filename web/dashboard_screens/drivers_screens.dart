import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/dashboard_screens/driver_detail_screen/driver_details_screen_web.dart';
import 'package:femride/web/models/driver_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DriverManagementScreen extends StatefulWidget {
  static const String id = 'driversmanagement';

  const DriverManagementScreen({super.key});

  @override
  _DriverManagementScreenState createState() => _DriverManagementScreenState();
}

class _DriverManagementScreenState extends State<DriverManagementScreen> {
  final CollectionReference driversRef =
      FirebaseFirestore.instance.collection('drivers');
  final TextEditingController searchController = TextEditingController();

  List<DriverModel> drivers = [];
  List<DriverModel> filteredDrivers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDrivers();
  }

  Future<void> fetchDrivers() async {
    setState(() {
      isLoading = true;
    });
    try {
      QuerySnapshot snapshot = await driversRef.get();
      final List<DriverModel> fetchedDrivers = snapshot.docs.map((doc) {
        return DriverModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();

      setState(() {
        drivers = fetchedDrivers;
        filteredDrivers = fetchedDrivers;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar('Error', 'Failed to fetch drivers: $e');
    }
  }

  void filterDrivers(String query) {
    final results = drivers.where((driver) {
      final lowerQuery = query.toLowerCase();
      return driver.first.toLowerCase().contains(lowerQuery) ||
          driver.email.toLowerCase().contains(lowerQuery) ||
          driver.driverLicenseNumber.contains(query);
    }).toList();

    setState(() {
      filteredDrivers = results;
    });
  }

  void updateDriverStatus(String id, String newStatus) {
    driversRef.doc(id).update({'status': newStatus});
    fetchDrivers();
  }

  Future<void> _addDriver() async {
    final formKey = GlobalKey<FormState>();
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final emailController = TextEditingController();
    final licenseNumberController = TextEditingController();
    final vehicleTypeController = TextEditingController();
    final serviceTypeController = TextEditingController();
    final dobController = TextEditingController();
    final locationController = TextEditingController();
    final licenseExpiryController = TextEditingController();
    final yearsExperienceController = TextEditingController();
    final imageController = TextEditingController();
    String? selectedStatus = 'Offline';

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add New Driver'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'First Name *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Last Name *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email *',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      if (!value.contains('@')) {
                        return 'Invalid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: licenseNumberController,
                    decoration: const InputDecoration(
                      labelText: 'Driver License Number *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: vehicleTypeController,
                    decoration: const InputDecoration(
                      labelText: 'Vehicle Type *',
                      border: OutlineInputBorder(),
                      helperText: 'e.g., Car, Motorcycle',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: serviceTypeController,
                    decoration: const InputDecoration(
                      labelText: 'Service Type *',
                      border: OutlineInputBorder(),
                      helperText: 'e.g., Ride, Delivery',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status *',
                      border: OutlineInputBorder(),
                    ),
                    items: ['Active', 'Offline', 'Suspended']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Text(status),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setDialogState(() {
                        selectedStatus = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: dobController,
                    decoration: const InputDecoration(
                      labelText: 'Date of Birth',
                      border: OutlineInputBorder(),
                      helperText: 'Optional',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: locationController,
                    decoration: const InputDecoration(
                      labelText: 'Location',
                      border: OutlineInputBorder(),
                      helperText: 'Optional',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: licenseExpiryController,
                    decoration: const InputDecoration(
                      labelText: 'License Expiry Date',
                      border: OutlineInputBorder(),
                      helperText: 'Optional - YYYY-MM-DD',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: yearsExperienceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Years of Experience',
                      border: OutlineInputBorder(),
                      helperText: 'Optional',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: imageController,
                    decoration: const InputDecoration(
                      labelText: 'Image URL',
                      border: OutlineInputBorder(),
                      helperText: 'Optional',
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  try {
                    final email = emailController.text.trim();
                    
                    // Check if driver already exists
                    final existingDriver = await driversRef.doc(email).get();
                    
                    if (existingDriver.exists) {
                      Get.snackbar('Error', 'Driver with this email already exists');
                      return;
                    }

                    await driversRef.doc(email).set({
                      'first': firstNameController.text.trim(),
                      'last': lastNameController.text.trim(),
                      'email': email,
                      'driverLicenseNumber': licenseNumberController.text.trim(),
                      'vehicleType': vehicleTypeController.text.trim(),
                      'serviceType': serviceTypeController.text.trim(),
                      'status': selectedStatus ?? 'Offline',
                      'rating': 0.0,
                      'ratingCount': 0,
                      'dob': dobController.text.trim(),
                      'location': locationController.text.trim(),
                      'licenseExpiryDate': licenseExpiryController.text.trim(),
                      'yearsOfExperience': yearsExperienceController.text.trim().isEmpty
                          ? '0'
                          : yearsExperienceController.text.trim(),
                      'image': imageController.text.trim().isEmpty
                          ? ''
                          : imageController.text.trim(),
                      'blocked': [],
                      'blockedMe': [],
                      'registrationDate': Timestamp.now(),
                    });

                    Navigator.pop(context);
                    await fetchDrivers();
                    Get.snackbar('Success', 'Driver added successfully!');
                  } catch (e) {
                    Get.snackbar('Error', 'Failed to add driver: $e');
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondaryColor,
              ),
              child: const Text('Add Driver'),
            ),
          ],
        ),
      ),
    );
  }

  DataRow buildDriverRow(DriverModel driver) {
    return DataRow(cells: [
      DataCell(InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DriverDetailedScreenWeb(
                driver: driver,
              ),
            ),
          );
        },
        child: Text("${driver.first} ${driver.last}",
            style: const TextStyle(
                fontWeight: FontWeight.w700, color: AppColors.whiteColor)),
      )),
      DataCell(Text(driver.vehicleType,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Text(driver.serviceType,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Text(driver.email,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Text(driver.driverLicenseNumber,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Text(driver.rating.toString(),
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Text(driver.status,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.whiteColor))),
      DataCell(Row(
        children: [
          DropdownButton<String>(
            value: driver.status,
            onChanged: (newValue) {
              if (newValue != null) {
                updateDriverStatus(driver.id, newValue);
              }
            },
            items: ['Active', 'Offline', 'Suspended'].map((status) {
              return DropdownMenuItem(
                value: status,
                child: Text(status),
              );
            }).toList(),
          ),
          IconButton(
            icon: const Icon(Icons.block, color: Colors.red),
            onPressed: () {
              updateDriverStatus(driver.id, 'Suspended');
            },
            tooltip: 'Block Driver',
          ),
        ],
      )),
    ]);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appThemeColor,
      appBar: AppBar(
        title: const Text('Driver Management'),
        backgroundColor: AppColors.appThemeColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchDrivers,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: filterDrivers,
              decoration: InputDecoration(
                labelText: 'Search Driver',
                fillColor: AppColors.whiteColor,
                filled: true,
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.blackColor,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            isLoading
                ? const Expanded(
                    child: Center(child: CircularProgressIndicator()))
                : Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SingleChildScrollView(
                        child: DataTable(
                          headingRowColor: WidgetStateColor.resolveWith(
                              (states) => const Color.fromARGB(255, 255, 255, 255)
                                  .withOpacity(0.1)),
                          columns: const [
                            DataColumn(
                                label: Text('Driver/Instructor Name',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Vehicle Type',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Service Type',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Email',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('License #',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Rating',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Status',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                            DataColumn(
                                label: Text('Actions',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                          ],
                          rows: filteredDrivers.map(buildDriverRow).toList(),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addDriver,
        backgroundColor: AppColors.secondaryColor,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Driver'),
      ),
    );
  }
}
