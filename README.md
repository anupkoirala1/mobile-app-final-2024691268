# FlavorFind – Recipe Explorer

<p align="center">
  <strong>A Flutter-Based Recipe Discovery Application</strong>
</p>

<p align="center">
  Developed as the final project for the Mobile App Design course.
</p>

---

## 1. Project Overview

FlavorFind is a Flutter-based mobile application designed to help users discover, explore, and save recipes.

The application uses **TheMealDB REST API** to retrieve recipe information and **SharedPreferences** to store favorite recipes locally.

Users can browse food categories, search for meals, view detailed cooking instructions, and manage their favorite recipes through a simple and user-friendly interface.

---

## 2. Application Features

- **Browse Categories:** Explore different food and recipe categories.
- **Recipe Discovery:** Browse meals based on selected categories.
- **Recipe Details:** View ingredients, measurements, cooking instructions, and available recipe information.
- **Search:** Find recipes by entering meal names.
- **Favorites:** Save and remove favorite recipes.
- **Persistent Storage:** Keep favorite recipes saved after restarting the application.
- **Random Recipe:** Discover a random meal.
- **Theme Support:** Switch between light and dark themes.
- **YouTube Integration:** Open available recipe video links.
- **Navigation:** Navigate between Home, Search, and Favorites.
- **Loading States:** Display loading indicators during API requests.
- **Error Handling:** Show error messages and retry options when requests fail.
- **Pull to Refresh:** Refresh recipe content.
- **About Screen:** Display application and student information.

---

## 3. Application Screenshots

The following screenshots demonstrate the main screens and functionality of FlavorFind.

### 3.1 Home Screen

![FlavorFind Home Screen](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/home.png)

### 3.2 Recipe Categories

![Recipe Categories](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/categories.png)

### 3.3 Recipe Details

![Recipe Details](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/recipe_detail.png)

### 3.4 Search Screen

![Recipe Search](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/search.png)

### 3.5 Favorites Screen

![Favorites](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/favorites.png)

### 3.6 About Screen

![About](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/about.png)

---

## 4. Technologies and Tools

| Technology | Purpose |
|---|---|
| Flutter 3.50.2 | Mobile application framework |
| Dart 3.14.2 | Programming language |
| TheMealDB API | Recipe data source |
| HTTP | REST API communication |
| SharedPreferences | Local favorites storage |
| Material 3 | User interface and theming |
| Git | Version control |
| GitHub | Source code hosting |

---

## 5. Project Architecture

The project follows a modular structure to organize application screens, data models, services, reusable widgets, and tests.

### Project Directory Structure

    mobile-app-final-2024691268/
    │
    ├── android/
    │
    ├── assets/
    │
    ├── ios/
    │
    ├── lib/
    │   ├── models/
    │   ├── screens/
    │   ├── services/
    │   ├── widgets/
    │   └── main.dart
    │
    ├── screenshots/
    │
    ├── test/
    │
    ├── .gitignore
    ├── .metadata
    ├── analysis_options.yaml
    ├── pubspec.yaml
    ├── pubspec.lock
    └── README.md

### Directory Description

| Directory | Description |
|---|---|
| `android/` | Android platform configuration |
| `assets/` | Application assets and resources |
| `ios/` | iOS platform configuration |
| `lib/models/` | Application data models |
| `lib/screens/` | Main application screens |
| `lib/services/` | API and application services |
| `lib/widgets/` | Reusable UI components |
| `screenshots/` | Application screenshots |
| `test/` | Automated tests |

---

## 6. API Integration

FlavorFind integrates with **TheMealDB REST API** to retrieve recipe-related information.

**API Base URL:**

    https://www.themealdb.com/api/json/v1/1

The application uses the API for:

- Retrieving recipe categories.
- Searching meals by name.
- Filtering meals by category.
- Fetching detailed recipe information.
- Discovering random meals.

API requests are handled through the HTTP package.

---

## 7. Installation and Setup

### Requirements

- Flutter SDK 3.50.2 or compatible version.
- Dart SDK.
- Android Studio or Visual Studio Code.
- Android emulator or physical Android device.
- Internet connection.

### Step 1: Clone the Repository

    git clone https://github.com/anupkoirala1/mobile-app-final-2024691268.git

### Step 2: Open the Project Directory

    cd mobile-app-final-2024691268

### Step 3: Install Dependencies

    flutter pub get

### Step 4: Run the Application

    flutter run

---

## 8. Testing and Code Analysis

Automated tests are included in the project to check application functionality.

### Run Tests

    flutter test

**Test Result:** 9 tests passed successfully during project verification.

### Analyze the Project

    flutter analyze

This command checks the project for potential errors, warnings, and code quality issues.

---

## 9. GitHub Repository

| Field | Details |
|---|---|
| Project Name | FlavorFind – Recipe Explorer |
| Repository | [GitHub Repository](https://github.com/anupkoirala1/mobile-app-final-2024691268) |
| Repository Visibility | Public |
| Version Control | Git |

---

## 10. Student Information

| Field | Information |
|---|---|
| Student Name | Koirala Anup |
| Student ID | 2024691268 |
| Project Title | FlavorFind – Recipe Explorer |
| Course | Mobile App Design – Flutter |
| Framework | Flutter |
| Programming Language | Dart |
| Flutter Version | 3.50.2 |
| Dart Version | 3.14.2 |
| API | TheMealDB REST API |

---

<p align="center">
  <strong>FlavorFind – Recipe Explorer</strong>
  <br>
  Developed by Koirala Anup
  <br>
  Mobile App Design – Final Project
</p>