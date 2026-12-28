import 'package:flutter/material.dart';
import 'lib/Admin/admin_shell.dart';

void main() {
  runApp(const IulatAdminApp());
}

class IulatAdminApp extends StatelessWidget {
  const IulatAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iULAT Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F7F4),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF94151D)),
        fontFamily: 'Roboto',
      ),
      home: const AdminShell(),
    );
  }
}
