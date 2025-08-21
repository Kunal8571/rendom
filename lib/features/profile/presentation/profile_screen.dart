import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ProfileHeader(name: 'Rendom User', handle: '@rendom'),
          SizedBox(height: 16),
          ListTile(leading: Icon(Icons.info_outline), title: Text('Bio'), subtitle: Text('Fast. Secure. Fun.')),
          Divider(),
          ListTile(leading: Icon(Icons.color_lens_outlined), title: Text('Theme')),
          ListTile(leading: Icon(Icons.lock_outline), title: Text('Privacy')),
          ListTile(leading: Icon(Icons.notifications_outlined), title: Text('Notifications')),
        ],
      ),
    );
  }
}
