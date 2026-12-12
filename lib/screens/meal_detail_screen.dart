import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

/// Full recipe of one meal.
///
/// It receives a Meal that may only have id, name and thumbnail
/// (from filter.php), so it calls lookup.php with the id to get
/// ingredients and instructions.
class MealDetailScreen extends StatefulWidget {
  final Meal meal;

  const MealDetailScreen({super.key, required this.meal});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  late Future<Meal?> _detailFuture;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _detailFuture = _api.fetchMealDetail(widget.meal.id);
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    final result = await _storage.isFavorite(widget.meal.id);
    // mounted = the screen is still open. Do not call setState after it closed.
    if (!mounted) return;
    setState(() {
      _isFavorite = result;
    });
  }

  void _reload() {
    setState(() {
      _detailFuture = _api.fetchMealDetail(widget.meal.id);
    });
  }

  /// Heart button: add or remove the meal from favorites.
  Future<void> _toggleFavorite(Meal meal) async {
    if (_isFavorite) {
      await _storage.removeFavorite(meal.id);
    } else {
      await _storage.addFavorite(meal);
    }
    if (!mounted) return;
    setState(() {
      _isFavorite = !_isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite ? 'Added to favorites' : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Meal?>(
      future: _detailFuture,
      builder: (context, snapshot) {
        // While loading, use the basic meal we already have.
        final Meal meal = snapshot.data ?? widget.meal;

        return Scaffold(
          appBar: AppBar(
            title: Text(meal.name),
            actions: [
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : null,
                ),
                tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
                onPressed: () => _toggleFavorite(meal),
              ),
            ],
          ),
          body: _buildBody(snapshot),
        );
      },
    );
  }

  Widget _buildBody(AsyncSnapshot<Meal?> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return ErrorView(error: snapshot.error!, onRetry: _reload);
    }
    final meal = snapshot.data;
    if (meal == null) {
      return const Center(child: Text('This meal could not be found.'));
    }

    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            meal.thumbnail,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox(height: 250, child: Center(child: Icon(Icons.restaurant, size: 64))),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.name, style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.category, size: 18),
                      label: Text(meal.category ?? 'Unknown'),
                    ),
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(meal.area ?? 'Unknown'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Ingredients', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                // One row for each ingredient.
                for (final ingredient in meal.ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('•  '),
                        Expanded(child: Text(ingredient)),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                Text('Instructions', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  meal.instructions ?? 'No instructions available.',
                  style: const TextStyle(height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
