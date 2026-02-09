import 'package:chat/core/theme/my_them.dart';
import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
final  String body;
   const ChatBubble(this.body, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
            margin: const EdgeInsets.all(8),
             padding: EdgeInsets.only(
            top: MediaQuery.of(context).size.height * .02,
            right: MediaQuery.of(context).size.width * .08,
            left: MediaQuery.of(context).size.width * .07,
            bottom: MediaQuery.of(context).size.height * .03
            ),
        
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(30),
                topLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              color: AppTheme.primary,
              
            ),
            child:  Text(body,
            style: const TextStyle(
              fontSize: 15,
              color: AppTheme.whiteColor
            ),
            ),
          ),
    );
  }
}