import 'package:material_ui/material_ui.dart';
import '../../core/l10n/strings.dart';
import '../theme/app_theme.dart';

// סרגל תחתון עם כפטורים

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.index,
    required this.onTap,
    required this.onAdd,
  });

  final int index;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;

  // כפתור

  Widget item(IconData icon, String label, int i) {
    final color = index == i ? AppColors.purple : Colors.grey;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(i),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            Text(label, style: TextStyle(color: color)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        children: [
          item(Icons.home, context.tr('בית'), 0),
          item(Icons.grid_view, context.tr('קטגוריות'), 1),
          Expanded(
            child: Center(
              child: FloatingActionButton(
                onPressed: onAdd,
                backgroundColor: AppColors.green,
                foregroundColor: Colors.white,
                shape: const CircleBorder(),
                child: const Icon(Icons.add),
              ),
            ),
          ),
          item(Icons.settings, context.tr('הגדרות'), 2),
        ],
      ),
    );
  }
}
