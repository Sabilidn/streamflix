// services/auth_service_example.dart
// Example of how to integrate AuthApiService with AuthCubit
import 'package:streamflix/cubits/auth/auth_cubit.dart';
import 'package:streamflix/services/auth_api_service.dart';

class AuthServiceExample {
  final AuthCubit authCubit;
  final AuthApiService authApiService;

  AuthServiceExample({
    required this.authCubit,
    required this.authApiService,
  });

  /// Example: Complete sign-up process with Firebase Auth + Backend API
  Future<void> completeSignUp({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      // 1. Sign up with Firebase Auth
      final error = await authCubit.signUp(
        email: email,
        password: password,
        name: username,
      );

      if (error != null) {
        throw Exception(error);
      }

      // 2. Get current user from Firebase
      final currentUser = authCubit.state;
      if (currentUser is AuthAuthenticated) {
        // 3. Create user profile in backend
        await authApiService.createUserProfile(
          userId: currentUser.userId,
          email: currentUser.email,
          username: username,
          profilePicture: '', // Default profile picture
          subscription: 'free', // Default subscription
        );
      }
    } catch (e) {
      throw Exception('Failed to complete sign up: $e');
    }
  }

  /// Example: Get user profile after login
  Future<void> loadUserProfile() async {
    try {
      final currentUser = authCubit.state;
      if (currentUser is AuthAuthenticated) {
        // Fetch user profile from backend
        final userProfile = await authApiService.getUserProfile(
          currentUser.userId,
        );
        
        // You can now use the userProfile data throughout your app
        print('User profile loaded: ${userProfile.username}');
      }
    } catch (e) {
      print('Failed to load user profile: $e');
    }
  }

  /// Example: Add content to watchlist
  Future<void> addContentToWatchlist(String contentId) async {
    try {
      final currentUser = authCubit.state;
      if (currentUser is AuthAuthenticated) {
        await authApiService.addToWatchlist(
          userId: currentUser.userId,
          contentId: contentId,
        );
        print('Content added to watchlist successfully');
      }
    } catch (e) {
      print('Failed to add to watchlist: $e');
    }
  }

  /// Example: Update continue watching progress
  Future<void> updateWatchingProgress({
    required String contentId,
    required int currentTime,
  }) async {
    try {
      final currentUser = authCubit.state;
      if (currentUser is AuthAuthenticated) {
        await authApiService.updateContinueWatching(
          userId: currentUser.userId,
          contentId: contentId,
          currentTime: currentTime,
        );
        print('Watching progress updated successfully');
      }
    } catch (e) {
      print('Failed to update watching progress: $e');
    }
  }
}
