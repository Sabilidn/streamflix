// services/auth_api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:streamflix/models/user_model.dart';

class AuthApiService {
  static const String _baseUrl = 'https://your-api-endpoint.com/api'; // Replace with your actual API endpoint
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  final http.Client client;

  AuthApiService({http.Client? client}) : client = client ?? http.Client();

  /// Creates a new user profile in the backend after Firebase authentication
  Future<User> createUserProfile({
    required String userId,
    required String email,
    required String username,
    String profilePicture = '',
    String subscription = 'free',
  }) async {
    try {
      final response = await client.post(
        Uri.parse('$_baseUrl/users'),
        headers: _headers,
        body: jsonEncode({
          'id': userId,
          'email': email,
          'username': username,
          'profilePicture': profilePicture,
          'subscription': subscription,
          'watchlist': [],
          'continueWatching': [],
          'preferences': {
            'genres': [],
            'languages': [],
          },
        }),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return User.fromJson(responseData);
      } else {
        throw Exception('Failed to create user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to create user profile: $e');
    }
  }

  /// Fetches user profile from the backend
  Future<User> getUserProfile(String userId) async {
    try {
      final response = await client.get(
        Uri.parse('$_baseUrl/users/$userId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return User.fromJson(responseData);
      } else {
        throw Exception('Failed to fetch user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch user profile: $e');
    }
  }

  /// Updates user profile
  Future<User> updateUserProfile({
    required String userId,
    required User user,
  }) async {
    try {
      final response = await client.put(
        Uri.parse('$_baseUrl/users/$userId'),
        headers: _headers,
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return User.fromJson(responseData);
      } else {
        throw Exception('Failed to update user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update user profile: $e');
    }
  }

  /// Adds content to user's watchlist
  Future<void> addToWatchlist({
    required String userId,
    required String contentId,
  }) async {
    try {
      final response = await client.post(
        Uri.parse('$_baseUrl/users/$userId/watchlist'),
        headers: _headers,
        body: jsonEncode({'contentId': contentId}),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to add to watchlist: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to add to watchlist: $e');
    }
  }

  /// Removes content from user's watchlist
  Future<void> removeFromWatchlist({
    required String userId,
    required String contentId,
  }) async {
    try {
      final response = await client.delete(
        Uri.parse('$_baseUrl/users/$userId/watchlist/$contentId'),
        headers: _headers,
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to remove from watchlist: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to remove from watchlist: $e');
    }
  }

  /// Updates continue watching progress
  Future<void> updateContinueWatching({
    required String userId,
    required String contentId,
    required int currentTime,
  }) async {
    try {
      final response = await client.post(
        Uri.parse('$_baseUrl/users/$userId/continue-watching'),
        headers: _headers,
        body: jsonEncode({
          'contentId': contentId,
          'currentTime': currentTime,
          'lastWatched': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to update continue watching: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update continue watching: $e');
    }
  }

  /// Updates user preferences
  Future<void> updatePreferences({
    required String userId,
    required List<String> genres,
    required List<String> languages,
  }) async {
    try {
      final response = await client.put(
        Uri.parse('$_baseUrl/users/$userId/preferences'),
        headers: _headers,
        body: jsonEncode({
          'genres': genres,
          'languages': languages,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update preferences: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update preferences: $e');
    }
  }

  /// Deletes user account
  Future<void> deleteUserAccount(String userId) async {
    try {
      final response = await client.delete(
        Uri.parse('$_baseUrl/users/$userId'),
        headers: _headers,
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete user account: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete user account: $e');
    }
  }

  /// Checks if email exists in the system
  Future<bool> checkEmailExists(String email) async {
    try {
      final response = await client.get(
        Uri.parse('$_baseUrl/users/check-email?email=$email'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return responseData['exists'] ?? false;
      } else {
        throw Exception('Failed to check email existence: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to check email existence: $e');
    }
  }

  /// Updates user subscription plan
  Future<User> updateSubscription({
    required String userId,
    required String subscriptionPlan,
  }) async {
    try {
      final response = await client.patch(
        Uri.parse('$_baseUrl/users/$userId/subscription'),
        headers: _headers,
        body: jsonEncode({'subscription': subscriptionPlan}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return User.fromJson(responseData);
      } else {
        throw Exception('Failed to update subscription: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update subscription: $e');
    }
  }

  /// Close the HTTP client
  void close() {
    client.close();
  }
}
