# \# FlavorFind – Recipe Explorer

# 

# \*\*Student Name:\*\* Koirala Anup  

# \*\*Student ID:\*\* 2024691268  

# \*\*Course:\*\* Mobile App Design – Flutter  

# \*\*Semester:\*\* 2026-2

# 

# \---

# 

# \## 1. About the Project

# 

# FlavorFind is a Flutter-based recipe discovery application developed as a Mobile App Design project.

# 

# The application allows users to discover food categories, explore recipes, search for meals, view detailed cooking instructions, and save their favorite recipes.

# 

# FlavorFind uses \*\*TheMealDB REST API\*\* to retrieve recipe information and \*\*SharedPreferences\*\* to store favorite recipes locally on the device.

# 

# The application is designed with a clean, professional user interface using Flutter Material 3.

# 

# \## 2. Application Features

# 

# \### Core Features

# 

# \- Browse food categories with images and names.

# \- Explore recipes belonging to selected categories.

# \- View detailed recipe information.

# \- Display recipe images, names, categories, areas, ingredients, measurements, and cooking instructions.

# \- Search recipes by name.

# \- Display an appropriate message when no search results are found.

# \- Add and remove favorite recipes.

# \- Store favorite recipes locally using SharedPreferences.

# \- Preserve favorite recipes after restarting the application.

# \- Bottom navigation for Home, Search, and Favorites.

# \- Display loading indicators while retrieving data.

# \- Show readable error messages when API requests fail.

# \- Provide a Retry option after request failures.

# 

# \### Additional Features

# 

# \- Discover random recipes.

# \- Switch between light and dark themes.

# \- Open YouTube recipe videos when available.

# \- Pull-to-refresh functionality.

# \- Professional Material 3 interface.

# \- About section containing student information and profile image.

# 

# \## 3. Application Screenshots

# 

# \### Home Screen

# 

# !\[FlavorFind Home Screen](screenshots/home.png)

# 

# \### Recipe Categories

# 

# !\[Recipe Categories](screenshots/categories.png)

# 

# \### Recipe Details

# 

# !\[Recipe Details](screenshots/recipe\_detail.png)

# 

# \### Search Screen

# 

# !\[Recipe Search](screenshots/search.png)

# 

# \### Favorites Screen

# 

# !\[Saved Favorites](screenshots/favorites.png)

# 

# \### About Screen

# 

# !\[Student About Screen](screenshots/about.png)

# 

# \## 4. Technologies Used

# 

# | Technology | Purpose |

# |---|---|

# | Flutter 3.50.2 | Application framework |

# | Dart 3.14.2 | Programming language |

# | TheMealDB API | Recipe data source |

# | HTTP | REST API communication |

# | SharedPreferences | Local favorites storage |

# | Material 3 | User interface and theming |

# | Git | Version control |

# | GitHub | Source code hosting |

# 

# \## 5. Project Architecture

# 

# The application follows a structured organization to separate data models, services, screens, and reusable widgets.

# 

# ```text

# recipe\_explorer\_flutter/

# │

# ├── android/

# ├── ios/

# ├── assets/

# │   └── anup\_avatar.png

# │

# ├── lib/

# │   ├── main.dart

# │   │

# │   ├── models/

# │   │   ├── category.dart

# │   │   └── meal.dart

# │   │

# │   ├── services/

# │   │   ├── meal\_api.dart

# │   │   └── favorites\_storage.dart

# │   │

# │   ├── screens/

# │   │   ├── home\_screen.dart

# │   │   ├── meal\_list\_screen.dart

# │   │   ├── meal\_detail\_screen.dart

# │   │   ├── search\_screen.dart

# │   │   └── favorites\_screen.dart

# │   │

# │   └── widgets/

# │       └── meal\_card.dart

# │

# ├── screenshots/

# ├── test/

# │   ├── widget\_test.dart

# │   └── meal\_test.dart

# │

# ├── pubspec.yaml

# ├── pubspec.lock

# └── README.md

# ```

# 

# \### Main Components

# 

# \- \*\*Models:\*\* Define the structure of category and meal data and handle JSON parsing.

# \- \*\*Services:\*\* Handle API communication and local favorites storage.

# \- \*\*Screens:\*\* Implement the main application pages.

# \- \*\*Widgets:\*\* Provide reusable interface components.

# \- \*\*Assets:\*\* Store application resources, including the student profile image.

# \- \*\*Tests:\*\* Verify model parsing and related application functionality.

# 

# \## 6. API Information

# 

# FlavorFind uses TheMealDB REST API.

# 

# \*\*Base URL:\*\*

# 

# https://www.themealdb.com/api/json/v1/1

# 

# The application uses API operations for:

# 

# \- Retrieving meal categories.

# \- Filtering meals by category.

# \- Searching meals by name.

# \- Retrieving detailed meal information by ID.

# \- Retrieving a random meal.

# 

# \## 7. Installation and Setup

# 

# \### Requirements

# 

# \- Flutter SDK 3.50.2 or compatible version.

# \- Dart SDK.

# \- Android Studio or Visual Studio Code.

# \- Android emulator or physical Android device.

# \- Internet connection.

# 

# \### Clone the Repository

# 

# ```bash

# git clone https://github.com/anupkoirala1/mobile-app-final-2024691268.git

# ```

# 

# \### Open the Project Directory

# 

# ```bash

# cd mobile-app-final-2024691268/recipe\_explorer\_flutter

# ```

# 

# \### Install Dependencies

# 

# ```bash

# flutter pub get

# ```

# 

# \### Run the Application

# 

# ```bash

# flutter run

# ```

# 

# Make sure an Android emulator or physical Android device is connected before running the application.

# 

# \## 8. Testing

# 

# Automated tests can be executed using:

# 

# ```bash

# flutter test

# ```

# 

# The project currently includes tests for category and meal model functionality.

# 

# To analyze the source code, run:

# 

# ```bash

# flutter analyze

# ```

# 

# \## 9. GitHub Repository

# 

# \*\*Repository:\*\*  

# https://github.com/anupkoirala1/mobile-app-final-2024691268

# 

# \## 10. Student Information

# 

# \*\*Student Name:\*\* Koirala Anup  

# \*\*Student ID:\*\* 2024691268  

# \*\*Project Title:\*\* FlavorFind – Recipe Explorer  

# \*\*Course:\*\* Mobile App Design – Flutter  

# \*\*Framework:\*\* Flutter  

# \*\*Programming Language:\*\* Dart

