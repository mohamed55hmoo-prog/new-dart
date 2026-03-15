import 'package:flutter/material.dart';
import '../../core/widgets/auth_background.dart';
import '../../core/widgets/auth_card.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../core/widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return AuthBackground(
      child: AuthCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const Text(
              "أهلاً بك نحن سعداء بعودتك",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),

            const SizedBox(height: 20),

            const CustomTextField(
              hint: "رقم الهاتف",
              icon: Icons.phone,
            ),

            const CustomTextField(
              hint: "كلمة المرور",
              icon: Icons.lock,
              isPassword: true,
            ),

            const SizedBox(height: 20),

            CustomButton(
              text: "تسجيل الدخول",
              onPressed: () {},
            )

          ],
        ),
      ),
    );
  }
}