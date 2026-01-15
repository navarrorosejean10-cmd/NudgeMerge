import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _courseController = TextEditingController();
  final _deptController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  bool _isAgreed = false;
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF64B5F6), Color(0xFF1976D2)],
              ),
            ),
          ),

          // 2. HEADER
          ClipPath(
            clipper: HeaderCurveClipper(),
            child: Container(
              height: 280, // Slightly shorter header for signup
              color: Colors.white,
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(15)),
                    child: const Icon(Icons.description_outlined, size: 40, color: Colors.white),
                  ),
                  const Text("NUdge", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1976D2))),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),

          // 3. FORM
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.blue),
                    onPressed: () => Navigator.pop(context),
                  ),

                  const SizedBox(height: 180), // Push down below header

                  _buildLabel("Full Name"),
                  _buildTextField(_nameController),

                  _buildLabel("Email Address"),
                  _buildTextField(_emailController),

                  _buildLabel("Course"),
                  _buildTextField(_courseController),

                  _buildLabel("Department"),
                  _buildTextField(_deptController),

                  _buildLabel("Password"),
                  _buildTextField(_passController, isPassword: true, isVisible: _isPasswordVisible, onToggle: () {
                    setState(() => _isPasswordVisible = !_isPasswordVisible);
                  }),

                  _buildLabel("Confirm Password"),
                  _buildTextField(_confirmPassController, isPassword: true, isVisible: _isConfirmVisible, onToggle: () {
                    setState(() => _isConfirmVisible = !_isConfirmVisible);
                  }),

                  const SizedBox(height: 20),

                  // Create Account Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle Sign Up Logic
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.3),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        side: const BorderSide(color: Colors.white54),
                      ),
                      child: const Text("Create Account", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),

                  // Terms Checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: _isAgreed,
                        onChanged: (val) => setState(() => _isAgreed = val!),
                        fillColor: WidgetStateProperty.all(Colors.white),
                        checkColor: Colors.blue,
                      ),
                      const Expanded(
                        child: Text(
                          "Terms and Conditions, User Agreement, and Data Privacy Policy",
                          style: TextStyle(color: Colors.white, fontSize: 10, decoration: TextDecoration.underline),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Center(child: Text("© 2025 NU Dasmariñas Student Government", style: TextStyle(color: Colors.white54, fontSize: 10))),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 5, top: 10),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildTextField(TextEditingController controller, {bool isPassword = false, bool isVisible = false, VoidCallback? onToggle}) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? !isVisible : false,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), // Adjusted alignment
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey, size: 20),
            onPressed: onToggle,
          )
              : null,
        ),
      ),
    );
  }
}

class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 60);
    var controlPoint = Offset(size.width / 2, size.height + 40);
    var endPoint = Offset(size.width, size.height - 60);
    path.quadraticBezierTo(controlPoint.dx, controlPoint.dy, endPoint.dx, endPoint.dy);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}