import 'package:material_ui/material_ui.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const IulatApp());
}

class IulatApp extends StatelessWidget {
  const IulatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iULAT',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

/* Ito ay para sa mobile view sa desktop. 
Kung full screen, tanggalin nalang builder property sa MaterialApp. 
Placeholder palang nasa home_screen.dart -LOPENA

import 'package:material_ui/material_ui.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const IulatApp());
}

class IulatApp extends StatelessWidget {
  const IulatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iULAT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Inter'),
      builder: (context, child) {
        return Container(
          color: const Color(0xFFE6E2DB), // side background on wide screens
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: child,
            ),
          ),
        );
      },
      home: const SplashScreen(),
    );
  }
}
*/