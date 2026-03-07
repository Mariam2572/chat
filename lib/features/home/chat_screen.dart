import 'package:chat/core/routing/routes.dart';
import 'package:chat/core/utils/toast_service.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat/features/home/firebase_utils.dart';
import 'package:chat/model/message_model.dart';
import 'package:chat/core/theme/my_them.dart';
import 'package:chat/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreenBody extends StatefulWidget {
  const ChatScreenBody({super.key});

  static const String routName = 'Chat Screen';

  @override
  State<ChatScreenBody> createState() => _ChatScreenBodyState();
}

class _ChatScreenBodyState extends State<ChatScreenBody> {
  String text = '';

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppTheme.logo,
              height: MediaQuery.of(context).size.height * .07,
            ),
            const Text(
              'Chat',
              style: TextStyle(color: AppTheme.light),
            ),
            const Spacer(),
            BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                // TODO: implement listener
                if (state.isUnauthenticated) {
                  ToastService.showSuccess(context, 'Logout Successfully');
                  Navigator.pushReplacementNamed(context, Routes.login);
                } else if (state.isError) {
                  ToastService.showError(context, state.errorMessage );
                }
              },
              child: IconButton(
                onPressed: () {
                  context.read<AuthCubit>().logout();
                  
                },
                icon: const Icon(
                  Icons.logout,
                  color: AppTheme.light,
                ),
              ),
            )
          ],
        ),
        backgroundColor: AppTheme.primary,
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return ChatBubble(text);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
                hintText: 'Send Message',
                suffixIcon: InkWell(
                  onTap: () {
                    add();
                    setState(() {});
                  },
                  child: const Icon(
                    Icons.send,
                    color: AppTheme.primary,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide:
                        const BorderSide(color: AppTheme.primary, width: 2)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide:
                        const BorderSide(color: AppTheme.primary, width: 2))),
          ),
        ),
      ]),
    );
  }

  void add() {
    Message message = Message(message: text);
    FirebaseUtils.addMessage(message);
    text = controller.text;
    controller.clear();
  }
}
