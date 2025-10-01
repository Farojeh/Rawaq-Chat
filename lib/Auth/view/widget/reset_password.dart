import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 30, top: 1),
      alignment: Alignment.centerRight,
      child: Text(
        "Forget Password ?",
        style: TextStyle(
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.solid,
          decorationThickness: 1,
          fontFamily: Static.afacadfont,
          fontWeight: FontWeight.w700,
          color: Colors.black,
          fontSize: (MediaQuery.of(context).size.width / 430) * 16,
        ),
      ),
    );
  }
}
