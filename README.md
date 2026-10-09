# 🎬 Movies App

### Discover Movies. Explore Stories. Build Your Watchlist.

A feature-rich movie discovery application built with **Flutter and Dart** as a collaborative team graduation project. Movies App provides users with an intuitive experience to discover movies, explore detailed information, search for their favorite titles, and manage their personal movie collections.

The application combines a modern dark-themed interface with structured architecture, state management, remote API integration, and Firebase-powered authentication.

---

## ✨ Features

### 🔐 Authentication & Account Management

- User registration and login.
- Google Sign-In integration.
- Password reset functionality.
- Profile management and avatar selection.
- Account deletion.

### 🎥 Movie Discovery

- Browse movies through an organized home screen.
- Explore movies by genre and category.
- Search for specific movie titles.
- View detailed movie information, including ratings and available metadata.
- Discover related movies and personalized browsing options.

### ❤️ Watchlist & Viewing History

- Maintain a personal watchlist.
- Access previously viewed movies through viewing history.
- Manage movie-related content from the user's profile.

### 🎨 User Experience

- Onboarding screens for a smooth introduction to the application.
- Custom splash screen.
- Consistent dark-themed UI.
- Reusable widgets and shared styling.
- Loading, success, and error states for a better user experience.

---

## 🛠️ Tech Stack

| Technology              | Purpose                                 |
| ----------------------- | --------------------------------------- |
| Flutter & Dart          | Cross-platform application development  |
| flutter_bloc / Cubit    | State management                        |
| Dio                     | HTTP networking and API requests        |
| Retrofit                | Structured API service definitions      |
| Firebase Authentication | User authentication                     |
| Cloud Firestore         | Cloud data storage                      |
| Google Sign-In          | Google account authentication           |
| Hive & Hive Flutter     | Local data persistence                  |
| Shared Preferences      | Lightweight local preferences           |
| GetIt & Injectable      | Dependency injection                    |
| JSON Serializable       | JSON serialization and model generation |
| Flutter SVG             | Rendering SVG assets                    |
| URL Launcher            | Opening external URLs                   |

---

## 🏗️ Architecture

The project follows a **feature-oriented structure**, separating application features and shared components to improve code organization, maintainability, and scalability.

### Architectural Layers

- **Presentation Layer:** Screens, reusable UI components, and Cubits responsible for managing and exposing UI state.
- **Domain Layer:** Business logic, entities, repository contracts, and use cases where implemented.
- **Data Layer:** Repository implementations, remote data sources, API models, and data mapping.
- **Core Layer:** Shared utilities, themes, constants, navigation, networking, and dependency injection.

### Project Structure

```text
lib/
├── core/
│   ├── assets/
│   ├── common/
│   ├── constants/
│   ├── di/
│   ├── routes/
│   ├── sheared_prefrences/
│   └── theme/
│
├── features/
│   ├── authentication/
│   ├── movie_detials/
│   ├── movies/
│   ├── network/
│   ├── onboarding/
│   └── splash/
│
├── firebase_options.dart
└── main.dart

```

*Note: Some directory names reflect the existing project structure.*

### Key Design Principles

- Separation of responsibilities between application components.
- Reusable widgets to reduce code duplication.
- Cubit-based state management for UI states.
- Centralized networking and dependency injection.
- Feature-based organization for easier collaboration and future development.

---

## 🌐 API Integration

The application retrieves movie data through the **YTS API**.

The API configuration is located in:

`lib/core/constants/network_constants.dart`

The main endpoints include:

| Endpoint                 | Purpose                               |
| ------------------------ | ------------------------------------- |
| `list_movies.json`       | Retrieve movie listings               |
| `movie_details.json`     | Retrieve details for a selected movie |
| `movie_suggestions.json` | Retrieve related movie suggestions    |

Network requests are handled using Dio, with Retrofit used for structured API service definitions.

*API availability and returned data depend on the external service.*

---

## 🚀 Getting Started

Follow these steps to set up and run the application locally.

### Prerequisites

Before running the project, make sure you have:

