import 'package:cloud_firestore/cloud_firestore.dart';

class DriverModel {
  final String id;
  final String image;
  final String first;
  final String last;
  final String email;
  final String driverLicenseNumber;
  final String vehicleType;
  final String serviceType;
  final String status; // Active, Offline, Suspended
  final double rating;
  final int ratingCount;
  final String dob;
  final String location;
  final String licenseExpiryDate;
  final String yearsOfExperience;
  final List blocked;
  final List blockedMe;
  final Timestamp registrationDate;

  DriverModel({
    required this.id,
    required this.first,
    required this.last,
    required this.email,
    required this.driverLicenseNumber,
    required this.vehicleType,
    required this.serviceType,
    required this.status,
    required this.rating,
    required this.ratingCount,
    required this.image,
    required this.dob,
    required this.location,
    required this.licenseExpiryDate,
    required this.yearsOfExperience,
    required this.blocked,
    required this.blockedMe,
    required this.registrationDate,
  });

  factory DriverModel.fromMap(String id, Map<String, dynamic> data) {
    return DriverModel(
      id: id,
      first: data['first'] ?? '',
      last: data['last'] ?? '',
      email: data['email'] ?? '',
      driverLicenseNumber: data['driverLicenseNumber'] ?? '',
      dob: data['dob'] ?? '',
      location: data['location'] ?? '',
      licenseExpiryDate: data['licenseExpiryDate'] ?? '',
      yearsOfExperience: data['yearsOfExperience']?.toString() ??
          '0', // Convert to String safely
      blocked: data['blocked'] ?? [],
      blockedMe: data['blockedMe'] ?? [],
      vehicleType: data['vehicleType'] ?? '',
      serviceType: data['serviceType'] ?? '',
      status: data['status'] ?? 'Offline',
      rating: data['rating']?.toDouble() ?? 0.0,
      ratingCount: data['ratingCount']?.toInt() ?? 0,
      image: data['image'] ?? '',
      registrationDate: data['registrationDate'] ?? Timestamp.now(),
    );
  }
}
