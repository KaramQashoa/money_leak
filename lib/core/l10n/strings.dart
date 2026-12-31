import 'package:material_ui/material_ui.dart';

final language = ValueNotifier('he');

// العبري هو المفتاح، وبعده [عربي، إنجليزي]
const translations = {
  'הגדרות': ['الإعدادات', 'Settings'],
  'שפה': ['اللغة', 'Language'],
  'מטבע ברירת מחדל': ['العملة', 'Currency'],
  'תזכורות': ['التذكيرات', 'Reminders'],
  'יום לפני': ['قبل يوم', '1 day before'],
  'יומיים לפני': ['قبل يومين', '2 days before'],
  'שבוע לפני': ['قبل أسبوع', '1 week before'],
  'מצב כהה': ['الوضع الغامق', 'Dark mode'],
  'ייצוא / גיבוי': ['تصدير / نسخ احتياطي', 'Export / Backup'],
  'שחזור מגיבוי': ['استرجاع نسخة', 'Restore backup'],
  'התנתקות': ['تسجيل الخروج', 'Log out'],
  'בית': ['الرئيسية', 'Home'],
  'קטגוריות': ['التصنيفات', 'Categories'],
};

class LanguageScope extends InheritedNotifier<ValueNotifier<String>> {
  const LanguageScope({super.key, super.notifier, required super.child});
}

extension Tr on BuildContext {
  String tr(String he) {
    dependOnInheritedWidgetOfExactType<LanguageScope>();
    final t = translations[he];
    if (language.value == 'he' || t == null) return he;
    return language.value == 'ar' ? t[0] : t[1];
  }
}