import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Admin/admin_shell.dart';

void main() {
  runApp(const IulatAdminApp());
}

class IulatAdminApp extends StatelessWidget {
  const IulatAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fontFamily = GoogleFonts.plusJakartaSans().fontFamily;

    return MaterialApp(
      title: 'iULAT Admin',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: fontFamily,
        scaffoldBackgroundColor: const Color(0xFFF8F7F4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF94151D),
          primary: const Color(0xFF94151D),
          surface: const Color(0xFFF9F7F3),
        ),
      ),

      // Keep the Admin interface phone-sized on desktop.
      builder: (context, child) {
        return Container(
          color: const Color(0xFFE6E2DB),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: child,
            ),
          ),
        );
      },

      home: const AdminShell(),
    );
  }
}
