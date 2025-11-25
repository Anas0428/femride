import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get count of documents in a collection
  Future<int> getCollectionCount(String collectionName) async {
    QuerySnapshot snapshot = await _firestore.collection(collectionName).get();
    return snapshot
        .size; // This returns the number of documents in the collection
  }

  Future<Map<String, int>> fetchDriverRegistrations() async {
    // Get drivers data from Firestore
    QuerySnapshot snapshot = await _firestore.collection('drivers').get();

    Map<String, int> monthlyRegistrations = {};

    for (var doc in snapshot.docs) {
      Timestamp registrationTimestamp = doc[
          'registrationDate']; // Assuming registrationDate is a Timestamp field
      DateTime registrationDate = registrationTimestamp.toDate();
      String monthYear =
          DateFormat('MM-yyyy').format(registrationDate); // Format as 'MM-yyyy'

      // Group registrations by month and year
      if (monthlyRegistrations.containsKey(monthYear)) {
        monthlyRegistrations[monthYear] = monthlyRegistrations[monthYear]! + 1;
      } else {
        monthlyRegistrations[monthYear] = 1;
      }
    }

    return monthlyRegistrations;
  }
}
