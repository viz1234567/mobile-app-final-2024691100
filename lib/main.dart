import 'package:flutter/material.dart';

import 'app_info.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'services/favorites_storage.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      // My own color theme: every color in the app comes from this seed color.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

/// The main screen that holds the bottom navigation bar with 3 tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0; // 0 = Home, 1 = Search, 2 = Favorites

  @override
  void initState() {
    super.initState();
    // Read the saved favorites once, so the badge is right when the app opens.
    FavoritesStorage().getFavorites();
  }

  // Returns the screen for the selected tab.
  // The screen is rebuilt every time the tab changes, so the Favorites
  // screen always loads the latest saved favorites.
  Widget _buildBody() {
    switch (_currentIndex) {
      case 1:
        return const SearchScreen();
      case 2:
        return const FavoritesScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            // Small number on the heart: how many recipes are saved.
            icon: ValueListenableBuilder<int>(
              valueListenable: FavoritesStorage.count,
              builder: (context, count, child) => Badge.count(
                count: count,
                isLabelVisible: count > 0,
                child: child,
              ),
              child: const Icon(Icons.favorite),
            ),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
