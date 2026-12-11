FlavorFind – Recipe Explorer

Student Name: Koirala Anup
Student ID: 2024691268
Course: Mobile App Design – Flutter
Semester: 2026-2

1. About the Project

FlavorFind is a Flutter-based recipe discovery application developed for the Mobile App Design course.

The application allows users to browse food categories, discover recipes, search for meals, view cooking instructions, and save favorite recipes.

It uses TheMealDB REST API for recipe data and SharedPreferences for local favorite storage.

2. Features

* Browse food categories.
* Explore recipes by category.
* View recipe details, ingredients, measurements, and instructions.
* Search recipes by name.
* Save and remove favorite recipes.
* Keep favorites saved after restarting the app.
* Home, Search, and Favorites navigation.
* Random recipe discovery.
* Light and dark themes.
* YouTube recipe video links when available.
* Loading indicators, error messages, and retry functionality.
* Pull-to-refresh.
* Student information in the About section.

3. Application Screenshots

![Home Screen](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/home.png)

![Categories](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/categories.png)

![Recipe Details](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/recipe_detail.png)

![Search](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/search.png)

![Favorites](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/favorites.png)

![About](https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/about.png)

4. Technologies Used

Technology	Purpose
Flutter 3.50.2	Application framework
Dart 3.14.2	Programming language
TheMealDB API	Recipe data
HTTP	API communication
SharedPreferences	Local data storage
Material 3	User interface
Git & GitHub	Version control

5. Project Structure

recipe_explorer_flutter/
├── android/
├── ios/
├── assets/
├── lib/
│   ├── models/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   └── main.dart
├── screenshots/
├── test/
├── pubspec.yaml
└── README.md

6. API Information

FlavorFind uses TheMealDB REST API.

Base URL: https://www.themealdb.com/api/json/v1/1

The API provides recipe categories, meal search, category filtering, recipe details, and random recipes.

7. Installation and Setup

Requirements

* Flutter SDK 3.50.2 or compatible version.
* Dart SDK.
* Android Studio or Visual Studio Code.
* Android emulator or physical Android device.
* Internet connection.

Clone the Repository

git clone https://github.com/anupkoirala1/mobile-app-final-2024691268.git

Open the Project

cd mobile-app-final-2024691268

Install Dependencies

flutter pub get

Run the Application

flutter run

8. Testing

Run automated tests:

flutter test

Analyze the project:

flutter analyze

9. GitHub Repository

FlavorFind – Recipe Explorer

10. Student Information

Student Name: Koirala Anup
Student ID: 2024691268
Project Title: FlavorFind – Recipe Explorer
Course: Mobile App Design – Flutter
Framework: Flutter
Programming Language: Dart
