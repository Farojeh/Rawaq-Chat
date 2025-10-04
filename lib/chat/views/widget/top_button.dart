import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class TopButton extends StatelessWidget {
  final IconData? icon;
  const TopButton({super.key, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Static.gethieght(context, 40),
      width: Static.gethieght(context, 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Static.basiccolor),
    );
  }
}
