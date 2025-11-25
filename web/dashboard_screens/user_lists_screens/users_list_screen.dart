import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:femride/utils/constants/colors.dart';
import 'package:femride/web/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UsersListScreen extends StatefulWidget {
  static const String id = 'usermanagement';

  const UsersListScreen({super.key});

  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController searchController = TextEditingController();
  List<UserModel> allUsers = [];
  List<UserModel> filteredUsers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    setState(() {
      isLoading = true;
    });
    try {
      QuerySnapshot snapshot = await _firestore.collection('users').get();
      final users = snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
      setState(() {
        allUsers = users;
        filteredUsers = users;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar('Error', 'Failed to fetch users: $e');
    }
  }

  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredUsers = allUsers;
      } else {
        filteredUsers = allUsers.where((user) {
          final fullName = '${user.first} ${user.last}'.toLowerCase();
          final userId = user.id.toLowerCase();
          return fullName.contains(query.toLowerCase()) ||
              userId.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  Future<void> blockUser(String userId) async {
    await _firestore.collection('users').doc(userId).update({
      'blocked': 'true',
    });
    await _fetchUsers();
    Get.snackbar('Success', 'User blocked successfully');
  }

  Future<void> _addUser() async {
    final formKey = GlobalKey<FormState>();
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final emailController = TextEditingController();
    final dobController = TextEditingController();
    final imageController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New User'),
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
                      return 'Please enter first name';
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
                      return 'Please enter last name';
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
                      return 'Please enter email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: dobController,
                  decoration: const InputDecoration(
                    labelText: 'Date of Birth (YYYY-MM-DD)',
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
                    helperText: 'Optional - Enter image URL',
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
                  
                  // Check if user already exists
                  final existingUser = await _firestore
                      .collection('users')
                      .doc(email)
                      .get();
                  
                  if (existingUser.exists) {
                    Get.snackbar('Error', 'User with this email already exists');
                    return;
                  }

                  await _firestore.collection('users').doc(email).set({
                    'first': firstNameController.text.trim(),
                    'last': lastNameController.text.trim(),
                    'dob': dobController.text.trim().isEmpty
                        ? ''
                        : dobController.text.trim(),
                    'image': imageController.text.trim().isEmpty
                        ? ''
                        : imageController.text.trim(),
                    'rating': 0.0,
                    'ratingCount': 0,
                    'blocked': '',
                    'blocked_me': '',
                    'registrationDate': Timestamp.now(),
                  });

                  Navigator.pop(context);
                  await _fetchUsers();
                  Get.snackbar('Success', 'User added successfully!');
                } catch (e) {
                  Get.snackbar('Error', 'Failed to add user: $e');
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryColor,
            ),
            child: const Text('Add User'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchUsers,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              onChanged: _filterUsers,
              decoration: InputDecoration(
                labelText: 'Search Users',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredUsers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No users found',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          UserModel user = filteredUsers[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundImage: user.image.isNotEmpty
                                    ? NetworkImage(user.image)
                                    : null,
                                child: user.image.isEmpty
                                    ? Text(
                                        user.first.isNotEmpty
                                            ? user.first[0].toUpperCase()
                                            : 'U',
                                      )
                                    : null,
                              ),
                              title: Text('${user.first} ${user.last}'),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Email: ${user.id}'),
                                  Text(
                                    'Rating: ${user.rating.toStringAsFixed(1)} (${user.ratingCount} ratings)',
                                  ),
                                ],
                              ),
                              trailing: ElevatedButton(
                                onPressed: () => blockUser(user.id),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: user.blocked == 'true'
                                      ? Colors.grey
                                      : Colors.red,
                                ),
                                child: Text(
                                  user.blocked == 'true' ? 'Blocked' : 'Block',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addUser,
        backgroundColor: AppColors.secondaryColor,
        icon: const Icon(Icons.person_add),
        label: const Text('Add User'),
      ),
    );
  }
}
