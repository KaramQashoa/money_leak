import 'package:material_ui/material_ui.dart';
import 'core/l10n/strings.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';

// ראשי להפעיל את האפליקציה

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp(
        title: 'הכסף נוזל',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: mode,
        builder: (context, child) => ValueListenableBuilder(
          valueListenable: language,
          builder: (_, lang, _) => LanguageScope(
            notifier: language,
            child: Directionality(
              textDirection: lang == 'en' ? TextDirection.ltr : TextDirection.rtl,
              child: child!,
            ),
          ),
        ),
        // התחלה ממסך log-in
        home: const LoginScreen(),
      ),
    );
  }
}
