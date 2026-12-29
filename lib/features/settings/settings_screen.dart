import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget row(String title, String value) {
    return Card(
      color: Colors.white,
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
      appBar: AppBar(title: const Text('הגדרות'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
            row('שפה', 'עברית'),
            row('מטבע ברירת מחדל', '₪ ILS'),
            row('תזכורת ברירת מחדל', '2 ימים לפני'),
            row('מצב כהה', 'כבוי'),
            button('ייצוא / גיבוי'),
            button('שחזור מגיבוי'),
            const SizedBox(height: 24),
            FilledButton(
                style: FilledButton.styleFrom(backgroundColor: AppColors.red),
                onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                ),
                child: const Text('התנתקות', style: TextStyle(fontSize: 21)),
            ),
        ],
      ),
    );
  }
}