import 'package:access_control/app/theme/app_theme.dart';
import 'package:access_control/features/home/presentation/routes/home.dart';
import 'package:material_ui/material_ui.dart';

class AccessControlApp extends StatelessWidget {
  const AccessControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Access Control',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}
