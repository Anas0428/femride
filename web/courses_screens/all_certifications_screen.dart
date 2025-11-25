import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/courses_screens/addcourses/course_controller.dart';
import 'package:femride/web/courses_screens/addcourses/course_model.dart';
import 'package:femride/web/models/driver_model.dart';
import 'package:femride/web/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class CertificationsScreen extends StatefulWidget {
  static const String id = 'certifications';

  const CertificationsScreen({super.key});

  @override
  State<CertificationsScreen> createState() => _CertificationsScreenState();
}

class _CertificationsScreenState extends State<CertificationsScreen> {
  final DrivingCourseController _courseController =
      Get.put(DrivingCourseController());
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Form selections
  UserModel? selectedUser;
  DrivingCourse? selectedCourse;
  DriverModel? selectedDriver;
  final TextEditingController searchController = TextEditingController();

  // Data lists
  List<UserModel> allUsers = [];
  List<UserModel> filteredUsers = [];
  List<DrivingCourse> courses = [];
  List<DriverModel> drivers = [];
  bool isLoading = false;
  bool isGenerating = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Load users
      final usersSnapshot = await _firestore.collection('users').get();
      allUsers = usersSnapshot.docs.map((doc) {
        return UserModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
      filteredUsers = allUsers;

      // Load courses
      await _courseController.fetchCourses();
      courses = _courseController.courses;

      // Load drivers
      final driversSnapshot = await _firestore.collection('drivers').get();
      drivers = driversSnapshot.docs.map((doc) {
        return DriverModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar('Error', 'Failed to load data: $e');
    }
  }

  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredUsers = allUsers;
      } else {
        filteredUsers = allUsers.where((user) {
          final fullName = '${user.first} ${user.last}'.toLowerCase();
          final email = user.id.toLowerCase();
          return fullName.contains(query.toLowerCase()) ||
              email.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void _onCourseSelected(DrivingCourse? course) {
    setState(() {
      selectedCourse = course;
    });
  }

  Future<void> _generateAndDownloadCertificate() async {
    if (selectedUser == null) {
      Get.snackbar('Error', 'Please select a user');
      return;
    }

    if (selectedCourse == null) {
      Get.snackbar('Error', 'Please select a course');
      return;
    }

    if (selectedDriver == null) {
      Get.snackbar('Error', 'Please select a driver/instructor');
      return;
    }

    setState(() {
      isGenerating = true;
    });

    try {
      final pdf = await _createCertificatePDF();
      await _saveAndSharePDF(pdf);
      
      Get.snackbar('Success', 'Certificate generated successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to generate certificate: $e');
    } finally {
      setState(() {
        isGenerating = false;
      });
    }
  }

  Future<pw.Document> _createCertificatePDF() async {
    final pdf = pw.Document();
    final now = DateTime.now();
    final dateFormat = DateFormat('MMMM dd, yyyy');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // Header with decorative border
              pw.Container(
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.blue900, width: 3),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      'CERTIFICATE OF COMPLETION',
                      style: pw.TextStyle(
                        fontSize: 32,
                        fontWeight: pw.FontWeight.bold,
                        letterSpacing: 3,
                        color: PdfColors.blue900,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                    pw.SizedBox(height: 10),
                    pw.Text(
                      'FEMRIDE ORGANIZATION',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        letterSpacing: 2,
                        color: PdfColors.grey700,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),
              
              // Certificate text
              pw.Text(
                'This is to certify that',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontStyle: pw.FontStyle.italic,
                ),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 15),

              // User name (highlighted)
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: pw.BoxDecoration(
                  color: PdfColors.blue50,
                  border: pw.Border.all(color: PdfColors.blue300, width: 2),
                ),
                child: pw.Text(
                  '${selectedUser!.first} ${selectedUser!.last}',
                  style: pw.TextStyle(
                    fontSize: 26,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.blue900,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.SizedBox(height: 20),

              // Course completion text
              pw.Text(
                'has successfully completed the',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontStyle: pw.FontStyle.italic,
                ),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 15),

              // Course name (highlighted)
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: pw.BoxDecoration(
                  color: PdfColors.green50,
                  border: pw.Border.all(color: PdfColors.green700, width: 2),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      selectedCourse!.title,
                      style: pw.TextStyle(
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.green900,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      'Category: ${selectedCourse!.category}',
                      style: pw.TextStyle(
                        fontSize: 12,
                        color: PdfColors.green700,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // Course details box
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey700, width: 1.5),
                  borderRadius: pw.BorderRadius.circular(5),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Course Details:',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.grey800,
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('Duration:', style: pw.TextStyle(fontSize: 13)),
                        pw.Text(
                          selectedCourse!.duration,
                          style: pw.TextStyle(
                            fontSize: 13,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('Category:', style: pw.TextStyle(fontSize: 13)),
                        pw.Text(
                          selectedCourse!.category,
                          style: pw.TextStyle(
                            fontSize: 13,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // Driver/Instructor section (highlighted)
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  color: PdfColors.amber50,
                  border: pw.Border.all(color: PdfColors.amber700, width: 2),
                  borderRadius: pw.BorderRadius.circular(5),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      'Instructor/Driver:',
                      style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.amber900,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      '${selectedDriver!.first} ${selectedDriver!.last}',
                      style: pw.TextStyle(
                        fontSize: 18,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.amber900,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                    if (selectedDriver!.email.isNotEmpty) ...[
                      pw.SizedBox(height: 3),
                      pw.Text(
                        selectedDriver!.email,
                        style: pw.TextStyle(
                          fontSize: 11,
                          color: PdfColors.amber700,
                        ),
                        textAlign: pw.TextAlign.center,
                      ),
                    ],
                    if (selectedDriver!.driverLicenseNumber.isNotEmpty) ...[
                      pw.SizedBox(height: 3),
                      pw.Text(
                        'License: ${selectedDriver!.driverLicenseNumber}',
                        style: pw.TextStyle(
                          fontSize: 10,
                          color: PdfColors.amber700,
                        ),
                        textAlign: pw.TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
              pw.SizedBox(height: 30),

              // Date
              pw.Text(
                'Issued on ${dateFormat.format(now)}',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontStyle: pw.FontStyle.italic,
                ),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 40),

              // Signature section
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                children: [
                  pw.Column(
                    children: [
                      pw.Divider(),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        '${selectedDriver!.first} ${selectedDriver!.last}',
                        style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        'Instructor/Driver',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontStyle: pw.FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Divider(),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        'FEMRIDE Organization',
                        style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        'Authorized Signatory',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontStyle: pw.FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 20),

              // Footer
              pw.Text(
                'This certificate is issued by FEMRIDE Organization',
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey700,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  Future<void> _saveAndSharePDF(pw.Document pdf) async {
    final bytes = await pdf.save();
    
    // Use printing package to share/print
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => bytes,
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate Certificate'),
        backgroundColor: AppColors.appThemeColor,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header
                      Card(
                        color: AppColors.appThemeColor.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Icon(
                                Icons.verified,
                                size: 48,
                                color: AppColors.appThemeColor,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Certificate Generation',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.appThemeColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Generate and download certificates for completed courses',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // User Selection (Searchable Dropdown)
                      _buildSearchableUserDropdown(),
                      const SizedBox(height: 16),

                      // Course Selection
                      _buildCourseDropdown(),
                      const SizedBox(height: 16),

                      // Driver/Instructor Selection
                      _buildDriverDropdown(),
                      const SizedBox(height: 24),

                      // Generate Button
                      isGenerating
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton.icon(
                              onPressed: _generateAndDownloadCertificate,
                              icon: const Icon(Icons.picture_as_pdf),
                              label: const Text('Generate & Download Certificate'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.secondaryColor,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildSearchableUserDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select User *',
          style: TextStyle(
            fontSize: 14,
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
          child: Column(
            children: [
              // Search field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Search users by name or email...',
                    prefixIcon: const Icon(Icons.search),
                    border: InputBorder.none,
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              searchController.clear();
                              _filterUsers('');
                            },
                          )
                        : null,
                  ),
                  onChanged: _filterUsers,
                ),
              ),
              // Dropdown
              DropdownButtonFormField<UserModel>(
                value: selectedUser,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                hint: const Text('Select a user'),
                items: filteredUsers.map((UserModel user) {
                  return DropdownMenuItem<UserModel>(
                    value: user,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${user.first} ${user.last}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          user.id,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (UserModel? user) {
                  setState(() {
                    selectedUser = user;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCourseDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Completed Course *',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<DrivingCourse>(
          value: selectedCourse,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.school),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          hint: const Text('Select the course that was completed'),
          items: courses.map((DrivingCourse course) {
            return DropdownMenuItem<DrivingCourse>(
              value: course,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    course.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${course.category} - ${course.duration}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: _onCourseSelected,
        ),
      ],
    );
  }

  Widget _buildDriverDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Driver/Instructor *',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<DriverModel>(
          value: selectedDriver,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person_outline),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          hint: const Text('Select the driver/instructor who taught the course'),
          items: drivers.map((DriverModel driver) {
            return DropdownMenuItem<DriverModel>(
              value: driver,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${driver.first} ${driver.last}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (driver.email.isNotEmpty)
                    Text(
                      driver.email,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  if (driver.driverLicenseNumber.isNotEmpty)
                    Text(
                      'License: ${driver.driverLicenseNumber}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
          onChanged: (DriverModel? driver) {
            setState(() {
              selectedDriver = driver;
            });
          },
        ),
      ],
    );
  }
}
