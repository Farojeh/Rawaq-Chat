import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_router.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:go_router/go_router.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Static.basiccolor,
      body: SizedBox(
        height: media.height,
        width: media.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 60),
            Image.asset(
              "assets/images/name.png",
              fit: BoxFit.contain,
              width: Static.getwidth(context, 200),
              height: Static.gethieght(context, 54),
            ),
            SizedBox(height: 45),
            Image.asset(
              "assets/images/onboarding.png",
              fit: BoxFit.contain,
              width: Static.gethieght(context, 350),
              height: Static.gethieght(context, 350),
            ),
            SizedBox(height: 60),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
              width: Static.getwidth(context, 345),
              child: Text(
                "Let's make everything look beautiful and different and make the world look like a room",
                style: TextStyle(
                  fontFamily: Static.afacadfont,
                  color: Colors.white,
                  fontSize: Static.getwidth(context, 25),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 80),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.only(right: 30),
                padding: EdgeInsets.all(7),
                height: Static.gethieght(context, 70),
                width: Static.gethieght(context, 70),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Static.secondcolor.withValues(alpha: 0.68),
                ),
                child: InkWell(
                  overlayColor: WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.0)),
                  onTap: () => GoRouter.of(context).push(AppRouter.login),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    height: Static.gethieght(context, 70),
                    width: Static.gethieght(context, 70),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Image.asset("assets/images/right-arrow.png",
                    height: 30,
                    width: 30,
                    fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
