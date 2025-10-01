import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class TopLoginPage extends StatelessWidget {
  final bool login ;
  const TopLoginPage({super.key, required this.login});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: (MediaQuery.of(context).size.height / 932) * 22),
        Text(
         login? "Welcome Back !":"Welcome First !",
          style: TextStyle(
            fontFamily: Static.afacadfont,
            fontSize: (MediaQuery.of(context).size.width / 430) * 35,
            fontWeight: FontWeight.w700,
            color: Static.basiccolor,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.15,
          ),
          child: Text(
            "Welcome to the Rawaq , Create a unique and different world.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: Static.afacadfont,
              fontSize: (MediaQuery.of(context).size.width / 430) * 16,
              fontWeight: FontWeight.w400,
              color: Static.lightcolor,
            ),
          ),
        ),
      ],
    );
  }
}
