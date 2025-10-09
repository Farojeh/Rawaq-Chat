import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/widget/custom_chat_success.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatView extends StatelessWidget {
  final String roomName;
  const ChatView({super.key, required this.roomName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ChatSuccess) {
            BlocProvider.of<ChatCubit>(context).scrollToBottom();
            return CustomChatSuccess(state: state, roomName: roomName);
          }
          return const Center(child: Text("gggggggg"));
        },
      ),
    );
  }
}
