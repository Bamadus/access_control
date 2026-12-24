import 'package:access_control/features/home/presentation/routes/home.dart';
import 'package:material_ui/material_ui.dart';

class AccessControlApp extends StatelessWidget {
  const AccessControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Access Control',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
