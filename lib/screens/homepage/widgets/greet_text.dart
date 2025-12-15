import 'package:flutter/material.dart';

class GreetText extends StatelessWidget {
  const GreetText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning Thizara,',
          style: TextStyle(
            fontSize: 16,
            color: const Color.fromARGB(255, 128, 128, 128),
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Find Your\nCreative Job',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            height: 0,
          ),
        ),
      ],
    );
  }
}
