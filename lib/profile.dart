import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isDarkMode = true;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor = _isDarkMode ? Colors.black : Colors.white;
    final Color textColor = _isDarkMode ? Colors.white : Colors.black;
    final Color subtitleColor = _isDarkMode ? Colors.white70 : Colors.black54;
    final Color iconBgColor = _isDarkMode ? const Color(0xFF2A2A2A) : const Color(0xFFF5F5F5);
    final Color dividerColor = _isDarkMode ? Colors.white12 : Colors.black12;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 40),
                  Text(
                    'Profile',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                      color: textColor,
                    ),
                    onPressed: _toggleTheme,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),


            CircleAvatar(
              radius: 55,
              backgroundColor: const Color(0xFF7B5EA7),
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=1'),
            ),

            const SizedBox(height: 16),


            Text(
              'Abdelrahman Ayman',
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),


            Text(
              'abdoaymann46@gmail.com',
              style: TextStyle(
                color: subtitleColor,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 24),

            // Edit Profile Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfilePage(isDarkMode: _isDarkMode),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5E4B8B),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Edit Profile',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),

            const SizedBox(height: 32),
            Divider(color: dividerColor, thickness: 1),

            // Menu Items - Group 1
            _buildMenuItem(
              icon: Icons.settings,
              label: 'Settings',
              textColor: textColor,
              iconBgColor: iconBgColor,
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.receipt_long,
              label: 'Billing Details',
              textColor: textColor,
              iconBgColor: iconBgColor,
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.manage_accounts,
              label: 'User Management',
              textColor: textColor,
              iconBgColor: iconBgColor,
              onTap: () {},
            ),

            Divider(color: dividerColor, thickness: 1),

            // Menu Items - Group 2
            _buildMenuItem(
              icon: Icons.info_outline,
              label: 'Information',
              textColor: textColor,
              iconBgColor: iconBgColor,
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.logout,
              label: 'Logout',
              textColor: Colors.red,
              iconBgColor: iconBgColor,
              onTap: () {},
              isLogout: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color textColor,
    required Color iconBgColor,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isLogout ? iconBgColor : const Color(0xFF5E4B8B),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isLogout ? Colors.red : Colors.black,
          size: 20,
        ),
      ),
      title: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      trailing: isLogout
          ? null
          : Icon(Icons.chevron_right, color: textColor.withOpacity(0.5)),
      onTap: onTap,
    );
  }
}
