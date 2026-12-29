import 'package:material_ui/material_ui.dart';

class AppColors {
  static const purple = Color(0xFF6B2F87);
  static const background = Color(0xFFE9DDF3);
  static const green = Color(0xFF43875A);
  static const amber = Color(0xFFAD7B2C);
  static const red = Color(0xFFB43C3C);
}

class AppTheme {
    static ThemeData light() {
        return ThemeData(
            colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.purple,
                primary: AppColors.purple,
            ),
            scaffoldBackgroundColor: AppColors.background,
        );
    }
    static ThemeData dark() {
        return ThemeData(
            colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.purple,
                brightness: Brightness.dark,
            ),
        );
    }

}

final themeMode = ValueNotifier(ThemeMode.light);

