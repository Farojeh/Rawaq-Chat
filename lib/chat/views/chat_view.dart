import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatInitial) {
            return Center(child: Text("gggggggg init"));
          } else if (state is ChatLoading) {
            return Center(child: Text("gggggggg loading"));
          }
          return Center(child: Text("gggggggg"));
        },
      ),
    );
  }
}
