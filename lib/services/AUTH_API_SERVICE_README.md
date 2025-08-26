# AuthApiService Documentation

## Overview
The `AuthApiService` class provides a comprehensive API service for user authentication and profile management. It works alongside the existing Firebase authentication system to manage user data in your backend.

## Setup

### 1. Update Base URL
Replace the base URL in `auth_api_service.dart` with your actual API endpoint:
```dart
static const String _baseUrl = 'https://your-actual-api.com/api';
```

### 2. Integration with AuthCubit
The service is designed to work with the existing `AuthCubit`. Here's how to integrate:

```dart
// In your main.dart or provider setup
final authCubit = AuthCubit();
final authApiService = AuthApiService();

// Provide both to your app
```

## Available Methods

### User Profile Management
- `createUserProfile()`: Creates a new user profile after Firebase sign-up
- `getUserProfile()`: Fetches user profile data
- `updateUserProfile()`: Updates user profile information
- `deleteUserAccount()`: Deletes user account from backend

### Watchlist Management
- `addToWatchlist()`: Adds content to user's watchlist
- `removeFromWatchlist()`: Removes content from watchlist

### Continue Watching
- `updateContinueWatching()`: Updates progress for continue watching feature

### Preferences
- `updatePreferences()`: Updates user preferences (genres, languages)

### Utilities
- `checkEmailExists()`: Checks if email already exists in system
- `updateSubscription()`: Updates user subscription plan

## Usage Examples

### Complete Sign-up Process
```dart
final authService = AuthServiceExample(
  authCubit: authCubit,
  authApiService: authApiService,
);

await authService.completeSignUp(
  email: 'user@example.com',
  password: 'password123',
  username: 'john_doe',
);
```

### Load User Profile After Login
```dart
// After Firebase authentication succeeds
final userProfile = await authApiService.getUserProfile(userId);
```

### Add to Watchlist
```dart
await authApiService.addToWatchlist(
  userId: 'user123',
  contentId: 'movie456',
);
```

## Error Handling
All methods throw `Exception` with descriptive error messages. Use try-catch blocks:

```dart
try {
  await authApiService.getUserProfile(userId);
} catch (e) {
  print('Error: $e');
  // Show error message to user
}
```

## API Endpoint Structure
The service expects the following API structure:

- `POST /api/users` - Create user
- `GET /api/users/{userId}` - Get user profile  
- `PUT /api/users/{userId}` - Update user profile
- `DELETE /api/users/{userId}` - Delete user
- `POST /api/users/{userId}/watchlist` - Add to watchlist
- `DELETE /api/users/{userId}/watchlist/{contentId}` - Remove from watchlist
- `POST /api/users/{userId}/continue-watching` - Update continue watching
- `PUT /api/users/{userId}/preferences` - Update preferences
- `GET /api/users/check-email` - Check email existence
- `PATCH /api/users/{userId}/subscription` - Update subscription

## Testing
You can mock the `http.Client` for testing:

```dart
final mockClient = MockClient();
final authApiService = AuthApiService(client: mockClient);
```

## Dependencies
- `http: ^1.1.0` (already in pubspec.yaml)
- Firebase Auth (already integrated)
- User model from `models/user_model.dart`
