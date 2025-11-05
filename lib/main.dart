

import 'package:flutter/material.dart';
import 'package:first_task_by_rohan_bhai/home/digital_business_card.dart';

void main()=> runApp(const DigitalBusinessCardApp());

class DigitalBusinessCardApp extends StatelessWidget{
  const DigitalBusinessCardApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title:'Business Card',
      debugShowCheckedModeBanner: false,
      home: const DigitalBusinessCard(),
    );
  }
}