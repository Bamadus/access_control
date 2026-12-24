import 'package:material_ui/material_ui.dart';
import 'package:unicons/unicons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  
  double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;
  double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight(context)* .05,
        leadingWidth: screenWidth(context) * 0.5,
        leading: 
            Row(
              children: [
                Icon(
                  UniconsLine.shield_check,
                  color: theme.primaryColor,
                  ),
                SizedBox(width: 5,),
                Text('Access Control', style: theme.textTheme.titleLarge,),
              ],
            ),
          ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text("Welcome to Access Control", style: theme.textTheme.headlineMedium,)
          ),
          Text("Discover exclusive parties and create memorable experience.")
        ],
      ),
    );
  }
}
