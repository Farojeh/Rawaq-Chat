import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/view/widget/buttom_curve.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class Toprolepage extends StatelessWidget {
  const Toprolepage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:(MediaQuery.of(context).size.height / 932) * 525,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          ClipPath(
              clipper: BottomCurveClipper(),
              child: Container(
                height:(MediaQuery.of(context).size.height / 932) * 525,
                width: double.infinity,
                color: Static.basiccolor,
              )),
          Positioned(
            top: 45,
            child: Image.asset(
              "assets/images/rooms.png",
              height: (MediaQuery.of(context).size.height / 932) * 401,
              width: (MediaQuery.of(context).size.width / 430) * 380,
              fit: BoxFit.fitWidth,
            ),
          ),
        ],
      ),
    );
  }
}
