import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
         //  radius: 50,
         // backgroundImage: AssetImage('assets/images/my_photo.jpg'),
          radius: 52,
          backgroundColor: Colors.white,
          child:CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/my_photo.jpg'),
          )
        ),
        const SizedBox(height: 10),
        Text(
          // "Md Shahariar Khaled",
          //
          // style: const TextStyle(
          //   fontSize: 28,
          //   fontWeight: FontWeight.bold,
          //   color: Colors.white,
          // ),
          "Md Shahariar Khaled",
          style: GoogleFonts.montserrat(
            fontSize:28,
            fontWeight:FontWeight.bold,
            fontStyle:FontStyle.italic,
          ),
        ),

        Text(
          "Software Engineer",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}
