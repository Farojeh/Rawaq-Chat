import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/model/message.dart';
import 'package:flutter_application_1/chat/views/widget/delete_message_dialog.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomMessagesList extends StatelessWidget {
  final ChatSuccess state;
  final String roomName;
  const CustomMessagesList({
    super.key,
    required this.state,
    required this.roomName,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: context.read<ChatCubit>().scrollController,
      padding: EdgeInsets.symmetric(horizontal: Static.getwidth(context, 35)),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(height: Static.gethieght(context, 250)),
          if (state.messages.isNotEmpty)
            ...state.messages.map(
              (messgae) => Align(
                alignment: Static.isuser(messgae.userid)
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: Static.getwidth(context, 275),
                  ),
                  child: !Static.isuser(messgae.userid)
                      ? _buildOtherMessage(messgae, context)
                      : InkWell(
                          onLongPress: () {
                            showDialog(
                              context: context,
                              builder: (contextt) => BlocProvider.value(
                                value: BlocProvider.of<ChatCubit>(context),
                                child: DeleteMessageDialog(
                                  message: messgae.content,
                                  id: messgae.id,
                                ),
                              ),
                            );
                          },
                          child:
                              (messgae.id ==
                                  context
                                      .read<ChatCubit>()
                                      .sendmessage) // 👈 id الرسالة التي تريد تحريكها
                              ? TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  duration: const Duration(milliseconds: 1000),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, value, child) {
                                    return ClipRect(
                                      // 👈 يخفي الجزء غير الظاهر من الرسالة
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        widthFactor:
                                            value, // 👈 يتمدد حسب حجم النص فقط
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: _buildUserMessage(messgae),
                                )
                              : _buildUserMessage(messgae),
                        ),
                ),
              ),
            )
          else
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Text("No Message Yet !"),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildUserMessage(Message message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(0),
        ),
        border: Border.all(color: Static.basiccolor, width: 0.5),
        color: Static.basiccolor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.content,
            style: const TextStyle(color: Colors.white),
            softWrap: true,
          ),
        ],
      ),
    );
  }

  Widget _buildOtherMessage(Message message, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(0),
          bottomRight: Radius.circular(20),
        ),
        border: Border.all(color: const Color(0xffB4B4B4), width: 0.5),
        color: const Color(0xffB4B4B4).withValues(alpha: 0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.username,
            style: TextStyle(
              fontSize: Static.getwidth(context, 19),
              fontFamily: Static.afacadfont,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            message.content,
            style: const TextStyle(color: Color(0xff535353)),
            softWrap: true,
          ),
        ],
      ),
    );
  }
}
