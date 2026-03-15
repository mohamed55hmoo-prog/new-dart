import 'package:flutter/material.dart';

class AuthCard extends StatelessWidget {

  final Widget child;

  const AuthCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xff1F7A8C),
        borderRadius: BorderRadius.circular(25),
      ),
      child: child,
    );
  }
}