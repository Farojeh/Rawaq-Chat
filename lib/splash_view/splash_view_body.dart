import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_router.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/main.dart';
import 'package:go_router/go_router.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    navigateToWelcomView();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return SizedBox(
      height: media.height,
      width: media.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/images/splash.png",
            height: Static.gethieght(context, 530),
            width: Static.getwidth(context, 347),
            fit: BoxFit.contain,
          ),
          SizedBox(height: 80),
          Image.asset(
            "assets/images/name.png",
            fit: BoxFit.contain,
            width: Static.getwidth(context, 200),
            height: Static.gethieght(context, 54),
          ),
        ],
      ),
    );
  }

  void navigateToWelcomView() {
    Future.delayed(const Duration(seconds: 2), () {
      // userInfo!.clear();
      if (userInfo!.getString(Static.token) == null) {
        GoRouter.of(context).pushReplacement(AppRouter.welcomView);
      } else {
        Static.connectSocket(userInfo!.getString(Static.token)! , context);
        GoRouter.of(context).pushReplacement(AppRouter.rooms);
      }
    });
  }
}
