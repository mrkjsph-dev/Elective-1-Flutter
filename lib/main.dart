
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/splash_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const IulatApp());
}

class IulatApp extends StatelessWidget {
  const IulatApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fontFamily = GoogleFonts.plusJakartaSans().fontFamily;

    return MaterialApp(
      title: 'iULAT',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: fontFamily,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.surface,
        ),
      ),

      /* Ito ay para sa mobile view sa desktop.
         Kung full screen, tanggalin nalang builder property sa MaterialApp.
         Placeholder palang nasa home_screen.dart -LOPENA
      */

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
