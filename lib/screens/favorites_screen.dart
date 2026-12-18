import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

/// Favorites tab: all meals saved on the device.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();
  late Future<List<Meal>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _favoritesFuture = _storage.getFavorites();
  }

  void _reload() {
    setState(() {
      _favoritesFuture = _storage.getFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ValueListenableBuilder<int>(
          valueListenable: FavoritesStorage.count,
          builder: (context, count, child) =>
              Text(count > 0 ? 'Favorites ($count)' : 'Favorites'),
        ),
      ),
      body: FutureBuilder<List<Meal>>(
        future: _favoritesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load favorites.'));
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const Center(
              child: Text(
                'No favorites yet.\nTap the heart on a recipe to save it.',
                textAlign: TextAlign.center,
              ),
            );
          }
          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              return MealCard(
                meal: meal,
                onTap: () async {
                  // Wait until the user comes back from the detail screen,
                  // then reload, because they may have removed this favorite.
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MealDetailScreen(meal: meal)),
                  );
                  if (!mounted) return;
                  _reload();
                },
              );
            },
          );
        },
      ),
    );
  }
}
