import 'package:material_ui/material_ui.dart';
import 'package:taskflow_new/dashboard_screen.dart';
import 'package:taskflow_new/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: DashboardScreen(),
    );
  }
}