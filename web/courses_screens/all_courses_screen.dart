import 'package:femride/web/courses_screens/addcourses/course_controller.dart';
import 'package:femride/web/courses_screens/addcourses/course_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AllCoursesScreen extends StatefulWidget {
  static const String id = 'allcourses';

  const AllCoursesScreen({super.key});

  @override
  State<AllCoursesScreen> createState() => _AllCoursesScreenState();
}

class _AllCoursesScreenState extends State<AllCoursesScreen> {
  final DrivingCourseController _controller =
      Get.put(DrivingCourseController());

  @override
  void initState() {
    super.initState();
    // Refresh courses when screen is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Courses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _controller.fetchCourses();
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Obx(() {
        if (_controller.courses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.school_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No courses available',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Add a new course to get started',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _controller.courses.length,
          itemBuilder: (context, index) {
            var course = _controller.courses[index];
            return _buildCourseCard(course);
          },
        );
      }),
    );
  }

  Widget _buildCourseCard(DrivingCourse course) {
    final statusColor = _getStatusColor(course.status);
    final statusBgColor = _getStatusBgColor(course.status);

            return Card(
              elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        initiallyExpanded: false,
        leading: CircleAvatar(
          backgroundColor: statusBgColor,
          child: Icon(
            _getStatusIcon(course.status),
            color: statusColor,
            size: 24,
          ),
        ),
        title: Text(
                      course.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.person, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  course.instructorName,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.category, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  course.category,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                course.status,
                style: TextStyle(
                  fontSize: 11,
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        trailing: Text(
          '\$${course.price}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        children: [
                  Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Full Description
                _buildDetailRow(
                  icon: Icons.description,
                  label: 'Description',
                  value: course.description,
                ),
                const SizedBox(height: 12),

                // Course Details Grid
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailCard(
                        icon: Icons.access_time,
                        label: 'Duration',
                        value: course.duration,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDetailCard(
                        icon: Icons.attach_money,
                        label: 'Price',
                        value: '\$${course.price}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _buildDetailCard(
                        icon: Icons.calendar_today,
                        label: 'Created',
                        value: DateFormat('MMM dd, yyyy').format(course.createdAt),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDetailCard(
                        icon: Icons.category,
                        label: 'Category',
                        value: course.category,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Action Buttons
                _buildActionButtons(course),
              ],
                    ),
                  ),
                ],
              ),
            );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(DrivingCourse course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        const SizedBox(height: 8),
        Text(
          'Course Actions',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // Toggle Active/Inactive
            if (course.status != 'Terminated' && course.status != 'Completed')
              ElevatedButton.icon(
                onPressed: () {
                  _controller.toggleActiveStatus(course.id!, course.status);
                },
                icon: Icon(
                  course.status == 'Active' ? Icons.pause : Icons.play_arrow,
                ),
                label: Text(course.status == 'Active' ? 'Deactivate' : 'Activate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: course.status == 'Active'
                      ? Colors.orange
                      : Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),

            // Mark as Completed
            if (course.status != 'Terminated' && course.status != 'Completed')
              ElevatedButton.icon(
                onPressed: () {
                  _showConfirmDialog(
                    title: 'Mark as Completed',
                    message: 'Are you sure you want to mark "${course.title}" as completed?',
                    onConfirm: () {
                      _controller.markAsCompleted(course.id!);
                    },
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Mark Completed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),

            // Terminate Course
            if (course.status != 'Terminated')
              ElevatedButton.icon(
                onPressed: () {
                  _showConfirmDialog(
                    title: 'Terminate Course',
                    message:
                        'Are you sure you want to terminate "${course.title}"? This action cannot be undone.',
                    onConfirm: () {
                      _controller.terminateCourse(course.id!);
                    },
                    isDestructive: true,
                  );
                },
                icon: const Icon(Icons.cancel),
                label: const Text('Terminate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),

            // Reactivate if terminated
            if (course.status == 'Terminated')
              ElevatedButton.icon(
                onPressed: () {
                  _controller.updateCourseStatus(course.id!, 'Active');
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reactivate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),

            // Delete Course
            ElevatedButton.icon(
              onPressed: () {
                _showConfirmDialog(
                  title: 'Delete Course',
                  message:
                      'Are you sure you want to delete "${course.title}"? This action cannot be undone and all course data will be permanently removed.',
                  onConfirm: () {
                    _controller.deleteCourse(course.id!);
                  },
                  isDestructive: true,
                );
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete Course'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700],
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showConfirmDialog({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    bool isDestructive = false,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                onConfirm();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isDestructive ? Colors.red : Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.green;
      case 'inactive':
        return Colors.orange;
      case 'completed':
        return Colors.blue;
      case 'terminated':
        return Colors.red;
      case 'coming soon':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.green[50]!;
      case 'inactive':
        return Colors.orange[50]!;
      case 'completed':
        return Colors.blue[50]!;
      case 'terminated':
        return Colors.red[50]!;
      case 'coming soon':
        return Colors.purple[50]!;
      default:
        return Colors.grey[50]!;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Icons.check_circle;
      case 'inactive':
        return Icons.pause_circle;
      case 'completed':
        return Icons.verified;
      case 'terminated':
        return Icons.cancel;
      case 'coming soon':
        return Icons.schedule;
      default:
        return Icons.info;
    }
  }
}
