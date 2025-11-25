import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/courses_screens/addcourses/course_controller.dart';
import 'package:femride/widgets/my_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'course_model.dart';

class AddCourseScreen extends StatefulWidget {
  static const String id = 'addCourses';

  const AddCourseScreen({super.key});

  @override
  State<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends State<AddCourseScreen> {
  final DrivingCourseController _controller =
      Get.put(DrivingCourseController());

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController instructorNameController =
      TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  bool isSaving = false;

  // Dropdown values
  String? selectedCategory;
  String? selectedStatus;
  double priceValue = 0.0;

  final List<String> categories = [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Defensive Driving',
    'Commercial',
    'Motorcycle',
  ];

  final List<String> statuses = [
    'Active',
    'Inactive',
    'Coming Soon',
  ];

  @override
  void initState() {
    super.initState();
    priceController.text = '0';
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    instructorNameController.dispose();
    durationController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Driving Course'),
        backgroundColor: AppColors.appThemeColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Course Title
                _buildTextField(
                  controller: titleController,
                  label: 'Course Title',
                  icon: Icons.title,
                  isRequired: true,
                ),
                const SizedBox(height: 16),

                // Course Description
                _buildTextField(
                  controller: descriptionController,
                  label: 'Course Description',
                  icon: Icons.description,
                  maxLines: 4,
                  isRequired: true,
                ),
                const SizedBox(height: 16),

                // Instructor Name
                _buildTextField(
                  controller: instructorNameController,
                  label: 'Instructor Name',
                  icon: Icons.person,
                  isRequired: true,
                ),
                const SizedBox(height: 16),

                // Duration and Price Row
                if (isMobile)
                  Column(
                    children: [
                      _buildTextField(
                        controller: durationController,
                        label: 'Duration (e.g., 4 weeks)',
                        icon: Icons.access_time,
                        keyboardType: TextInputType.text,
                        isRequired: true,
                      ),
                      const SizedBox(height: 16),
                      _buildPriceField(),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: durationController,
                          label: 'Duration (e.g., 4 weeks)',
                          icon: Icons.access_time,
                          keyboardType: TextInputType.text,
                          isRequired: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(child: _buildPriceField()),
                    ],
                  ),
                const SizedBox(height: 16),

                // Category and Status Row
                if (isMobile)
                  Column(
                    children: [
                      _buildCategoryDropdown(),
                      const SizedBox(height: 16),
                      _buildStatusDropdown(),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(child: _buildCategoryDropdown()),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatusDropdown()),
                    ],
                  ),
                const SizedBox(height: 24),

                // Submit Button
                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    IconData? icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    bool isRequired = false,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label + (isRequired ? ' *' : ''),
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  Widget _buildPriceField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price *',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  setState(() {
                    priceValue = (priceValue - 1).clamp(0, double.infinity);
                    priceController.text = priceValue.toStringAsFixed(2);
                  });
                },
              ),
              Expanded(
                child: TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    hintText: '0.00',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onChanged: (value) {
                    priceValue = double.tryParse(value) ?? 0.0;
                  },
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  setState(() {
                    priceValue = priceValue + 1;
                    priceController.text = priceValue.toStringAsFixed(2);
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category *',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedCategory,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.category),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          hint: const Text('Select Category'),
          items: categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedCategory = newValue;
            });
          },
        ),
      ],
    );
  }

  Widget _buildStatusDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status *',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedStatus,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.info),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          hint: const Text('Select Status'),
          items: statuses.map((String status) {
            return DropdownMenuItem<String>(
              value: status,
              child: Text(status),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedStatus = newValue;
            });
          },
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return isSaving
        ? const Center(child: CircularProgressIndicator())
        : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _submitCourse,
            child: textWidget(
              text: 'Submit Course',
              color: AppColors.whiteColor,
            ),
          );
  }

  Future<void> _submitCourse() async {
    // Validation
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        instructorNameController.text.isEmpty ||
        durationController.text.isEmpty ||
        priceController.text.isEmpty ||
        selectedCategory == null ||
        selectedStatus == null) {
      Get.snackbar(
        'Error',
        'Please fill in all required fields.',
        backgroundColor: AppColors.appThemeColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      // Create course object
      var course = DrivingCourse(
        title: titleController.text,
        description: descriptionController.text,
        instructorName: instructorNameController.text,
        duration: durationController.text,
        price: priceController.text,
        category: selectedCategory!,
        createdAt: DateTime.now(),
        status: selectedStatus!,
      );

      // Add course to Firestore
      await _controller.addDrivingCourse(course);

      // Clear form
      _clearForm();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add course: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() {
        isSaving = false;
      });
    }
  }

  void _clearForm() {
    titleController.clear();
    descriptionController.clear();
    instructorNameController.clear();
    durationController.clear();
    priceController.clear();
    priceValue = 0.0;
    priceController.text = '0';
    setState(() {
      selectedCategory = null;
      selectedStatus = null;
    });
  }
}
