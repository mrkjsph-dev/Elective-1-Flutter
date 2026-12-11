import 'package:flutter/material.dart';

class AdminHeader extends StatelessWidget {
  const AdminHeader({super.key});

  static const brand = Color(0xFF94151D);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 12, 20, 10),
      child: Row(
        children: [
          const Icon(Icons.eco_outlined, color: brand, size: 36),
          const SizedBox(width: 7),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'iULAT',
                style: TextStyle(
                  color: brand,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.2,
                  height: 1,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Admin-Brgy. Salitran 1',
                style: TextStyle(color: brand, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
