import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  final TextEditingController controller;

  const AboutSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Colors.green, // Green shade
            Colors.white,     // White shade
          ],
          // colors: [
          //   Colors.green,
          //   Colors.white,
          //   Colors.blue,
          //   Colors.purple,
          //   Colors.black,
          //   Colors.red,
          //   Colors.yellow,
          // ],

          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        border: Border.all(color: Colors.white, width: 2), // All side same color border hobe ekhane
        // border: Border(
        //   top: BorderSide(color: Colors.red, width: 2),
        //   bottom: BorderSide(color: Colors.blue, width: 2),
        //   left: BorderSide(color: Colors.yellow, width: 2),
        //   right: BorderSide(color: Colors.purple, width: 2),
        // ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(5),
          bottomLeft: Radius.circular(5),
          bottomRight: Radius.circular(10),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "About Me",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              controller.text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
