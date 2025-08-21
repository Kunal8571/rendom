import 'package:flutter/material.dart';

class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key});

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () {
              // Story settings
            },
          ),
        ],
      ),
      body: const Column(
        children: [
          MyStoryCard(),
          SizedBox(height: 16),
          StoriesList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Create new story
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }
}

class MyStoryCard extends StatelessWidget {
  const MyStoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: AppColors.primaryGradient,
                    ),
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Story',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Tap to add story update',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StoriesList extends StatelessWidget {
  const StoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = List.generate(15, (index) => index);

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final hasUnseen = index % 3 == 0;
          final storyCount = (index % 4) + 1;

          return ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: hasUnseen
                    ? Border.all(color: AppColors.primary, width: 2)
                    : null,
                gradient: AppColors.primaryGradient,
              ),
              child: const Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              'Friend ${index + 1}',
              style: TextStyle(
                fontWeight: hasUnseen ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            subtitle: Text(
              '${storyCount} ${storyCount > 1 ? 'updates' : 'update'}',
              style: TextStyle(
                color: hasUnseen ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            trailing: Text(
              '2h ago',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            onTap: () {
              // View story
            },
          );
        },
      ),
    );
  }
}