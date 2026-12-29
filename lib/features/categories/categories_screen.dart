import 'package:material_ui/material_ui.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('קטגוריות'),
        centerTitle: true,
      ),
      body: const Center(child: Text('אין עדיין נתונים')),
    );
  }
}