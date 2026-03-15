import 'package:flutter/material.dart';

class CategoryBox extends StatelessWidget {

  final IconData icon;
  final String text;

  const CategoryBox({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 12),
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(icon, size: 30),

          SizedBox(height: 5),

          Text(text),

        ],
      ),
    );
  }
}