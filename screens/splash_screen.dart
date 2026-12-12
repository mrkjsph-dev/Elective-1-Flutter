import 'package:material_ui/material_ui.dart';
import 'intro_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Color cream = Color(0xFFF9F7F3);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Run once only (didChangeDependencies can be called more than once)
    if (!_started) {
      _started = true;
      _preloadAndContinue();
    }
  }

  Future<void> _preloadAndContinue() async {
    // Load both images into memory BEFORE leaving the splash
    await Future.wait([
      precacheImage(const AssetImage('assets/images/butterfly.png'), context),
      precacheImage(const AssetImage('assets/images/iulat_logo.png'), context),
    ]);

    // Keep the splash visible for 2.5 seconds
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, _, _) => const IntroScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: Center(
        child: Image.asset(
          'assets/images/butterfly.png',
          width: 95,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}