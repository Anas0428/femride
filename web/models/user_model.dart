class UserModel {
  final String id;
  final String image;
  final String first;
  final String last;
  final String dob;
  final double rating;
  final int ratingCount;
  final String blockedMe;
  final String blocked;

  UserModel({
    required this.id,
    required this.image,
    required this.first,
    required this.last,
    required this.dob,
    required this.rating,
    required this.ratingCount,
    required this.blockedMe,
    required this.blocked,
  });

  // Factory constructor to create a UserModel from Firestore data
  factory UserModel.fromMap(String id, Map<String, dynamic> data) {
    return UserModel(
      id: id,
      image: _getImage(data['image']),
      first: data['first'] ?? '',
      last: data['last'] ?? '',
      dob: data['dob'] ?? '',
      rating: data['rating']?.toDouble() ?? 0.0,
      ratingCount: data['ratingCount']?.toInt() ?? 0,
      blockedMe: data['blockedMe'] ?? '',
      blocked: data['blocked'] ?? '',
    );
  }

  // Handling case where image might be a list or string
  static String _getImage(dynamic imageData) {
    if (imageData is List) {
      return imageData.isNotEmpty ? imageData[0] : '';
    } else if (imageData is String) {
      return imageData;
    } else {
      return '';
    }
  }
}