- Flutter SDK and Dart SDK versions compatible with the project's `pubspec.yaml`.
- Android Studio or Visual Studio Code.
- Flutter and Dart extensions installed.
- An Android emulator or a physical device.
- A compatible Firebase configuration for authentication and cloud features.

### 1. Clone the Repository

```bash
git clone https://github.com/abdulrhmankhalifa/movie_app_team_2.git

```

Navigate to the project directory:

```bash
cd movie_app_team_2

```

### 2. Install Dependencies

```bash
flutter pub get

```

### 3. Configure Firebase

Configure the Firebase project required by the application.

1. Create or select a Firebase project.
2. Register the required application platforms.
3. Configure Firebase Authentication and enable the authentication providers used by the app.
4. Configure Google Sign-In and the necessary OAuth settings.
5. Set up Cloud Firestore if required by the enabled features.
6. Verify that the Firebase configuration matches your local environment.

Keep private credentials and sensitive configuration out of public repositories. Review any committed configuration files before publishing the project.

### 4. Run the Application

Check the connected devices:

```bash
flutter devices

```

Start the application:

```bash
flutter run

```

To target a specific device:

```bash
flutter run -d <device_id>

```

---

## ⚙️ Development

### Dependency Injection

Dependency injection and application service configuration are organized under:

`lib/core/di/`

### Network Configuration

The Dio client and API configuration are located in:

- `lib/core/di/network_module.dart`
- `lib/core/constants/network_constants.dart`

### Code Generation

If you modify files that rely on code generation, regenerate the required files using:

```bash
dart run build_runner build --delete-conflicting-outputs

```

---



## 🤝 Team Collaboration

Movies App was developed as a collaborative team project, with development organized around application features and shared components.

The repository uses Git and GitHub for source control and team collaboration.

Contributions should follow the existing project structure and maintain consistency with the application's architecture and coding conventions.

## 👩‍💻 Project Information

| Detail       | Description                                                               |
| ------------ | ------------------------------------------------------------------------- |
| Project      | Movies App                                                                |
| Platform     | Flutter                                                                   |
| Language     | Dart                                                                      |
| Development  | Team 2                                                                    |
| Project Type | Team Graduation Project                                                   |
| Repository   | [movie_app_team_2](https://github.com/abdulrhmankhalifa/movie_app_team_2) |

---
## Project Images
<img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 11 PM" src="https://github.com/user-attachments/assets/64c6ae9a-2a81-40f2-938b-19def614fd15" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 11 PM (2)" src="https://github.com/user-attachments/assets/e36ff3d8-f9a2-49ec-bc26-3b06024292a9" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 11 PM (1)" src="https://github.com/user-attachments/assets/133ee5ff-f1e5-4776-83f1-541a6674839b" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 10 PM" src="https://github.com/user-attachments/assets/9b908ac6-4fd4-4649-9079-bf90893c7c42" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 10 PM (3)" src="https://github.com/user-attachments/assets/bcff7613-56f7-44ab-8919-702ea2fe9af4" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 10 PM (2)" src="https://github.com/user-attachments/assets/9ded450b-364b-480d-8807-558aa85a333b" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 10 PM (1)" src="https://github.com/user-attachments/assets/60a1284a-3fbd-43ab-b5b7-336e6e741189" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 09 PM" src="https://github.com/user-attachments/assets/aa5e371c-b3b9-4a72-9f8e-59b087007d58" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 09 PM (3)" src="https://github.com/user-attachments/assets/b0e99f27-de87-4ef9-938e-6ba33f24bbfe" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 09 PM (2)" src="https://github.com/user-attachments/assets/25914d38-b1f2-44da-ae2b-42f49adbcdeb" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 09 PM (1)" src="https://github.com/user-attachments/assets/616dc294-6a47-458a-927a-e73e6bc6bba9" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 08 PM" src="https://github.com/user-attachments/assets/aae72961-e085-40f7-80f4-5e6b0ad3859f" /><img width="720" height="1600" alt="WhatsApp Image 2026-10-09 at 4 37 08 PM (1)" src="https://github.com/user-attachments/assets/e22533fb-d564-47b4-b8d4-78b027684bc4" />





