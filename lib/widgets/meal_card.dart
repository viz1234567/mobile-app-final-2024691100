import 'package:flutter/material.dart';

import '../models/meal.dart';

/// One row in a list of meals: thumbnail + name.
/// Used on the meal list, search, and favorites screens.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Show "Category · Area" under the name if we have them.
    final details = [meal.category, meal.area]
        .where((text) => text != null && text.isNotEmpty)
        .join(' · ');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            meal.thumbnail,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            // If the image cannot load, show an icon instead of an error.
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox(width: 64, height: 64, child: Icon(Icons.restaurant)),
          ),
        ),
        title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: details.isEmpty ? null : Text(details),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
