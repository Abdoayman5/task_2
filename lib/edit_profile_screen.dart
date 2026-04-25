import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final bool isDarkMode;

  const EditProfilePage({super.key, this.isDarkMode = false});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    final Color textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final Color inputBorderColor = widget.isDarkMode ? Colors.white24 : Colors.black26;
    final Color hintColor = widget.isDarkMode ? Colors.white38 : Colors.black38;
    final Color iconColor = widget.isDarkMode ? Colors.white54 : Colors.black45;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar with back button
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back, color: textColor),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40), // balance the back button
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Avatar with camera icon
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 52,
                      backgroundColor: Color(0xFFD4C5F9),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5E4B8B),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 16,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Full Name Field
              _buildInputField(
                controller: _nameController,
                hint: 'Full Name',
                icon: Icons.person_outline,
                iconColor: iconColor,
                hintColor: hintColor,
                borderColor: inputBorderColor,
                textColor: textColor,
              ),

              const SizedBox(height: 14),

              // Email Field
              _buildInputField(
                controller: _emailController,
                hint: 'E-Mail',
                icon: Icons.email_outlined,
                iconColor: iconColor,
                hintColor: hintColor,
                borderColor: inputBorderColor,
                textColor: textColor,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 14),

              // Phone Field
              _buildInputField(
                controller: _phoneController,
                hint: 'Phone No',
                icon: Icons.phone_outlined,
                iconColor: iconColor,
                hintColor: hintColor,
                borderColor: inputBorderColor,
                textColor: textColor,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 14),

              // Password Field
              _buildInputField(
                controller: _passwordController,
                hint: 'Password',
                icon: Icons.fingerprint,
                iconColor: iconColor,
                hintColor: hintColor,
                borderColor: inputBorderColor,
                textColor: textColor,
                obscureText: true,
              ),

              const SizedBox(height: 28),

              // Edit Profile Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle save logic here
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile updated!')),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5E4B8B),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Edit Profile',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Footer: Joined date + Delete
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Joined 25 April 2026',
                    style: TextStyle(
                      color: hintColor,
                      fontSize: 13,
                    ),
                  ),
                  GestureDetector(
                    onTap: _showDeleteConfirmation,
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color iconColor,
    required Color hintColor,
    required Color borderColor,
    required Color textColor,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: hintColor),
          prefixIcon: Icon(icon, color: iconColor, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
