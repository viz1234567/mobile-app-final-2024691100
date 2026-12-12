# My Recipe Book

Final project for Mobile App Design (Flutter), semester 2026-2.

- **Name:** Vision Timilsina
- **Student ID:** 2024691100
- **App name:** Recipe Explorer
- **Flutter version:** Flutter 3.50.3 • channel stable • https://github.com/flutter/flutter.git

Recipe Explorer lets you browse recipes by category, search for meals, read the full recipe, and save favorites on the device. Recipe data comes from [TheMealDB](https://www.themealdb.com).

## How to run

1. Install the Flutter SDK and start an Android or iOS emulator.
2. Clone this repository:
   ```
   git clone https://github.com/<username>/mobile-app-final-<student ID>.git
   cd mobile-app-final-<student ID>
   ```
3. Get the packages: `flutter pub get`
4. Run the app: `flutter run`

The emulator needs internet access because the app loads data from TheMealDB.

## Screenshots

| Home | Meal detail | Search | Favorites |
|------|-------------|--------|-----------|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) | ![Search](screenshots/search.png) | ![Favorites](screenshots/favorites.png) |

## Features

- Home screen with all categories in a grid
- Meal list for each category
- Meal detail screen with image, category, area, ingredients and instructions
- Search by meal name, with a message when nothing is found
- Favorites saved with shared_preferences (still there after restarting the app)
- Bottom navigation bar: Home, Search, Favorites
- Loading indicator, and a readable error message with a Retry button
- About screen with my name, student ID and photo

## Optional extensions implemented

- Random Meal button (shuffle icon on the Home screen)
- Pull-to-refresh on the Home and Meal list screens

## Project structure

```
lib/
  main.dart                  App, theme, bottom navigation bar
  app_info.dart              App name, my name, student ID
  models/
    category.dart            Category model with fromJson
    meal.dart                Meal model with fromJson / toJson
  services/
    meal_api.dart            All calls to TheMealDB
    favorites_storage.dart   Saves favorites with shared_preferences
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
    about_screen.dart
  widgets/
    meal_card.dart           One meal row (thumbnail + name)
    error_view.dart          Error message + Retry button
```
