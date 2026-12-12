import 'package:flutter/material.dart';

import '../app_info.dart';

/// About screen with my name, student ID and photo (like the Name Card app).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  studentPhoto,
                  width: 140,
                  height: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(width: 140, height: 140, child: Icon(Icons.person, size: 80)),
                ),
              ),
              const SizedBox(height: 20),
              Text(studentName, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text('Student ID: $studentId', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              Text(appName, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              const Text('Mobile App Design (Flutter), 2026-2 Final Project'),
              const SizedBox(height: 4),
              const Text('Recipe data from TheMealDB', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
