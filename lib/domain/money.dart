import 'package:material_ui/material_ui.dart';

final currency = ValueNotifier('ILS');

const ilsPerUsd = 3.33; // بنك إسرائيل 28/12/2026

int convert(int minor, String from, String to) {
  if (from == to) return minor;
  return from == 'USD'
      ? (minor * ilsPerUsd).round()
      : (minor / ilsPerUsd).round();
}

String money(int minor) =>
    '${currency.value == 'USD' ? r'$' : '₪'}${(minor / 100).toStringAsFixed(2)}';