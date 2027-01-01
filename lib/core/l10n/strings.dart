import 'package:material_ui/material_ui.dart';

final language = ValueNotifier('he');

// العبري هو المفتاح، وبعده [عربي، إنجليزي]
const translations = {
  'הגדרות': ['الإعدادات', 'Settings'],
  'שפה': ['اللغة', 'Language'],
  'מטבע': ['العملة', 'Currency'],
  'תזכורות': ['التذكيرات', 'Reminders'],
  'יום לפני': ['قبل يوم', '1 day before'],
  'יומיים לפני': ['قبل يومين', '2 days before'],
  'שבוע לפני': ['قبل أسبوع', '1 week before'],
  'מצב כהה': ['الوضع الغامق', 'Dark mode'],
  'ייצוא / גיבוי': ['تصدير / نسخ احتياطي', 'Export / Backup'],
  'שחזור מגיבוי': ['استرجاع نسخة', 'Restore backup'],
  'התנתקות': ['تسجيل الخروج', 'Log out'],
  'בית': ['الرئيسية', 'Home'],
  'המנויים שלי': ['اشتراكاتي', 'My subscriptions'],
  'קטגוריות': ['التصنيفات', 'Categories'],
  'מנוי חדש': ['اشتراك جديد', 'New subscription'],
  'קטגוריה': ['تصنيف', 'Category'],
  'תאריך התשלום הבא': ['تاريخ الدفع القادم', 'Next payment date'],
  'תקופת ניסיון': ['فترة تجريبية', 'Trial period'],
  'הוסף מנוי': ['إضافة اشتراك', 'Add subscription'],
  'ללא': ['بدون', 'None'],
  'חודש': ['شهر', '1 month'],
  'החודש: ': ['هالشهر: ', 'This month: '],
  'חודשים': ['أشهر', 'months'],
  'חודשי': ['شهري', 'Monthly'],
  'שנתי': ['سنوي', 'Yearly'],
  'מוזיקה': ['موسيقى', 'Music'],
  'סרטים וטלוויזיה': ['أفلام وتلفزيون', 'Movies & TV'],
  'ענן ואחסון': ['سحابة وتخزين', 'Cloud & Storage'],
  'משחקים': ['ألعاب', 'Games'],
  'תוכנה ו-AI': ['برمجيات وذكاء اصطناعي', 'Software & AI'],
  'כושר ובריאות': ['لياقة وصحة', 'Fitness & Health'],
  'לימודים': ['دراسة', 'Education'],
  'חדשות וקריאה': ['أخبار وقراءة', 'News & Reading'],
  'תקשורת': ['اتصالات', 'Communication'],
  'אחר': ['أخرى', 'Other'],
  'חפיפה בקטגוריה: ': ['تداخل في التصنيف: ', 'Overlap in category: '],
  'אין עדיין מנויים': ['لا توجد اشتراكات بعد', 'No subscriptions yet'],
  'אין עדיין נתונים': ['لا توجد بيانات بعد', 'No data yet'],
  'שם המנוי': ['اسم الاشتراك', 'Subscription name'],
  'סכום': ['المبلغ', 'Price'],
  'בחר תאריך': ['اختر تاريخ', 'Select date'],
  'כניסה / הרשמה': ['دخول / تسجيل', 'Log in / Sign up'],
  'מעקב מנויים וחיובים חוזרים': ['متابعة الاشتراكات والدفعات المتكررة', 'Track subscriptions and recurring charges'],
  'כניסה': ['دخول', 'Log in'],
  'הרשמה': ['تسجيل', 'Sign up'],
  'שם משתמש': ['اسم المستخدم', 'Username'],
  'סיסמה': ['كلمة السر', 'Password'],
  'שם מלא': ['الاسم الكامل', 'Full name'],
  'הכסף נוזל': ['تضيع الاموال', 'Money Leak'],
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