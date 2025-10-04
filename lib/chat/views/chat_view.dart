import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/widget/top_chat_view.dart';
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
            return CircularProgressIndicator();
          } else if (state is ChatSuccess) {
            return Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                ),
                TopChatView(roomid: roomName),
              ],
            );
          }
          return Center(child: Text("gggggggg"));
        },
      ),
    );
  }
}
