import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'controllers/auth_controller.dart';
import 'theme/app_theme.dart';
import 'views/login_page.dart';
import 'views/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Responsi',
      debugShowCheckedModeBanner:
          false, // Menghilangkan banner debug di pojok kanan atas
      theme: ThemeData(
        // Menerapkan warna latar belakang iOS-style yang sudah kita set di theme
        scaffoldBackgroundColor: AppColors.backgroundLight,
        primaryColor: AppColors.primaryBlack,

        // Integrasi font Inter global agar senada dengan konfigurasi font sebelumnya
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),

        // Konfigurasi global color scheme untuk komponen bawaan Flutter
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlack,
          primary: AppColors.primaryBlack,
          background: AppColors.backgroundLight,
          surface: AppColors.surfaceWhite,
        ),
      ),

      // Menggunakan FutureBuilder untuk menangani logika auto-login via SharedPreferences
      home: FutureBuilder<bool>(
        future: AuthController().isLoggedIn(),
        builder: (context, snapshot) {
          // Tampilan loading sementara saat aplikasi membaca data memori lokal
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: AppColors.backgroundLight,
              body: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryBlack,
                  strokeWidth: 3,
                ),
              ),
            );
          }

          // Alur Navigasi: Jika status true langsung ke MainPage, jika false/null ke LoginPage
          if (snapshot.hasData && snapshot.data == true) {
            return const MainPage();
          } else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}
