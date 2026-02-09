import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * .08,
        ),
        Column(
          children: [
            Image.asset('assets/images/scholar.png'),
            const Text(
              'Scholar Chat',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 32, color: Colors.white),
            ),
          ],
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height * .08,
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            'LOGIN',
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
