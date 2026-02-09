import 'package:chat/features/auth/cubit/user_cubit.dart';
import 'package:chat/features/auth/data/repository/user_repo.dart';
import 'package:chat/features/auth/widgets/login_form.dart';
import 'package:chat/features/auth/widgets/login_header.dart';
import 'package:chat/features/auth/widgets/register_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController =
      TextEditingController(text: 'mariam@mail.com');

  final TextEditingController passwordController =
      TextEditingController(text: '123456');

  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit(UserRepositoryImpl()),
      child: Scaffold(
        backgroundColor: const Color(0xFF2B475E),
        body: ListView(
          children: [
            const LoginHeader(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LoginForm(
                emailController: emailController,
                passwordController: passwordController,
                formKey: formKey,
              ),
            ),
            const SizedBox(height: 10),
            const RegisterLink(),
          ],
        ),
      ),
    );
  }
}
