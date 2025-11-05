import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/action_buttons.dart';
import '../widgets/about_section.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade200, // background color
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ProfileHeader(), // Profile photo, name, designation
              const SizedBox(height: 20),
              ActionButtons(
                onTap: (label) {
                  _showAction(label); // Show simple SnackBar on button tap
                },
              ),
              const SizedBox(height: 20),
              AboutSection(controller: aboutController), // About Me section
            ],
          ),
        ),
      ),
    );
  }
}
