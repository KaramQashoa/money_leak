import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';

// كلاس مؤقت، بمرحلة الكلاسات منوسّعه
class Subscription {
  const Subscription(this.name, this.category, this.amountMinor);
  final String name;
  final String category;
  final int amountMinor; // بالأغورات
}

String shekel(int minor) => '₪${(minor / 100).toStringAsFixed(2)}';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Subscription> subs = []; // بتبدأ فاضية

  @override
    Widget build(BuildContext context) {
        final total = subs.fold<int>(0, (sum, s) => sum + s.amountMinor);

        // فئات فيها أكتر من منوي
        final seen = <String>{};
        final duplicates = <String>{};
        for (final s in subs) {
        if (!seen.add(s.category)) duplicates.add(s.category);
        }

        return Scaffold(
            appBar: AppBar(
                title: const Text('המנויים שלי'),
                centerTitle: true,
            ),
            body: subs.isEmpty
                ? const Center(child: Text('אין עדיין מנויים'))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                        for (final d in duplicates)
                        Card(
                            color: const Color(0xFFFFF3D6),
                            child: ListTile(title: Text('חפיפה בקטגוריה: $d')),
                        ),
                        Card(child: ListTile(title: Text('החודש: ${shekel(total)}'))),
                        for (final s in subs)
                        Card(
                            child: ListTile(
                            title: Text(s.name),
                            subtitle: Text(s.category),
                            trailing: Text(shekel(s.amountMinor)),
                            ),
                        ),
                    ],
                ),
        );
    }
}