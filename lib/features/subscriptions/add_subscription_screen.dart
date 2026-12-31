import 'package:material_ui/material_ui.dart';

import '../../domain/app_category.dart';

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
                            Text(c.label, textAlign: TextAlign.center),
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
    ? 'בחר תאריך'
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
      appBar: AppBar(title: const Text('מנוי חדש'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          
          // category picker
          Card(
            child: ListTile(
              leading: Icon(category.icon, color: category.color),
              title: Text(category.label),
              subtitle: const Text('קטגוריה'),
              trailing: const Icon(Icons.arrow_drop_down),
              onTap: pickCategory,
            ),
          ),

          // input fields for name
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'שם המנוי',
              border: OutlineInputBorder(),
            ),
          ),

          // input field for amount
          const SizedBox(height: 12),
          const TextField(
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'סכום',
              border: OutlineInputBorder(),
            ),
          ),

          // input field for description pay date
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              chip('חודשי', !isYearly, () => isYearly = false),
              chip('שנתי', isYearly, () => isYearly = true),
            ],
          ),

          // input field for next pay date
          const SizedBox(height: 12),
          Card(
            child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(dateText),
                subtitle: const Text('תאריך התשלום הבא'),
                onTap: pickDate,
            ),
          ),

          // input field for trial period
          const SizedBox(height: 12),
          Card(
            child: ListTile(
                leading: const Icon(Icons.card_giftcard),
                title: const Text('תקופת ניסיון'),
                trailing: DropdownButton<int>(
                    value: trialMonths,
                    items: [
                        const DropdownMenuItem(value: 0, child: Text('ללא')),
                        const DropdownMenuItem(value: 1, child: Text('חודש')),
                        for (var m = 2; m <= 12; m++)
                            DropdownMenuItem(value: m, child: Text('$m חודשים')),
                    ],
                    onChanged: (m) => setState(() => trialMonths = m!),
                ),
            ),
          ),

          // כפטור הוספה
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('הוסף מנוי'),
          ),
        ],
      ),
    );
  }
}
