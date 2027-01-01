import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';
import '../../core/theme/app_theme.dart';
import '../auth/login_screen.dart';

// מסך הגדרות

final reminderDays = ValueNotifier(2); // الافتراضي للتذكير يومين
final currency = ValueNotifier('ILS');

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget row(String title, String value) {
    return Card(
      child: ListTile(title: Text(title), trailing: Text(value)),
    );
  }

  Widget button(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: OutlinedButton(onPressed: () {}, child: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('הגדרות')), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          
          // language picker
          Card(
            child: ListTile(
              title: Text(context.tr('שפה')),
              trailing: DropdownButton<String>(
                value: language.value,
                items: const [
                  DropdownMenuItem(value: 'he', child: Text('עברית')),
                  DropdownMenuItem(value: 'ar', child: Text('العربية')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                ],
                onChanged: (v) => language.value = v!,
              ),
            ),
          ),

          // currency picker
          ValueListenableBuilder(
            valueListenable: currency,
            builder: (context, code, _) => Card(
              child: ListTile(
                title: Text(context.tr('מטבע')),
                trailing: DropdownButton<String>(
                  value: code,
                  items: const [
                    DropdownMenuItem(value: 'ILS', child: Text('₪ ILS')),
                    DropdownMenuItem(value: 'USD', child: Text(r'$ USD')),
                  ],
                  onChanged: (v) => currency.value = v!,
                ),
              ),
            ),
          ),
          
          // reminder days picker
          ValueListenableBuilder(
            valueListenable: reminderDays,
            builder: (context, days, _) => Card(
              child: ListTile(
                title: Text(context.tr('תזכורות')),
                trailing: DropdownButton<int>(
                  value: days,
                  items: [
                    DropdownMenuItem(value: 1, child: Text(context.tr('יום לפני'))),
                    DropdownMenuItem(value: 2, child: Text(context.tr('יומיים לפני'))),
                    DropdownMenuItem(value: 7, child: Text(context.tr('שבוע לפני'))),
                  ],
                  onChanged: (v) => reminderDays.value = v!,
                ),
              ),
            ),
          ),

          ValueListenableBuilder(
            valueListenable: themeMode,
            builder: (context, mode, _) => Card(
              child: SwitchListTile(
                title: Text(context.tr('מצב כהה')),
                value: mode == ThemeMode.dark,
                onChanged: (on) =>
                    themeMode.value = on ? ThemeMode.dark : ThemeMode.light,
              ),
            ),
          ),

          button(context.tr('ייצוא / גיבוי')),
          button(context.tr('שחזור מגיבוי')),
          const SizedBox(height: 24),
          // כפתור התנתקות
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.red),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            ),
            child: Text(context.tr('התנתקות'), style: const TextStyle(fontSize: 21)),
          ),
        ],
      ),
    );
  }
}