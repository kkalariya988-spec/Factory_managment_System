import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:factory_monitering/app/router/route_names.dart';
import 'package:factory_monitering/core/services/navigation_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> _showEditProfileDialog(
    BuildContext context, {
    required String uid,
    required String currentName,
    required String currentEmployeeId,
    required String currentPhone,
    required String currentDepartment,
    required String currentRole,
  }) async {
    final nameController = TextEditingController(text: currentName);
    final employeeIdController = TextEditingController(text: currentEmployeeId);
    final phoneController = TextEditingController(text: currentPhone);
    String selectedDepartment = currentDepartment.isNotEmpty ? currentDepartment : 'Manufacturing';
    String selectedRole = currentRole.isNotEmpty ? currentRole : 'Operator';

    final departments = [
      'Plant Operations',
      'Manufacturing',
      'Machining Line A',
      'Assembly',
      'Quality Control',
      'Maintenance',
      'Logistics',
      'Machine monitoring',
    ];

    final roles = [
      'Factory Admin / Plant Manager',
      'Production Supervisor',
      'Manager',
      'CNC Operator',
      'Operator',
      'Quality Inspector',
      'Technician',
    ];

    if (!departments.contains(selectedDepartment)) {
      departments.add(selectedDepartment);
    }
    if (!roles.contains(selectedRole)) {
      roles.add(selectedRole);
    }

    bool isSaving = false;

    await showDialog(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(
              'Edit Profile',
              style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: employeeIdController,
                    decoration: const InputDecoration(
                      labelText: 'Employee ID',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: selectedDepartment,
                    decoration: const InputDecoration(
                      labelText: 'Department',
                      prefixIcon: Icon(Icons.business_center_outlined),
                    ),
                    items: departments.map((dept) {
                      return DropdownMenuItem(value: dept, child: Text(dept, style: const TextStyle(fontSize: 13)));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setDialogState(() => selectedDepartment = val);
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'Role',
                      prefixIcon: Icon(Icons.workspace_premium_outlined),
                    ),
                    items: roles.map((role) {
                      return DropdownMenuItem(value: role, child: Text(role, style: const TextStyle(fontSize: 13)));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setDialogState(() => selectedRole = val);
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        setDialogState(() => isSaving = true);
                        try {
                          final newName = nameController.text.trim();
                          final newEmpId = employeeIdController.text.trim();
                          final newPhone = phoneController.text.trim();

                          final updateData = {
                            'name': newName.isNotEmpty ? newName : currentName,
                            'employeeId': newEmpId,
                            'employee_id': newEmpId,
                            'phone': newPhone,
                            'department': selectedDepartment,
                            'role': selectedRole,
                            'updated_at': FieldValue.serverTimestamp(),
                          };

                          await _firestore.collection('users').doc(uid).set(updateData, SetOptions(merge: true));

                          if (_auth.currentUser != null && newName.isNotEmpty) {
                            await _auth.currentUser!.updateDisplayName(newName);
                          }

                          if (context.mounted) {
                            Navigator.pop(dialogCtx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Profile updated successfully!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to update: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                ),
                child: isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Text('Save', style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _auth.authStateChanges(),
      builder: (context, authSnapshot) {
        final currentUser = authSnapshot.data ?? _auth.currentUser;

        if (currentUser == null) {
          // If no user is logged in via Firebase Auth, query fallback/first user or prompt login
          return _buildStaticFallbackView(context);
        }

        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: _firestore.collection('users').doc(currentUser.uid).snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
              return const Scaffold(
                backgroundColor: Colors.white,
                body: Center(
                  child: CircularProgressIndicator(color: Color(0xFF2563EB)),
                ),
              );
            }

            final data = snapshot.data?.data() ?? {};

            final String name = (data['name'] as String?)?.isNotEmpty == true
                ? data['name'] as String
                : (currentUser.displayName?.isNotEmpty == true
                    ? currentUser.displayName!
                    : (currentUser.email?.split('@').first ?? 'Factory User'));

            final String email = (data['email'] as String?)?.isNotEmpty == true
                ? data['email'] as String
                : (currentUser.email ?? 'No email');

            final String employeeId = (data['employeeId'] as String?) ??
                (data['employee_id'] as String?) ??
                'EMP-${currentUser.uid.substring(0, currentUser.uid.length >= 6 ? 6 : currentUser.uid.length).toUpperCase()}';

            final String phone = (data['phone'] as String?) ??
                (data['phoneNumber'] as String?) ??
                (currentUser.phoneNumber?.isNotEmpty == true ? currentUser.phoneNumber! : 'Not set');

            final String department = (data['department'] as String?)?.isNotEmpty == true
                ? data['department'] as String
                : 'Plant Operations';

            final String role = (data['role'] as String?)?.isNotEmpty == true
                ? data['role'] as String
                : 'Factory Admin / Manager';

            return _buildProfileContent(
              context: context,
              uid: currentUser.uid,
              name: name,
              email: email,
              employeeId: employeeId,
              phone: phone,
              department: department,
              role: role,
            );
          },
        );
      },
    );
  }

  Widget _buildStaticFallbackView(BuildContext context) {
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: _firestore.collection('users').limit(1).get(),
      builder: (context, snapshot) {
        final data = snapshot.hasData && snapshot.data!.docs.isNotEmpty
            ? snapshot.data!.docs.first.data()
            : null;

        final uid = snapshot.hasData && snapshot.data!.docs.isNotEmpty
            ? snapshot.data!.docs.first.id
            : 'USR-001';

        final String name = data?['name'] ?? 'Khush Dobariya';
        final String email = data?['email'] ?? 'khushdobariya003@gmail.com';
        final String employeeId = data?['employeeId'] ?? data?['employee_id'] ?? 'EMP-1001';
        final String phone = data?['phone'] ?? '+91 98765 43210';
        final String department = data?['department'] ?? 'Plant Operations';
        final String role = data?['role'] ?? 'Factory Admin / Plant Manager';

        return _buildProfileContent(
          context: context,
          uid: uid,
          name: name,
          email: email,
          employeeId: employeeId,
          phone: phone,
          department: department,
          role: role,
        );
      },
    );
  }

  Widget _buildProfileContent({
    required BuildContext context,
    required String uid,
    required String name,
    required String email,
    required String employeeId,
    required String phone,
    required String department,
    required String role,
  }) {
    // Generate clean initials for avatar
    final initials = name.trim().split(' ').where((s) => s.isNotEmpty).map((s) => s[0].toUpperCase()).take(2).join();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Profile',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note, color: Color(0xFF2563EB), size: 28),
            tooltip: 'Edit Profile',
            onPressed: () {
              _showEditProfileDialog(
                context,
                uid: uid,
                currentName: name,
                currentEmployeeId: employeeId,
                currentPhone: phone == 'Not set' ? '' : phone,
                currentDepartment: department,
                currentRole: role,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    // Top Profile Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC4D7FF),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 75,
                            height: 75,
                            decoration: const BoxDecoration(
                              color: Color(0xFF6DA5FF),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: initials.isNotEmpty
                                  ? Text(
                                      initials,
                                      style: GoogleFonts.inter(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF1E3A8A),
                                      ),
                                    )
                                  : const Icon(
                                      Icons.person,
                                      size: 45,
                                      color: Color(0xFF1E3A8A),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Name :',
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  name,
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Employee ID :',
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  employeeId,
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Divider
                    Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Info Cards
                    _buildInfoCard(
                      icon: Icons.email_outlined,
                      title: 'Email :',
                      subtitle: email,
                      backgroundColor: const Color(0xFFC2AFAF),
                      iconBackgroundColor: const Color(0xFFA18585),
                      iconColor: const Color(0xFF5A3C3C),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      icon: Icons.phone,
                      title: 'Phone :',
                      subtitle: phone,
                      backgroundColor: const Color(0xFFA1E3B3),
                      iconBackgroundColor: const Color(0xFF5ABF73),
                      iconColor: const Color(0xFF1E5B2C),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      icon: Icons.business_center_outlined,
                      title: 'Department :',
                      subtitle: department,
                      backgroundColor: const Color(0xFFF6A9D9),
                      iconBackgroundColor: const Color(0xFFE965B6),
                      iconColor: const Color(0xFF8B185D),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      icon: Icons.workspace_premium_outlined,
                      title: 'Role :',
                      subtitle: role,
                      backgroundColor: const Color(0xFFFBD79D),
                      iconBackgroundColor: const Color(0xFFF3B44B),
                      iconColor: const Color(0xFF905E11),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // Logout Button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    NavigationService.replaceWith(RouteNames.login);
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: Text(
                    'LOG OUT',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE51D1D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color backgroundColor,
    required Color iconBackgroundColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
