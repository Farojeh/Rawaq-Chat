import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/view/widget/button_part.dart';
import 'package:flutter_application_1/Auth/view/widget/top_role_page.dart';
import 'package:flutter_application_1/core/utils/static.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Toprolepage(),
            Text(
              "Join with us In",
              style: TextStyle(
                fontFamily: Static.abhayaLibrefont,
                fontSize: (MediaQuery.of(context).size.width / 430) * 33,
              ),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Choose the group you want to join in the application",
                style: TextStyle(
                  fontFamily: Static.afacadfont,
                  fontWeight: FontWeight.w400,
                  fontSize: (MediaQuery.of(context).size.width / 430) * 18,
                  color: Static.lightcolor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const Buttonpart(),
          ],
        ),
      ),
    );
  }
}
