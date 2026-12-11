# FlavorFind – Recipe Explorer

**Student Name:** Koirala Anup  
**Student ID:** 2024691268  
**Course:** Mobile App Design – Flutter  
**Semester:** 2026-2

## About the Project

FlavorFind is a Flutter-based recipe discovery application that helps users explore different food categories, search for recipes, view detailed cooking instructions, and save their favorite meals.

The application uses TheMealDB REST API to retrieve recipe information.

## Features

### Core Features

- Browse food categories with images and names.
- Explore recipes by selected category.
- View detailed recipe information.
- Display recipe images, names, categories, areas, ingredients, measurements, and instructions.
- Search recipes by name.
- Display an appropriate message when no search results are found.
- Add and remove favorite recipes.
- Save favorites locally using SharedPreferences.
- Keep favorite recipes available after restarting the application.
- Bottom navigation for Home, Search, and Favorites.
- Loading indicators and error messages.
- Retry functionality when API requests fail.

### Additional Features

- Random recipe discovery.
- Light and dark themes.
- YouTube recipe video links when available.
- Pull-to-refresh functionality.
- Professional Material 3 user interface.
- About section with student information and profile image.

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Programming language |
| TheMealDB API | Recipe data source |
| HTTP | REST API communication |
| SharedPreferences | Local favorites storage |
| Material 3 | Application UI and theming |
| Git and GitHub | Version control |

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── services/
│   ├── meal_api.dart
│   └── favorites_storage.dart
├── screens/
│   ├── home_screen.dart
│   ├── meal_list_screen.dart
│   ├── meal_detail_screen.dart
│   ├── search_screen.dart
│   └── favorites_screen.dart
└── widgets/
    └── meal_card.dart

assets/
└── anup_avatar.png

test/
├── widget_test.dart
└── meal_test.dart
```

## API Information

FlavorFind uses TheMealDB API.

Base URL:

https://www.themealdb.com/api/json/v1/1

Main API operations:

- List meal categories.
- Filter meals by category.
- Search meals by name.
- Retrieve meal details by ID.
- Retrieve a random meal.

## Installation and Setup

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android emulator or a compatible device
- Internet connection

### Run the Application

Clone the repository:

```bash
git clone https://github.com/anupkoirala1/mobile-app-final-2024691268.git
```

Open the project directory:

```bash
cd mobile-app-final-2024691268/recipe_explorer_flutter
```

Generate platform folders if they are not included:

```bash
flutter create . --platforms=android
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## Testing

Run automated tests:

```bash
flutter test
```

Check code quality:

```bash
flutter analyze
```

## GitHub Repository

https://github.com/anupkoirala1/mobile-app-final-2024691268

## Student Information

**Name:** Koirala Anup  
**Student ID:** 2024691268

**Project:** FlavorFind – Recipe Explorer  
**Developed using:** Flutter and Dart