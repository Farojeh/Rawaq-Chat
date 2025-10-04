import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/views/widget/top_button.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class CustomTop extends StatelessWidget {
  final String roomid;
  const CustomTop({super.key, required this.roomid});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                roomid == "1"
                    ? "General Room"
                    : roomid == "2"
                    ? "Random Room"
                    : "Help Room",
                style: TextStyle(
                  fontFamily: Static.afacadfont,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontSize: Static.getwidth(context, 25),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.online_prediction, size: 28, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    "online",
                    style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: Static.getwidth(context, 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          TopButton(icon: Icons.phone),
          SizedBox(width: 15),
          TopButton(icon: Icons.camera),
        ],
      ),
    );
  }
}
