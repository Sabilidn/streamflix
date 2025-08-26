// cubits/splash/splash_cubit_simple.dart
import 'package:bloc/bloc.dart';
import 'package:streamflix/cubits/splash/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  void checkAuthenticationStatus() async {
    emit(SplashLoading());
    
    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulate loading
      
      // For now, always go to onboarding since we don't have auth
      emit(SplashComplete('/onboarding'));
    } catch (e) {
      emit(SplashError('Failed to check authentication status: $e'));
    }
  }
}
