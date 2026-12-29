import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';
import '../main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isRegister = false;

  Widget tabButton(String text, bool value) {
    final child = Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
    void onPressed() => setState(() => isRegister = value);

    return Expanded(
      child: SizedBox(
        height: 48,
        child: isRegister == value
            ? FilledButton(onPressed: onPressed, child: child)
            : OutlinedButton(onPressed: onPressed, child: child),
      ),
    );
  }

  Widget inputField(String label, {bool isPassword = false}) {
    return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: TextField(
            obscureText: isPassword,
            decoration: InputDecoration(
                labelText: label,
                filled: true,
                fillColor: Colors.white,
                border: const OutlineInputBorder(),
            ),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // כותרית
      appBar: AppBar(
        title: const Text('כניסה / הרשמה', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.purple)),
        centerTitle: true,
        backgroundColor: AppColors.background,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // לוגו
            const CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.purple,
              child: Text(
                '₪',
                style: TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'הכסף נוזל',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppColors.purple,
              ),
            ),
            const SizedBox(height: 8),
            const Text('מעקב מנויים וחיובים חוזרים'),
            const SizedBox(height: 24),
            // כפתורים
            Row(
              children: [
                tabButton('כניסה', false),
                const SizedBox(width: 18),
                tabButton('הרשמה', true),
              ],
            ),
            // שדות קלט
            const SizedBox(height: 12),
            inputField('שם משתמש'),
            inputField('סיסמה', isPassword: true),
            if (isRegister) inputField('שם מלא'),
            const SizedBox(height: 24),
            SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                    onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const MainScreen()),
                    ),
                    child: const Text('כניסה', style: TextStyle(fontSize: 18)),
                ),
            ),
          ],
        ),
      ),
    );
  }
}