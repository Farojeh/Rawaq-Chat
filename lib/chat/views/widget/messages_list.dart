import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/widget/custom_messages_list.dart';
import 'package:flutter_application_1/chat/views/widget/top_chat_view.dart';

class MessagesList extends StatelessWidget {
  final ChatSuccess state;
  final String roomName;
  const MessagesList({super.key, required this.roomName, required this.state});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          CustomMessagesList(state: state, roomName: roomName),
          TopChatView(roomid: roomName),
        ],
      ),
    );
  }
}
