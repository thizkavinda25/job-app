import 'package:flutter/material.dart';

class JobCategory extends StatelessWidget {
  final String type;

  const JobCategory({this.type = '', super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(type, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(
          'Show All',
          style: TextStyle(
            fontSize: 15,
            color: const Color.fromARGB(255, 130, 130, 130),
          ),
        ),
      ],
    );
  }
}
