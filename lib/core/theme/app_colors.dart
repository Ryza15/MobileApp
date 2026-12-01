import 'package:material_ui/material_ui.dart';

/// Palet warna utama aplikasi Jelajah Nusantara.
/// Sumber palet: https://colorhunt.co/palette/f7f1deb0ba999d66384e220f
class AppColors {
  AppColors._();

  // Palet utama dari Color Hunt
  static const Color warmIvory = Color(0xFFF7F1DE);
  static const Color sageOlive = Color(0xFFB0BA99);
  static const Color warmCaramel = Color(0xFF9D6638);
  static const Color deepEspresso = Color(0xFF4E220F);

  // Warna permukaan & netral turunan agar harmonis dan mudah dibaca
  static const Color pageBackground = Colors.white;
  static const Color cardSurface = Colors.white;
  static const Color sageSoft = Color(0xFFE7EAD9);
  static const Color ivoryBorder = Color(0xFFE5DEC9);
  static const Color textMuted = Color(0xFF7A5E4B);
}
