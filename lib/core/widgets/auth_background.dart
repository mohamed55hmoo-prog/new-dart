import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {

  final Widget child;

  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.grey.shade200,
          ),

          Positioned(
            top: 70,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                "assets/logo.png",
                height: 120,
              ),
            ),
          ),

          Positioned.fill(
            top: 200,
            child: child,
          )
        ],
      ),
    );
  }
}