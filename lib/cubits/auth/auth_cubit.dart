import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:streamflix/cubits/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final firebase_auth.FirebaseAuth _auth;
  StreamSubscription<firebase_auth.User?>? _authSubscription;

  AuthCubit({firebase_auth.FirebaseAuth? auth}) 
      : _auth = auth ?? firebase_auth.FirebaseAuth.instance,
        super(AuthInitial()) {
    _authSubscription = _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(firebase_auth.User? user) async {
    if (user == null) {
      emit(AuthUnauthenticated());
    } else {
      emit(AuthAuthenticated(
        userId: user.uid,
        email: user.email ?? '',
      ));
    }
  }

  Future<bool> isAuthenticated() async {
    final user = _auth.currentUser;
    return user != null;
  }

  Future<String?> signIn({required String email, required String password}) async {
    try {
      emit(AuthLoading());
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // No error
    } on firebase_auth.FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? 'Authentication failed'));
      return e.message ?? 'Authentication failed';
    } catch (e) {
      emit(AuthError('An unexpected error occurred'));
      return 'An unexpected error occurred';
    }
  }

  Future<String?> signUp({required String email, required String password, required String name}) async {
    try {
      emit(AuthLoading());
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // You can add user data to Firestore here if needed
      return null; // No error
    } on firebase_auth.FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? 'Registration failed'));
      return e.message ?? 'Registration failed';
    } catch (e) {
      emit(AuthError('An unexpected error occurred'));
      return 'An unexpected error occurred';
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      emit(AuthError('Failed to sign out: $e'));
    }
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
