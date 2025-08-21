import 'package:flutter/material.dart';

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = List.generate(12, (i) => 'Story ${i + 1}');
    return Scaffold(
      appBar: AppBar(title: const Text('Stories')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemCount: stories.length,
        itemBuilder: (_, i) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [Color(0xFF0EA37A), Color(0xFF38BDF8)],
              begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Center(
            child: Text(stories[i], textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        ),
      ),
    );
  }
}
