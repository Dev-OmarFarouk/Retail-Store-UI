import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        Text("Profile", style: TextStyle(color: Color(0xffFF5E00), fontSize: 24, fontWeight: FontWeight.w400)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          const ListTile(
            leading: Icon(Icons.person, color: Color(0xFF804F1E)),
            title: Text("Edit Profile", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFF804F1E)),
          ),
          const ListTile(
            leading: Icon(Icons.key, color: Color(0xFF804F1E)),
            title: Text("Change Password", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFF804F1E)),
          ),
          const ListTile(
            leading: Icon(Icons.credit_card, color: Color(0xFF804F1E)),
            title: Text("My Cards", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFF804F1E)),
          ),

          const SizedBox(height: 16),
          const Text(
            "App Settings",
            style: TextStyle(
              color: Color(0xffFF5E00),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          ListTile(
            leading: const Icon(Icons.notifications, color: Color(0xFF804F1E)),
            title: const Text("Notifications", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Switch(
              activeColor: Color(0xffFF5E00),
              value: true,
              onChanged: (value) {
            },
            ),
          ),

          ListTile(
            leading: const Icon(Icons.language, color: Color(0xFF804F1E)),
            title: const Text("Language", style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text("English", style: TextStyle(color: Colors.grey, fontSize: 16)),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, color: Color(0xFF804F1E)),
              ],
            ),
          ),

          const ListTile(
            leading: Icon(Icons.logout, color: Color(0xFF804F1E)),
            title: Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
