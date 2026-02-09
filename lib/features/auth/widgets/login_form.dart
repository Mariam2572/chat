import 'package:chat/core/routing/routes.dart';
import 'package:chat/core/validators/form_validator.dart';
import 'package:chat/core/services/toast_service.dart';
import 'package:chat/widgets/custom_buttons.dart';
import 'package:chat/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/user_cubit.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.formKey,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomTextFormField(
            hintText: 'E-mail',
            controller: widget.emailController,
            validator: FormValidator.validateEmail,
          ),
          CustomTextFormField(
            obscureText: true,
            validator: FormValidator.validatePassword,
            controller: widget.passwordController,
            hintText: 'Password',
          ),
          const SizedBox(height: 20),
          BlocConsumer<UserCubit, UserState>(
          
            listener: (context, state) {
              if (state.isSuccess) {
                ToastService.showSuccess(context, 'Login Successfully');
                Navigator.pushReplacementNamed(context, Routes.chat);
              } else if (state.isError) {
                ToastService.showError(context, state.errorMessage ?? 'An error occurred');
              }
            },
            builder: (context, state) {
              return CustomButton(
                onPressed: () {
                  if (widget.formKey.currentState!.validate()) {
                    context.read<UserCubit>().login(
                          widget.emailController.text,
                          widget.passwordController.text,
                        );
                  }
                },
                text: state.isLoading ? 'Loading...' : 'LOGIN',
              );
            },
          ),
        ],
      ),
    );
  }
}
