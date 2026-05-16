import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundLight = Color(0xFFF7F8FA);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF111111);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color primaryBlack = Color(0xFF000000);
  static const Color borderLight = Color(0xFFE5E5EA);
}

class AppStyles {
  static Border outlineBorder = Border.all(
    color: AppColors.borderLight,
    width: 1.0,
  );

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];

  // TAMBAHAN BARU: Shadow lembut untuk Floating Navbar
  static List<BoxShadow> floatingNavShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      spreadRadius: 5,
      offset: const Offset(0, 8),
    ),
  ];
}

class DarkGradientOverlay extends StatelessWidget {
  final Widget child;

  const DarkGradientOverlay({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.3),
                Colors.black.withOpacity(0.8),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
