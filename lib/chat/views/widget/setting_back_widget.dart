import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingBackWidget extends StatelessWidget {
  const SettingBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        InkWell(
          overlayColor: WidgetStatePropertyAll(
            Colors.white.withValues(alpha: 0),
          ),
          onTap: () {
            GoRouter.of(context).pop();
          },
          child: Icon(Icons.arrow_back, size: 28, color: Colors.white),
        ),
        Spacer(),
        Image.asset(
          "assets/images/dots (1).png",
          height: 25,
          width: 25,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 15),
      ],
    );
  }
}
