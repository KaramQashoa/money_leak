import 'package:material_ui/material_ui.dart';


// קטגוריות מנויים במסך הוספת מנוי

class AppCategory {
  const AppCategory(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}

const categories = [
  AppCategory('מוזיקה', Icons.music_note, Colors.orange),
  AppCategory('סרטים וטלוויזיה', Icons.movie, Colors.purple),
  AppCategory('ענן ואחסון', Icons.cloud, Colors.blue),
  AppCategory('משחקים', Icons.sports_esports, Colors.indigo),
  AppCategory('תוכנה ו-AI', Icons.smart_toy, Colors.teal),
  AppCategory('כושר ובריאות', Icons.fitness_center, Colors.green),
  AppCategory('לימודים', Icons.school, Colors.brown),
  AppCategory('חדשות וקריאה', Icons.newspaper, Colors.blueGrey),
  AppCategory('תקשורת', Icons.wifi, Colors.pink),
  AppCategory('אחר', Icons.more_horiz, Colors.grey),
];
