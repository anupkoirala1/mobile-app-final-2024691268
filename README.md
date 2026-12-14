FlavorFind – Recipe Explorer

Student Name: Koirala Anup
Student ID: 2024691268
Course: Mobile App Design – Flutter
Semester: 2026-2

⸻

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
* Loading indicators during API requests.
* Error messages and retry functionality.
* Pull-to-refresh support.
* Student information in the About section.

3. Application Screenshots

The following screenshots demonstrate the main application interfaces and features.

Home Screen

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/home.png" alt="FlavorFind Home Screen" width="300">

Recipe Categories

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/categories.png" alt="Recipe Categories Screen" width="300">

Recipe Details

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/recipe_detail.png" alt="Recipe Details Screen" width="300">

Search Screen

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/search.png" alt="Recipe Search Screen" width="300">

Favorites Screen

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/favorites.png" alt="Favorites Screen" width="300">

About Screen

<img src="https://raw.githubusercontent.com/anupkoirala1/mobile-app-final-2024691268/main/screenshots/about.png" alt="About Screen" width="300">

4. Technologies Used

Technology	Purpose
Flutter 3.50.2	Application framework
Dart 3.14.2	Programming language
TheMealDB API	Recipe data source
HTTP	API communication
SharedPreferences	Local favorites storage
Material 3	User interface components and theming
Git & GitHub	Version control and source code hosting

5. Project Structure

The application follows a modular project structure to organize its source code and resources.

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

Directory Description

* android/ – Android platform configuration.
* ios/ – iOS platform configuration.
* assets/ – Application assets and resources.
* lib/models/ – Data models.
* lib/screens/ – Application screens.
* lib/services/ – API and application services.
* lib/widgets/ – Reusable UI components.
* screenshots/ – Application screenshots.
* test/ – Automated application tests.

6. API Information

FlavorFind uses the TheMealDB REST API to retrieve recipe information.

API Base URL:

https://www.themealdb.com/api/json/v1/1

The API provides:

* Recipe categories.
* Meal search.
* Category-based recipe filtering.
* Recipe details and ingredients.
* Random recipe discovery.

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

Automated tests can be executed using:

flutter test

To analyze the project for potential issues, run:

flutter analyze

9. GitHub Repository

Project: FlavorFind – Recipe Explorer

Repository URL:
https://github.com/anupkoirala1/mobile-app-final-2024691268

Repository Visibility: Public

10. Student Information

Field	Information
Student Name	Koirala Anup
Student ID	2024691268
Project Title	FlavorFind – Recipe Explorer
Course	Mobile App Design – Flutter
Framework	Flutter
Programming Language	Dart
Flutter Version	3.50.2
Dart Version	3.14.2
API	TheMealDB REST API
Version Control	Git and GitHub

⸻

FlavorFind – Recipe Explorer
Developed as a final project for the Mobile App Design course.