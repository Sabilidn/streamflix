# StreamFlix - Netflix Clone

A fully functional Netflix-like streaming application built with Flutter and Firebase.

## Features

- **User Authentication**: Secure login/register with Firebase Auth
- **Content Streaming**: Watch movies and series with video player
- **Personalized Recommendations**: AI-powered content suggestions
- **Continue Watching**: Resume from where you left off
- **Search & Filter**: Find content by title, genre, or actor
- **Watchlist**: Save favorites for later
- **Multiple Profiles**: Support for multiple user profiles
- **Offline Downloads**: Download content for offline viewing
- **Multi-language Support**: Subtitles and audio in multiple languages

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Firestore, Auth, Storage)
- **Video Player**: Chewie + Video Player
- **State Management**: Provider Pattern
- **UI Framework**: Material Design 3

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Firebase account
- Android Studio / VS Code

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Setup Firebase:
   - Create a new Firebase project
   - Enable Authentication (Email/Password)
   - Enable Firestore Database
   - Enable Storage

4. Add Firebase configuration files:
   - Add `google-services.json` for Android
   - Add `GoogleService-Info.plist` for iOS

5. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── models/          # Data models
├── providers/       # State management
├── screens/         # UI screens
├── widgets/         # Reusable widgets
├── theme/          # App theme
├── routes/         # Navigation
└── utils/          # Utilities
```

## Screens

- **Splash Screen**: Animated app launch
- **Onboarding**: Feature introduction
- **Auth**: Login/Register screens
- **Home**: Main dashboard with content
- **Detail**: Content information
- **Player**: Video playback
- **Search**: Content discovery
- **Profile**: User settings

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is for educational purposes only.
