import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final Function(String) onTap;

  const ActionButtons({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _iconButton(Icons.call, 'Call jabe'),
        const SizedBox(width: 15),
        _iconButton(Icons.email, 'Mail jabe'),
        const SizedBox(width: 15),
        _iconButton(Icons.message, 'Message jabe'),
      ],
    );
  }

  Widget _iconButton(IconData icon, String label) {
    return GestureDetector(
      onTap: () => onTap(label),
      child: CircleAvatar(
        backgroundColor: Colors.grey,
        radius: 25,
        child: Icon(icon, color: Colors.black, size: 28),
      ),
    );
  }
}
