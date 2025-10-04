import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/views/widget/custom_top.dart';
import 'package:flutter_application_1/chat/views/widget/setting_back_widget.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class TopChatView extends StatelessWidget {
  final String roomid;
  const TopChatView({super.key, required this.roomid});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      child: Container(
        height: Static.gethieght(context, 215),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Static.basiccolor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            SettingBackWidget(),
            CustomTop(roomid: roomid),
          ],
        ),
      ),
    );
  }
}
