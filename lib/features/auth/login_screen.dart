import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';
import '../../core/theme/app_theme.dart';
import '../main_screen.dart';

// מסך כניסה והרשמה

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// עריכת כפטורים

class _LoginScreenState extends State<LoginScreen> {
  bool isRegister = false;

  String username = '';
  String password = '';
  String fullName = '';

  bool get isValid =>
    username.trim().isNotEmpty &&
    password.isNotEmpty &&
    (!isRegister || fullName.trim().isNotEmpty);

  Widget tabButton(String text, bool value) {
    final child = Text(
      context.tr(text),
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
    void onPressed() => setState(() {
      isRegister = value;
      fullName = ''; // خانة الاسم بترجع فاضية
    });

    return Expanded(
      child: SizedBox(
        height: 48,
        child: isRegister == value
            ? FilledButton(onPressed: onPressed, child: child)
            : OutlinedButton(onPressed: onPressed, child: child),
      ),
    );
  }

  // שדה קלט

  Widget inputField(String label, ValueChanged<String> onChanged,{bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextField(
        onChanged: (v) => setState(() => onChanged(v)),
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: context.tr(label),
          filled: true,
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
        title: Text(
          context.tr('כניסה / הרשמה'),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.purple,
          ),
        ),
        centerTitle: true,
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
            Text(
              context.tr('הכסף נוזל'),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppColors.purple,
              ),
            ),
            const SizedBox(height: 8),
            Text(context.tr('מעקב מנויים וחיובים חוזרים')),
            const SizedBox(height: 24),
            // כפתורים
            Row(
              children: [
                tabButton(context.tr('כניסה'), false),
                const SizedBox(width: 18),
                tabButton(context.tr('הרשמה'), true),
              ],
            ),
            // שדות קלט
            const SizedBox(height: 12),
            inputField(context.tr('שם משתמש'), (v) => username = v),
            inputField(context.tr('סיסמה'), (v) => password = v, isPassword: true),
            if (isRegister) inputField(context.tr('שם מלא'), (v) => fullName = v),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: isValid
                ? () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MainScreen()),
                )
                : null,
                child: Text(context.tr('כניסה'), style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
