import 'package:bloc/bloc.dart';
import 'package:streamflix/cubits/auth/auth_cubit.dart';
import 'package:streamflix/cubits/splash/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final AuthCubit authCubit;

  SplashCubit({required this.authCubit}) : super(SplashInitial());

  void checkAuthenticationStatus() async {
    emit(SplashLoading());
    
    try {
      // Check if user is authenticated
      final isAuthenticated = await authCubit.isAuthenticated();
      
      await Future.delayed(const Duration(seconds: 2)); // Simulate loading
      
      if (isAuthenticated) {
        emit(SplashComplete('/home'));
      } else {
        emit(SplashComplete('/onboarding'));
      }
    } catch (e) {
      emit(SplashError('Failed to check authentication status: $e'));
    }
  }
}
