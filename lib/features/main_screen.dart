import 'package:material_ui/material_ui.dart';

import '../core/widgets/bottom_bar.dart';
import 'home/home_screen.dart';
import 'settings/settings_screen.dart';
import 'categories/categories_screen.dart';
import 'subscriptions/add_subscription_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: const [HomeScreen(), CategoriesScreen(), SettingsScreen()],
      ),
      bottomNavigationBar: AppBottomBar(
        index: index,
        onTap: (i) => setState(() => index = i),
        onAdd: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AddSubscriptionScreen(),
          ),
        ),
      ),
    );
  }
}
