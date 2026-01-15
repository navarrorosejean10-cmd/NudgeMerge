import 'package:flutter/material.dart';
import 'theme_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // We start with an empty ID to match the wireframe "Add Student ID"
  // When you click it, you can "connect" (add) a simulated ID.
  String _studentId = "";

  // Function to Edit/Add Student ID
  void _editStudentId() {
    TextEditingController idController = TextEditingController(text: _studentId);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Update Student ID"),
        content: TextField(
          controller: idController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: "Enter ID (e.g. 112332132)",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _studentId = idController.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  // Function to Simulate Password Change
  void _changePassword() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Change Password"),
        content: const Text("For security, we will send a password reset link to your email: jcvillena@student.nu.ph"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Reset link sent! Check your email.")),
              );
            },
            child: const Text("Send Link"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get Theme Colors
    final primaryColor = ThemeService().primaryColor;
    final isWhiteTheme = primaryColor == const Color(0xFFFFFFFF);

    // Fallback colors for White Theme visibility
    final cardColor = isWhiteTheme ? Colors.blue : primaryColor;
    final textColor = isWhiteTheme ? Colors.black : primaryColor;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "My Profile",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
                      ),
                      Text("Personal Information", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.notifications_outlined, color: textColor, size: 28),
                ],
              ),

              const SizedBox(height: 20),

              // 2. THE BIG COLORED CARD
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
                  decoration: BoxDecoration(
                    color: cardColor, // Dynamic Theme Color
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: cardColor.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card Internal Header
                        const Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.white, size: 22),
                            SizedBox(width: 8),
                            Text(
                                "Basic Information",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),

                        // --- FIELDS (Matching your image text exactly) ---

                        _buildInfoTile("Full Name", "Jazphel Zion Villena"),
                        const SizedBox(height: 15),

                        _buildInfoTile("Email Address", "jcvillena@student.nu.ph"),
                        const SizedBox(height: 15),

                        _buildInfoTile(
                            "Course",
                            "Bachelor of Computer Science\n- Specialization in Machine Learning"
                        ),
                        const SizedBox(height: 15),

                        _buildInfoTile(
                            "Department",
                            "School of Engineering,\nComputing, and Architecture"
                        ),
                        const SizedBox(height: 15),

                        // --- EDITABLE FIELDS ---

                        // Student ID (Clickable)
                        _buildActionTile(
                          label: "Student ID",
                          // If ID is empty, show "Add Student ID", else show the number
                          value: _studentId.isEmpty ? "Add Student ID" : _studentId,
                          isLink: _studentId.isEmpty,
                          onTap: _editStudentId,
                          linkColor: cardColor,
                        ),
                        const SizedBox(height: 15),

                        // Password (Clickable)
                        _buildActionTile(
                          label: "Password",
                          value: "Change Password",
                          isLink: true,
                          onTap: _changePassword,
                          linkColor: cardColor,
                        ),

                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for Static Information
  Widget _buildInfoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to top if multi-line
        children: [
          // Label (Left side)
          Text(
              label,
              style: TextStyle(color: Colors.grey[400], fontSize: 13, fontWeight: FontWeight.w500)
          ),

          const SizedBox(width: 10), // Spacing

          // Value (Right side)
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right, // Ensures multi-line text aligns right
              style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  height: 1.3 // Nice line spacing for multi-line text
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget for Clickable Actions (ID & Password)
  Widget _buildActionTile({
    required String label,
    required String value,
    required VoidCallback onTap,
    bool isLink = false,
    required Color linkColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
              label,
              style: TextStyle(color: Colors.grey[400], fontSize: 13, fontWeight: FontWeight.w500)
          ),
          GestureDetector(
            onTap: onTap,
            child: Text(
              value,
              style: TextStyle(
                color: isLink ? linkColor : Colors.black87,
                fontWeight: isLink ? FontWeight.bold : FontWeight.w500,
                fontSize: 14,
                decoration: isLink ? TextDecoration.underline : TextDecoration.none,
                decorationColor: linkColor, // Underline matches theme color
              ),
            ),
          ),
        ],
      ),
    );
  }
}