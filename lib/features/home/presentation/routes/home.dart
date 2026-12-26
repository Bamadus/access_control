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
      backgroundColor: theme.colorScheme.onPrimary,
      appBar: AppBar(
        toolbarHeight: screenHeight(context)* .05,
        leadingWidth: screenWidth(context) * 0.5,
        leading: 
            Row(
              children: [
                Icon(
                  UniconsLine.shield_check,
                  color: theme.colorScheme.primary,
                  ),
                SizedBox(width: 5,),
                Text('Access Control', style: theme.textTheme.titleLarge,),
              ],
            ),
          ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Text("Welcome to Access Control", style: theme.textTheme.headlineLarge,)),
            Text(
              "Discover exclusive parties and create memorable experience.",
              style:theme.textTheme.bodyLarge
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(15),
                width: screenWidth(context)* .65,
                height: screenHeight(context)*.2,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10)
                  )
                ),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(UniconsLine.calendar_alt, size: 35,),
                    SizedBox(height: 20,),
                    Text("Your next event", style: theme.textTheme.headlineSmall,),
                    SizedBox(height: 20,),
                    Text("Start something memorable", style: theme.textTheme.bodyLarge,),

                  ],
                )
              ),
              Flexible(
                child: Center(
                  child: ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                            foregroundColor: theme.colorScheme.onPrimary,
                            // elevation: 4,
                            padding: const EdgeInsets.all(10),
                            fixedSize: Size(250, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: Color(0xffd2cdc6),
                                width: .5
                              )
                            ),
                    ),
                  child: Text("Create Party", style: theme.textTheme.headlineMedium)
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
