import 'package:flutter/material.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calls = [
      {'name': 'Ava Stone', 'type': 'Video', 'time': 'Today 09:30'},
      {'name': 'Dev Squad', 'type': 'Voice', 'time': 'Yesterday 18:21'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Calls')),
      body: ListView.separated(
        itemCount: calls.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final c = calls[i];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(c['name']!),
            subtitle: Text('${c['type']} • ${c['time']}'),
            trailing: Icon(
              c['type'] == 'Video' ? Icons.videocam_outlined : Icons.call_outlined,
            ),
            onTap: () {},
          );
        },
      ),
    );
  }
}
