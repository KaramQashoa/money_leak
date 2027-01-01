import 'package:material_ui/material_ui.dart';

// كلاس مؤقت، بمرحلة الكلاسات منوسّعه
class Subscription {
  const Subscription({
    required this.name,
    required this.category,
    required this.amountMinor,
    required this.isYearly,
    required this.nextDate,
    required this.trialMonths,
    required this.currencyCode,
  });

  final String name;
  final String category;
  final int amountMinor; // بالأغورات
  final bool isYearly;
  final DateTime nextDate;
  final int trialMonths;
  final String currencyCode;

  int get monthlyMinor => isYearly ? (amountMinor / 12).round() : amountMinor;
}

final subscriptions = ValueNotifier<List<Subscription>>([]);