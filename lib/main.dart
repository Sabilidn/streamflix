// main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:streamflix/cubits/auth/auth_cubit.dart';
import 'package:streamflix/cubits/content/content_cubit.dart';
import 'package:streamflix/cubits/splash/splash_cubit.dart';
import 'package:streamflix/navigation/app_navigation.dart';
import 'package:streamflix/screens/content_detail_screen.dart';
import 'package:streamflix/screens/home_screen.dart';
import 'package:streamflix/screens/login_screen.dart';
import 'package:streamflix/screens/onboarding_screen.dart';
import 'package:streamflix/screens/splash_screen.dart';
import 'package:streamflix/screens/watch_screen.dart';
import 'package:streamflix/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => ContentCubit()),
        BlocProvider(
          create: (context) => SplashCubit(
            authCubit: context.read<AuthCubit>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'StreamFlix',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        navigatorKey: AppNavigation.navigatorKey,
        home: const SplashScreen(),
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppNavigation.splash:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case AppNavigation.onboarding:
              return MaterialPageRoute(builder: (_) => const OnboardingScreen());
            case AppNavigation.login:
              return MaterialPageRoute(builder: (_) => const LoginScreen());
            case AppNavigation.home:
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case AppNavigation.contentDetail:
              final args = settings.arguments as Map<String, dynamic>?;
              final contentId = args?['contentId'] as String?;
              return MaterialPageRoute(
                builder: (_) => ContentDetailScreen(contentId: contentId ?? ''),
              );
            case AppNavigation.watch:
              final args = settings.arguments as Map<String, dynamic>?;
              final content = args?['content'];
              return MaterialPageRoute(
                builder: (_) => WatchScreen(content: content),
              );
            default:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
