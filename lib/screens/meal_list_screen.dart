import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

/// Shows all meals in one category.
/// The category name is passed from the Home screen through the constructor.
class MealListScreen extends StatefulWidget {
  final String categoryName;

  const MealListScreen({super.key, required this.categoryName});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();
  late Future<List<Meal>> _mealsFuture;

  @override
  void initState() {
    super.initState();
    // widget.categoryName = the value passed to the constructor.
    _mealsFuture = _api.fetchMealsByCategory(widget.categoryName);
  }

  void _reload() {
    setState(() {
      _mealsFuture = _api.fetchMealsByCategory(widget.categoryName);
    });
  }

  // Bonus: pull-to-refresh.
  Future<void> _refresh() async {
    final future = _api.fetchMealsByCategory(widget.categoryName);
    setState(() {
      _mealsFuture = future;
    });
    try {
      await future;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: FutureBuilder<List<Meal>>(
        future: _mealsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(error: snapshot.error!, onRetry: _reload);
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const Center(child: Text('No meals in this category.'));
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return MealCard(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MealDetailScreen(meal: meal)),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
