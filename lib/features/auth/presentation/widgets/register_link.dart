import 'dart:developer';

import 'package:chat/core/theme/my_them.dart';
import 'package:chat/features/auth/presentation/register_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class RegisterLink extends StatelessWidget {
  const RegisterLink({super.key});

  @override
  Widget build(BuildContext context) {
    return   Center(
      child: 
      //  TextButton(
      //   onPressed:() { 
      //     log('Navigating to Register Screen');
      //     Navigator.push(context, 
      //         MaterialPageRoute(builder: (context) => const RegisterScreen()),
      //     );},
      //   child: const Text(
      //     'Don\'t have an account? Register',
      //     style: const TextStyle(color: Colors.white, fontSize: 16),
      //   ),
      // ),
      RichText(
        text: TextSpan(
          text: 'Don\'t have an account? ',
          style: const TextStyle(color: Colors.white, fontSize: 16),
          children: [
            TextSpan(
              text: 'Register',
              style: const TextStyle(
                color: AppTheme.light,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Navigator.push(context, 
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
              );
                },
            ),
          ],
        ),
      ),
    );
  }
}
