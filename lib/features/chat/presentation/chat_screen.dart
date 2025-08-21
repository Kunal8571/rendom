import 'package:flutter/material.dart';
import '../../../router.dart';
import 'package:rendom/features/chat/presentation/chat_tile.dart'; // ✅ correct


class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  List<Map<String, dynamic>> _mockChats(String meEmail) => [
        {
          'name': 'Ava Stone',
          'last': 'Let’s ship v1 tonight!',
          'time': '09:41',
          'unread': 3
        },
        {'name': 'Dev Squad', 'last': 'Review PR #342', 'time': '08:10', 'unread': 0},
        {'name': 'Mark Z', 'last': 'Lunch?', 'time': 'Yesterday', 'unread': 1},
        {'name': 'Mom', 'last': 'Love you ❤️', 'time': 'Mon', 'unread': 0},
      ];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
    final meEmail = args['me'] as String? ?? 'me@rendom.app';
    final data = _mockChats(meEmail);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.stories),
              icon: const Icon(Icons.camera_alt_outlined)),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: data.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final c = data[i];
          return ChatTile(
            name: c['name'],
            lastMessage: c['last'],
            time: c['time'],
            unreadCount: c['unread'],
            onTap: () {
              // 🔜 Navigate to message thread screen (next step)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Open chat with ${c['name']}')),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, // 🔜 New chat bottom sheet
        child: const Icon(Icons.chat_bubble_outline),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                title: Text(meEmail, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: const Text('Online', style: TextStyle(color: Colors.greenAccent)),
                leading: const CircleAvatar(child: Icon(Icons.person)),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Profile'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
              ),
              ListTile(
                leading: const Icon(Icons.call_outlined),
                title: const Text('Calls'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.calls),
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.auth),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
