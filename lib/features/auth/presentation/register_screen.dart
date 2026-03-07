import 'package:chat/core/routing/routes.dart';
import 'package:chat/core/utils/toast_service.dart';
import 'package:chat/core/utils/toast_service.dart';
import 'package:chat/core/validators/form_validator.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat/widgets/custom_buttons.dart';
import 'package:chat/widgets/custom_text_field.dart';
import 'package:chat/core/theme/my_them.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterScreen extends StatefulWidget {
  static const String routName = 'Register Screen';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController =
      TextEditingController(text: 'mariam@mail.com');

  TextEditingController passwordController =
      TextEditingController(text: '123456');

  TextEditingController confirmPasswordController =
      TextEditingController(text: '123456');

  TextEditingController nameController = TextEditingController(text: 'Mariam');

  var formKey = GlobalKey<FormState>();

  bool isClick = true;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: ModalProgressHUD(
        inAsyncCall: isLoading,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  'Register',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                        validator: FormValidator.validateName,
                        controller: nameController,
                        hintText: 'Name'),
                    CustomTextFormField(
                        validator: FormValidator.validateEmail,
                        controller: emailController,
                        hintText: 'E-mail'),
                    CustomTextFormField(
                      suffixIcon: InkWell(
                          onTap: () {
                            isClick = !isClick;
                          },
                          child: const Icon(Icons.remove_red_eye_outlined)),
                      obscureText: isClick == false ? true : false,
                      controller: passwordController,
                      validator: FormValidator.validatePassword,
                      hintText: 'Password',
                    ),
                    CustomTextFormField(
                        obscureText: true,
                        controller: confirmPasswordController,
                        validator: (text) =>
                            FormValidator.validateConfirmPassword(
                                text, passwordController.text),
                        validator: (text) =>
                            FormValidator.validateConfirmPassword(
                                text, passwordController.text),
                        hintText: 'Confirm Password'),
                  ],
                ),
              ),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state.isSuccess) {
                    ToastService.showSuccess(
                        context, 'Register Successfully');
                    Navigator.pushReplacementNamed(context, Routes.chat);
                  } else if (state.isError) {
                    ToastService.showError(context, state.errorMessage);
                  }
                },
                builder: (context, state) {
                  return CustomButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<AuthCubit>().signup(
                                SignupRequest(
                                  firstName: nameController.text,
                                  lastName: nameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                ),
                              );
                        }
                      },
                      text: 'Register');
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: RichText(
                    text: TextSpan(children: [
                  const TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                      text: 'Already have an account? ',
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                  TextSpan(
                      text: 'Login',
                      style: const TextStyle(
                          color: AppTheme.light, fontSize: 16),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushNamed(context, Routes.login);
                        })
                ])),
              )
            ],
          ),
        ),
      ),
    );
  }
}
