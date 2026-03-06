import 'package:chat/core/di/service_locator.dart';
import 'package:chat/features/auth/data/repository/auth_repo.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat/features/auth/presentation/widgets/login_form.dart';
import 'package:chat/features/auth/presentation/widgets/login_header.dart';
import 'package:chat/features/auth/presentation/widgets/register_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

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
      create: (context) => sl<AuthCubit>(),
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
