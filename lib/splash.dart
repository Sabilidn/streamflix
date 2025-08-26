import 'dart:async';
import 'package:flutter/material.dart';

/// A polished splash screen suitable for a Netflix‑style app.
///
/// Features
/// - Dark cinematic gradient background
/// - Logo fade + scale animation
/// - Minimal progress indicator
/// - Boots async tasks (e.g., preload, remote config)
/// - Routes users to Home or Sign‑In depending on `checkAuth`
///
/// Usage
/// ```dart
/// // main.dart
/// MaterialApp(
///   debugShowCheckedModeBanner: false,
///   theme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
///   initialRoute: SplashScreen.routeName,
///   routes: {
///     SplashScreen.routeName: (_) => SplashScreen(
///       // Replace with your own implementations
///       checkAuth: () async {
///         // TODO: check persisted auth/session token
///         await Future.delayed(const Duration(milliseconds: 250));
///         return false; // return true if already logged in
///       },
///       preload: () async {
///         // TODO: warm up services, load remote config, cache images, etc.
///         await Future.delayed(const Duration(milliseconds: 500));
///       },
///     ),
///     AppRoutes.home: (_) => const Placeholder(),
///     AppRoutes.signIn: (_) => const Placeholder(),
///   },
/// );
/// ```
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.minDisplayTime = const Duration(milliseconds: 1200),
    this.checkAuth,
    this.preload,
  });

  static const String routeName = '/splash';

  /// Ensures the splash remains visible at least this long for a smooth feel.
  final Duration minDisplayTime;

  /// Returns `true` if user is authenticated; `false` otherwise.
  final Future<bool> Function()? checkAuth;

  /// Optional warm‑up work: remote config, database open, caching, etc.
  final Future<void> Function()? preload;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    // Start the logo animation immediately.
    _controller.forward();

    // Begin boot sequence.
    unawaited(_boot());
  }

  Future<void> _boot() async {
    try {
      // Enforce a minimal splash time for visual consistency.
      final delayed = Future<void>.delayed(widget.minDisplayTime);

      // Run optional warm‑up task.
      final preload = widget.preload?.call() ?? Future<void>.value();

      await Future.wait<void>([delayed, preload]);

      // Auth check decides where to go next.
      final isAuthed = await (widget.checkAuth?.call() ??
          Future<bool>.value(false));

      if (!mounted) return;

      // Gentle fade before navigation.
      await _controller.reverseDuration(const Duration(milliseconds: 250));
      await _controller.reverse();

      if (!mounted) return;

      Navigator.of(context).pushReplacementNamed(
        isAuthed ? AppRoutes.home : AppRoutes.signIn,
      );
    } catch (e) {
      // In case of errors during boot, fall back to sign‑in.
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: 'Splash Screen',
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0B0B0F), // deep near‑black
                Color(0xFF131319),
                Color(0xFF000000),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Subtle vignette overlay for cinematic look.
              Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -0.3),
                    radius: 1.2,
                    colors: [Colors.transparent, Colors.black87],
                    stops: [0.65, 1.0],
                  ),
                ),
              ),

              // Centered animated logo
              Center(
                child: FadeTransition(
                  opacity: _fade,
                  child: ScaleTransition(
                    scale: _scale,
                    child: _Logo(theme: theme),
                  ),
                ),
              ),

              // Minimal progress bar at the very bottom
              Positioned(
                left: 24,
                right: 24,
                bottom: 36,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeInOut,
                  builder: (context, value, child) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: value < 0.95 ? value : null, // become indeterminate near end
                        minHeight: 4,
                        backgroundColor: Colors.white10,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    // Prefer an asset logo if available; fallback to styled text.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Replace with your asset and ensure it's declared in pubspec.yaml
        // Image.asset('assets/logo.png', width: 120, height: 120),
        Container(
          width: 96,
          height: 96,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.red.shade700,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(blurRadius: 24, spreadRadius: -8, offset: Offset(0, 8)),
            ],
          ),
          child: Text(
            'N',
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: -2,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'NetfliX‑like',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

/// Centralized route names used by the splash screen.
/// In your project, you may already have a router — keep these in sync.
abstract class AppRoutes {
  static const String home = '/home';
  static const String signIn = '/sign-in';
}

/// Utility to explicitly mark a future we don't await; avoids analyzer lints.
void unawaited(Future<void> future) {}
