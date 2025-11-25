import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/web/courses_screens/addcourses/course_model.dart';
import 'package:get/get.dart';

class DrivingCourseController extends GetxController {
  var courses = <DrivingCourse>[].obs;

  // Method to add a new driving course
  Future<void> addDrivingCourse(DrivingCourse course) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('driving_courses').add(course.toMap());
      // Refresh the courses list after adding
      await fetchCourses();
      Get.snackbar('Success', 'Course added successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add driving course: $e');
    }
  }

  Future<void> fetchCourses() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      QuerySnapshot snapshot =
          await firestore.collection('driving_courses').get();
      courses.clear();

      for (var doc in snapshot.docs) {
        try {
          var course = DrivingCourse.fromMap(
            doc.data() as Map<String, dynamic>,
            doc.id,
          );
          courses.add(course);
        } catch (e) {
          // Skip invalid course documents
          continue;
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch courses: $e');
    }
  }

  // Update course status
  Future<void> updateCourseStatus(String courseId, String newStatus) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore
          .collection('driving_courses')
          .doc(courseId)
          .update({'status': newStatus});
      
      // Update local list
      final index = courses.indexWhere((course) => course.id == courseId);
      if (index != -1) {
        courses[index] = courses[index].copyWith(status: newStatus);
      }
      
      Get.snackbar('Success', 'Course status updated to $newStatus');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update course status: $e');
    }
  }

  // Terminate course (set status to Terminated)
  Future<void> terminateCourse(String courseId) async {
    await updateCourseStatus(courseId, 'Terminated');
  }

  // Mark course as completed
  Future<void> markAsCompleted(String courseId) async {
    await updateCourseStatus(courseId, 'Completed');
  }

  // Toggle active/inactive
  Future<void> toggleActiveStatus(String courseId, String currentStatus) async {
    final newStatus = currentStatus == 'Active' ? 'Inactive' : 'Active';
    await updateCourseStatus(courseId, newStatus);
  }

  // Delete course
  Future<void> deleteCourse(String courseId) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore
          .collection('driving_courses')
          .doc(courseId)
          .delete();
      
      // Remove from local list
      courses.removeWhere((course) => course.id == courseId);
      
      Get.snackbar('Success', 'Course deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete course: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchCourses();
  }
}
