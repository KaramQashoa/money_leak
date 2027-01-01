import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';
import '../../domain/app_category.dart';
import '../../domain/subscription.dart';
import '../../domain/money.dart';

// מסך בית

String shekel(int minor) => '₪${(minor / 100).toStringAsFixed(2)}';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('המנויים שלי')), centerTitle: true),
      body: ListenableBuilder(
        listenable: Listenable.merge([subscriptions, currency]),
        builder: (context, _) { 
          final subs = subscriptions.value;
          if (subs.isEmpty) {
            return Center(child: Text(context.tr('אין עדיין מנויים')));
          }

          final total = subs.fold<int>(0, (sum, s) => sum + convert(s.monthlyMinor, s.currencyCode, currency.value));

          // فئات فيها أكتر من منوي
          final seen = <String>{};
          final duplicates = <String>{};
          for (final s in subs) {
            if (s.category == 'אחר' || s.category == 'תקשורת') continue;
            if (!seen.add(s.category)) duplicates.add(s.category);
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final d in duplicates)
                Card(
                  color: const Color(0xFFFFF3D6),
                  child: ListTile(
                    textColor: Colors.black87,
                    title: Text(
                      '${context.tr('חפיפה בקטגוריה: ')}${context.tr(d)}',
                    ),
                  ),
                ),
              Card(
                child: ListTile(
                  title: Text('${context.tr('החודש: ')}${money(total)}'),
                ),
              ),
              for (final s in subs) subCard(context, s),
            ],
          );
        },
      ),
    );
  }

  Widget subCard(BuildContext context, Subscription s) {
    final c = categories.firstWhere((c) => c.label == s.category);
    return Card(
      child: ListTile(
        leading: Icon(c.icon, color: c.color),
        title: Text(s.name),
        subtitle: Text(context.tr(s.category)),
        trailing: Text(money(convert(s.amountMinor, s.currencyCode, currency.value))),
      ),
    );
  }
}