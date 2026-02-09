import 'dart:developer';

import 'package:chat/core/routing/routes.dart';
import 'package:chat/core/validators/form_validator.dart';
import 'package:chat/features/home/chat_screen.dart';
import 'package:chat/core/helper/show_snack_bar.dart';
import 'package:chat/widgets/custom_buttons.dart';
import 'package:chat/widgets/custom_text_field.dart';
import 'package:chat/core/theme/my_them.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
                        validator: (text) => FormValidator.validateConfirmPassword(text, passwordController.text),
                        hintText: 'Confirm Password'),
                  ],
                ),
              ),
              CustomButton(
                  onPressed: () {
                    register();
                  },
                  text: 'Register'),
                  const SizedBox(height: 10,),
            Center(
              child: RichText(text:  TextSpan(
                children: [
                  const TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(color: Colors.white, fontSize: 16)
                  ),
                  TextSpan(
                    text: 'Login',
                    style: const TextStyle(color: AppTheme.light, fontSize: 16),
                    recognizer: TapGestureRecognizer()..onTap = () {
                      Navigator.pushNamed(context, Routes.login);
                    }
                  )
                ]
               )
               ),
            )
            ],
          ),
        ),
      ),
    );
  }

  register() async {
    if (formKey.currentState!.validate()) {
      isLoading = true;
      setState(() {});
      try {
        final credential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        if (!mounted) {
          return;
        }
        snackBar(context, 'Register Successfully');
        Navigator.pushReplacementNamed(context, ChatScreen.routName);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          log('The password provided is too weak.');
          snackBar(context, 'weak-password');
        } else if (e.code == 'email-already-in-use') {
          snackBar(context, 'email-already-in-use');
          log('The account already exists for that email.');
          snackBar(context, 'The account already exists for that email.');
        }
      } catch (e) {
        snackBar(context, '$e');

        log(e.toString());
      }

      isLoading = false;
      setState(() {});
    }
  }
}
