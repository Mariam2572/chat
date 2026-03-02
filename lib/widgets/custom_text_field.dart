// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
final  Widget ?suffixIcon;
final  String hintText;
final  bool obscureText;
final  String ?Function(String?)? validator;
final  TextEditingController controller;
  const CustomTextFormField({super.key, 
    this.suffixIcon,
    required this.controller,
    required this.validator,
    required this.hintText,
    this.obscureText = false
  }) ;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: TextFormField(
        style: 
          const TextStyle(
            color: Colors.white
          ),
        obscureText:obscureText ,
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          
          suffixIcon:suffixIcon ,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.white
          ),
          
          
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color:  Colors.white,
              
            ),
            
          ),
          focusedBorder:  const OutlineInputBorder(
            borderSide: BorderSide(
              color:  Colors.white,
              
            ),
            
          ),
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.redAccent
            ),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.redAccent
            ),
          )
        ),
      ),
    );
  }
}
