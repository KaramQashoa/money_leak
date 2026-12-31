import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';

// מסך קטגוריות

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('קטגוריות')), centerTitle: true),
      body: Center(child: Text(context.tr('אין עדיין נתונים'))),
    );
  }
}
