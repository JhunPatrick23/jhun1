import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController latestPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool _showLatestPassword = false;
  bool _showNewPassword = false;
  bool _showConfirmPassword = false;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = const Color(0xFFD2E3DD); // soft mint
    final fieldColor = const Color(0xFFB2D8C5); // light green
    final buttonColor = const Color(0xFF3B6B4B); // dark green
    final cancelColor = Colors.grey.shade600; // neutral gray

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Change Password',
          style: TextStyle(
            color: Color(0xFF3B6B4B),
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF3B6B4B)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 100, color: Color(0xFF3B6B4B)),
            const SizedBox(height: 20),
            const Text(
              "Enter your current and new password below.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontFamily: 'Poppins'),
            ),
            const SizedBox(height: 30),

            // Latest Password
            _buildPasswordField(
              controller: latestPasswordController,
              hint: 'Enter your latest password',
              icon: Icons.lock_outline,
              fieldColor: fieldColor,
              obscureText: !_showLatestPassword,
              showPassword: _showLatestPassword,
              onToggle: () {
                setState(() {
                  _showLatestPassword = !_showLatestPassword;
                });
              },
            ),
            const SizedBox(height: 16),

            // New Password
            _buildPasswordField(
              controller: newPasswordController,
              hint: 'Enter your new password',
              icon: Icons.lock_reset,
              fieldColor: fieldColor,
              obscureText: !_showNewPassword,
              showPassword: _showNewPassword,
              onToggle: () {
                setState(() {
                  _showNewPassword = !_showNewPassword;
                });
              },
            ),
            const SizedBox(height: 16),

            // Confirm Password
            _buildPasswordField(
              controller: confirmPasswordController,
              hint: 'Confirm your new password',
              icon: Icons.check_circle_outline,
              fieldColor: fieldColor,
              obscureText: !_showConfirmPassword,
              showPassword: _showConfirmPassword,
              onToggle: () {
                setState(() {
                  _showConfirmPassword = !_showConfirmPassword;
                });
              },
            ),
            const SizedBox(height: 40),

            // Buttons (Continue + Cancel)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Continue Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    onPressed: () {
                      String latest = latestPasswordController.text.trim();
                      String newPass = newPasswordController.text.trim();
                      String confirm = confirmPasswordController.text.trim();

                      if (latest.isEmpty ||
                          newPass.isEmpty ||
                          confirm.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill out all fields.'),
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                      } else if (newPass != confirm) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('New passwords do not match!'),
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Password successfully changed!'),
                            backgroundColor: Color(0xFF3B6B4B),
                          ),
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Cancel Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: cancelColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔒 Password TextField with "Show / Hide" text button
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color fieldColor,
    required bool obscureText,
    required bool showPassword,
    required VoidCallback onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(32),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(fontFamily: 'Poppins'),
          prefixIcon: Icon(icon, color: const Color(0xFF3B6B4B)),
          suffixIcon: TextButton(
            onPressed: onToggle,
            child: Text(
              showPassword ? "Hide" : "Show",
              style: const TextStyle(
                color: Color(0xFF3B6B4B),
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
