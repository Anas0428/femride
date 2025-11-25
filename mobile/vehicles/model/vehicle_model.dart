class VehicleModel {
  final String uid; // User's unique ID
  final String vehicleType; // Comfort or Business
  final String model;
  final int engineCapacity;
  final String registrationNumber;
  final String vehicleImageUrl;

  VehicleModel({
    required this.uid,
    required this.vehicleType,
    required this.model,
    required this.engineCapacity,
    required this.registrationNumber,
    required this.vehicleImageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'vehicleType': vehicleType,
      'model': model,
      'engineCapacity': engineCapacity,
      'registrationNumber': registrationNumber,
      'vehicleImageUrl': vehicleImageUrl,
    };
  }
}
