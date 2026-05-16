import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';

/// KONFIGURASI TYPOGRAPHY (UKURAN & FONT LENGKAP)
class AppFont {
  // H1: Untuk Judul Besar (AppBar, Header Utama)
  static TextStyle h1 = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  // H2: Untuk Judul Detail Artikel / Berita
  static TextStyle h2 = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // H3: Untuk Judul Card / Item di List (List Page)
  static TextStyle h3 = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body: Untuk teks deskripsi / summary panjang
  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5, // Jarak antar baris agar nyaman dibaca
  );

  // Caption: Untuk tanggal publish, nama author, atau teks kecil lainnya
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // Button: Untuk teks di dalam tombol (seperti tombol Login/Register)
  static TextStyle buttonText = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white, // Khusus tombol biasanya kontras penuh
  );
}
