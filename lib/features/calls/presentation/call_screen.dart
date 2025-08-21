import 'package:flutter/material.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  int _currentCallTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calls'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_call_rounded),
            onPressed: () {
              // Start new call
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCallTabs(),
          Expanded(
            child: IndexedStack(
              index: _currentCallTab,
              children: const [
                RecentCallsTab(),
                ContactsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCallTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: _CallTabButton(
              text: 'Recent',
              isActive: _currentCallTab == 0,
              onTap: () => setState(() => _currentCallTab = 0),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _CallTabButton(
              text: 'Contacts',
              isActive: _currentCallTab == 1,
              onTap: () => setState(() => _currentCallTab = 1),
            ),
          ),
        ],
      ),
    );
  }
}

class _CallTabButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const _CallTabButton({
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class RecentCallsTab extends StatelessWidget {
  const RecentCallsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final calls = List.generate(10, (index) => index);

    return ListView.builder(
      padding: const EdgeInsets.only(top: 16),
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final isMissed = index % 3 == 0;
        final isOutgoing = index % 2 == 0;
        final isVideo = index % 4 == 0;

        return ListTile(
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: AppColors.primaryGradient,
            ),
            child: const Icon(Icons.person, color: Colors.white),
          ),
          title: Text(
            'Contact ${index + 1}',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isMissed ? AppColors.error : AppColors.textPrimary,
            ),
          ),
          subtitle: Row(
            children: [
              Icon(
                isOutgoing ? Icons.call_made_rounded : Icons.call_received_rounded,
                size: 14,
                color: isMissed ? AppColors.error : AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                'Yesterday, 12:${index % 60}',
                style: TextStyle(
                  color: isMissed ? AppColors.error : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          trailing: IconButton(
            icon: Icon(
              isVideo ? Icons.videocam_rounded : Icons.call_rounded,
              color: AppColors.primary,
            ),
            onPressed: () {
              // Initiate call
            },
          ),
          onTap: () {
            // Show call details
          },
        );
      },
    );
  }
}

class ContactsTab extends StatelessWidget {
  const ContactsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = List.generate(20, (index) => index);

    return ListView.builder(
      padding: const EdgeInsets.only(top: 16),
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final isOnline = index % 3 == 0;

        return ListTile(
          leading: Stack(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: AppColors.primaryGradient,
                ),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              if (isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.online,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          title: Text(
            'Contact ${index + 1}',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            isOnline ? 'Online' : 'Last seen 2h ago',
            style: TextStyle(
              color: isOnline ? AppColors.online : AppColors.textSecondary,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.videocam_rounded, color: AppColors.primary),
                onPressed: () {
                  // Start video call
                },
              ),
              IconButton(
                icon: const Icon(Icons.call_rounded, color: AppColors.primary),
                onPressed: () {
                  // Start voice call
                },
              ),
            ],
          ),
        );
      },
    );
  }
}