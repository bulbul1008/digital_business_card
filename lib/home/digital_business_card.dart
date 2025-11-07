import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/action_buttons.dart';
import '../widgets/about_section.dart';
import '../widgets/floatting_action_button.dart';
import '../widgets/bottom_navigation_bar.dart';

class DigitalBusinessCard extends StatefulWidget {
  const DigitalBusinessCard({super.key});

  @override
  State<DigitalBusinessCard> createState() => _DigitalBusinessCardState();
}

class _DigitalBusinessCardState extends State<DigitalBusinessCard> {
  final TextEditingController aboutController = TextEditingController(
      text: "Ami ekjon valo chele. and ei about me er part ta ekhon kaj kortese."
  );

  @override
  void dispose() {
    aboutController.dispose();
    super.dispose();
  }

  // Placeholder function for UI testing
  void _showAction(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label tapped')),
    );
  }
  int selectedIndex = 0;

  void onBottomNavTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.pink.shade200, // background color
      appBar: AppBar(

        title: Text("Bangladesh"),
        leading: Icon(Icons.favorite,color: Colors.green,size: 40,),
        backgroundColor: Colors.red,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add_alert,size: 40,color: Colors.blue,),
           // tooltip: 'Show Snackbar',
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Snackbar show korbe')));
            },
          ),

    IconButton(
    icon:const Icon(Icons.navigate_next,size:50,color:Colors.white),
    onPressed: (){
    ScaffoldMessenger.of(
    context,
    ).showSnackBar(const SnackBar(content: Text("Next page a jabe")));
    },
    ),
    ],




      ),

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.yellow,
                Colors.white,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const ProfileHeader(),
                const SizedBox(height: 20),
                ActionButtons(
                  onTap: (label) {
                    _showAction(label);
                  },
                ),
                const SizedBox(height: 20),
                AboutSection(controller: aboutController),
              ],
            ),
          ),
        ),


      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Floating Button Pressed!")),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: selectedIndex,
          onTap: onBottomNavTap,
        ),
    );

  }
}
