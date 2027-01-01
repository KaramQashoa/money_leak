import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';
import '../../domain/app_category.dart';
import '../../domain/subscription.dart';
import '../../domain/money.dart';

// מסך הוספת מנוי

class AddSubscriptionScreen extends StatefulWidget {
  const AddSubscriptionScreen({super.key});

  @override
  State<AddSubscriptionScreen> createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  AppCategory category = categories.first;

  Future<void> pickCategory() async {

    // show modal bottom sheet with grid of categories
    final picked = await showModalBottomSheet<AppCategory>(
      context: context,
      builder: (context) => GridView.extent(
        maxCrossAxisExtent: 140,
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
            for (final c in categories)
                InkWell(
                    onTap: () => Navigator.pop(context, c),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            Icon(c.icon, color: c.color, size: 32),
                            const SizedBox(height: 8),
                            Text(context.tr(c.label), textAlign: TextAlign.center),
                        ],
                    ),
                ),
        ],
      ),
    );

    if (picked != null && mounted) {
      setState(() => category = picked);
    }
  }

  bool isYearly = false;

  DateTime? nextDate;

  int trialMonths = 0;

  String name = '';
    String amount = '';

    bool get isValid =>
        name.trim().isNotEmpty &&
        (double.tryParse(amount.replaceAll(',', '.')) ?? 0) > 0 &&
        nextDate != null;

  Future<void> pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
        context: context,
        initialDate: nextDate ?? now,
        firstDate: now,
        lastDate: DateTime(now.year + 2, 12, 31),
    );
    if (picked != null && mounted) {
        setState(() => nextDate = picked);
    }
  }

  String get dateText => nextDate == null
    ? context.tr('בחר תאריך')
    : '${nextDate!.day}/${nextDate!.month}/${nextDate!.year}';

  Widget chip(String text, bool selected, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(text),
      selected: selected,
      onSelected: (_) => setState(onTap),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('מנוי חדש')), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          
          // category picker
          Card(
            child: ListTile(
              leading: Icon(category.icon, color: category.color),
              title: Text(context.tr(category.label)),
              subtitle: Text(context.tr('קטגוריה')),
              trailing: const Icon(Icons.arrow_drop_down),
              onTap: pickCategory,
            ),
          ),

          // input fields for name
          const SizedBox(height: 16),
          TextField(
            onChanged: (v) => setState(() => name = v),
            decoration: InputDecoration(
              labelText: context.tr('שם המנוי'),
              border: OutlineInputBorder(),
            ),
          ),

          // input field for Price
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => amount = v),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: context.tr('סכום'),
              border: OutlineInputBorder(),
            ),
          ),

          // input field for description pay date
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              chip(context.tr('חודשי'), !isYearly, () => isYearly = false),
              chip(context.tr('שנתי'), isYearly, () => isYearly = true),
            ],
          ),

          // input field for next pay date
          const SizedBox(height: 12),
          Card(
            child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(dateText),
                subtitle: Text(context.tr('תאריך התשלום הבא')),
                onTap: pickDate,
            ),
          ),

          // input field for trial period
          const SizedBox(height: 12),
          Card(
            child: ListTile(
                leading: const Icon(Icons.card_giftcard),
                title: Text(context.tr('תקופת ניסיון')),
                trailing: DropdownButton<int>(
                    value: trialMonths,
                    items: [
                        DropdownMenuItem(value: 0, child: Text(context.tr('ללא'))),
                        DropdownMenuItem(value: 1, child: Text(context.tr('חודש'))),
                        for (var m = 2; m <= 12; m++)
                            DropdownMenuItem(value: m, child: Text('$m ${context.tr('חודשים')}')),
                    ],
                    onChanged: (m) => setState(() => trialMonths = m!),
                ),
            ),
          ),

          // כפטור הוספה
          const SizedBox(height: 24),
          FilledButton(
            onPressed: isValid
                ? () {
                    subscriptions.value = [
                        ...subscriptions.value,
                        Subscription(
                            name: name.trim(),
                            category: category.label,
                            currencyCode: currency.value,
                            amountMinor:
                                (double.parse(amount.replaceAll(',', '.')) * 100).round(),
                                isYearly: isYearly,
                                nextDate: nextDate!,
                                trialMonths: trialMonths,
                        ),
                    ];
                    Navigator.pop(context);
                }
              : null,
            child: Text(context.tr('הוסף מנוי')),
          ),
        ],
      ),
    );
  }
}
