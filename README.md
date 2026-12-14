FlavorFind – Recipe Explorer

A Flutter-Based Mobile Recipe Discovery Application

Developed by: Koirala Anup
Student ID: 2024691268
Course: Mobile App Design – Flutter
Semester: 2026-2

⸻

1. Project Overview

FlavorFind is a mobile recipe discovery application developed using Flutter and Dart as a final project for the Mobile App Design course.

The application provides users with an intuitive platform to discover recipes, explore food categories, search for meals, view detailed cooking instructions, and manage their favorite recipes.

FlavorFind retrieves recipe information from TheMealDB REST API and uses SharedPreferences to store favorite recipes locally on the device.

The project focuses on practical mobile application development, API integration, local data persistence, reusable UI components, and a clean user experience.

2. Application Features

Recipe Discovery

* Browse food categories with images and names.
* Explore meals based on selected categories.
* Discover random recipes.
* View detailed recipe information.

Recipe Details

* Display recipe images and names.
* View category and area information.
* Display ingredients and their measurements.
* Read step-by-step cooking instructions.
* Open YouTube recipe videos when available.

Search Functionality

* Search for recipes by meal name.
* Display matching search results.
* Show appropriate feedback when no results are found.

Favorites Management

* Add recipes to favorites.
* Remove recipes from favorites.
* Store favorite recipes locally using SharedPreferences.
* Preserve saved favorites after restarting the application.

User Interface and Experience

* Clean and professional Material 3 interface.
* Home, Search, and Favorites navigation.
* Light and dark themes.
* Loading indicators during API requests.
* Error messages and retry functionality.
* Pull-to-refresh support.
* Student information in the About section.

3. Application Screenshots

The following screenshots demonstrate the main application interfaces and features.

Home Screen

Recipe Categories

Recipe Details

Search Screen

Favorites Screen

About Screen


4. Technologies and Tools

Technology	Purpose
Flutter 3.50.2	Mobile application framework
Dart 3.14.2	Programming language
TheMealDB API	Recipe data source
HTTP	REST API communication
SharedPreferences	Local favorites storage
Material 3	UI components and theming
Git	Version control
GitHub	Source code hosting

5. Project Architecture

The application follows a modular project structure that separates data models, API services, local storage, application screens, and reusable UI components.

Project Directory Structure

mobile-app-final-2024691268/
│
├── android/
├── assets/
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
├── test/
│
├── .gitignore
├── .metadata
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
└── README.md

Main Components

Models

* Represent application data, including meals and categories.
* Handle JSON data parsing.

Services

* Manage communication with TheMealDB API.
* Handle local favorite data storage.

Screens

* Implement the main application interfaces.
* Manage navigation and user interactions.

Widgets

* Provide reusable UI components.
* Help maintain consistency across application screens.

Assets

* Store application resources, including images.

Tests

* Verify model-related functionality and application behavior.

6. API Integration

FlavorFind integrates with TheMealDB, a REST API that provides meal and recipe information.

API Base URL:

https://www.themealdb.com/api/json/v1/1

API Operations Used

* Retrieve available meal categories.
* Filter meals by category.
* Search meals by name.
* Retrieve detailed meal information using meal IDs.
* Retrieve random meal suggestions.

The application uses HTTP requests to retrieve data and processes JSON responses for presentation in the user interface.

7. Installation and Setup

Prerequisites

Before running the project, ensure that the following are installed:

* Flutter SDK 3.50.2 or compatible version.
* Dart SDK.
* Android Studio or Visual Studio Code.
* Android emulator or physical Android device.
* Internet connection.

Step 1: Clone the Repository

git clone https://github.com/anupkoirala1/mobile-app-final-2024691268.git

Step 2: Open the Project Directory

cd mobile-app-final-2024691268

Step 3: Install Dependencies

flutter pub get

Step 4: Run the Application

flutter run

Make sure an Android emulator or compatible physical device is connected before running the application.

8. Testing and Code Analysis

The project includes automated tests for meal and category model functionality.

Run Automated Tests

flutter test

Run Static Code Analysis

flutter analyze

These commands help verify application functionality and identify potential code issues.

9. Repository Information

GitHub Repository:

FlavorFind – Recipe Explorer

The repository contains the Flutter source code, platform-specific project files, application screenshots, automated tests, dependency configuration, and project documentation.

10. Student and Project Information

Field	Details
Student Name	Koirala Anup
Student ID	2024691268
Project Title	FlavorFind – Recipe Explorer
Course	Mobile App Design – Flutter
Academic Semester	2026-2
Framework	Flutter 3.50.2
Programming Language	Dart 3.14.2
API	TheMealDB REST API
Version Control	Git and GitHub
Repository Visibility	Public

⸻

End of Project Documentation

Developed as a final project for the Mobile App Design course.
