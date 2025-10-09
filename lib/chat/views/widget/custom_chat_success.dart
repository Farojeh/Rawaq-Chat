import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/widget/messages_list.dart';
import 'package:flutter_application_1/chat/views/widget/send_message.dart';

class CustomChatSuccess extends StatelessWidget {
  final ChatSuccess state;
  final String roomName;
  const CustomChatSuccess({
    super.key,
    required this.state,
    required this.roomName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MessagesList(state: state, roomName: roomName),
        // ----------------------------------
        // حقل كتابة الرسالة في الأسفل دائمًا
        // ----------------------------------
        SendMessage(),
      ],
    );
  }
}
