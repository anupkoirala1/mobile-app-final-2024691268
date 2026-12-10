# FlavorFind – Recipe Explorer

**Student:** Koirala Anup  
**Student ID:** 2024691268  
**Course:** Mobile App Design (Flutter), Semester 2026-2

FlavorFind is a Flutter recipe discovery app using [TheMealDB](https://www.themealdb.com/).

## Features

### Required
- Browse meal categories in a grid.
- Browse meals in a selected category.
- View full recipe details, area, ingredients/measures, and instructions.
- Search meals by name, including a clear no-results state.
- Save and remove favorite meals; favorites persist with `shared_preferences`.
- Bottom navigation: Home, Search, Favorites.
- Loading, readable error, and retry states.

### Optional extensions included
- Random Meal button.
- Dark mode switch.
- Filter by area is supported by the API service (`fetchMealsByArea`) and can be added to the UI.
- Open a recipe's YouTube video from the detail screen.
- Pull-to-refresh on category and meal-list screens.

## Requirements
- Flutter SDK (stable; Dart 3.4 or newer).
- Android Studio or VS Code with Flutter/Dart extensions.
- Android emulator or a physical device with internet access.

## Setup

This ZIP contains the app source and project configuration. To generate the standard Android/iOS platform folders on your computer, open a terminal in this folder and run:

```bash
flutter create . --platforms=android,ios
flutter pub get
flutter run
```

If you only need Android, you can use:

```bash
flutter create . --platforms=android
flutter pub get
flutter run
```

The generated Android manifest should include internet permission. If it does not, add this line inside the `<manifest>` element and above `<application>` in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Project structure

```text
lib/
  main.dart
  models/
    category.dart
    meal.dart
  services/
    meal_api.dart
    favorites_storage.dart
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
  widgets/
    meal_card.dart
```

## API endpoints used
- `categories.php`
- `filter.php?c=...`
- `lookup.php?i=...`
- `search.php?s=...`
- `random.php`

Base URL: `https://www.themealdb.com/api/json/v1/1`

## Before submitting
1. Replace the About screen's profile icon with your own photo.
2. Run `flutter --version` and add the exact version to this README.
3. Run the app and add at least three screenshots to this README.
4. Test favorites after fully closing and reopening the app.
5. Test with internet disabled and confirm error/retry behavior.
6. Run `flutter analyze` and fix warnings/errors.
7. Make at least 10 meaningful Git commits and push them to your GitHub repository.
8. Clone the repository into a fresh folder and test `flutter pub get` and `flutter run`.

## Important
The instructor's project brief says you must understand and be able to explain every part of your code. Use this project as a learning base: read each file, run it, and practise changing features yourself.
