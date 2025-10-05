import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/widget/top_chat_view.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatView extends StatefulWidget {
  final String roomName;
  const ChatView({super.key, required this.roomName});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return CircularProgressIndicator();
          } else if (state is ChatSuccess) {
            _scrollToBottom();
            return Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                     controller: _scrollController,
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: Static.getwidth(context, 35)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: Static.gethieght(context, 250)),
                          ...state.messages.map(
                            (messgae) => ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: Static.getwidth(context, 275), 
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
                                margin: EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(20)
                                  ),
                                  border: Border.all(
                                    color: Color(0xffB4B4B4),
                                    width: 0.5
                                  ),
                                  color: Color(0xffB4B4B4).withValues(alpha: 0.3)
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(messgae.username ,
                                    style: TextStyle(
                                      fontSize: Static.getwidth(context, 19),
                                      fontFamily: Static.afacadfont,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black
                                    ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      messgae.content,
                                      style: TextStyle(color:Color(0xff535353)),
                                      softWrap:
                                          true,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                TopChatView(roomid: widget.roomName),
              ],
            );
          }
          return Center(child: Text("gggggggg"));
        },
      ),
    );
  }
}
