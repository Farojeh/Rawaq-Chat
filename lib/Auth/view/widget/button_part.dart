import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_router.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/widget/custom_button.dart';
import 'package:go_router/go_router.dart';

class Buttonpart extends StatelessWidget {
  const Buttonpart({super.key});

  @override
  Widget build(BuildContext context) {
   return Column(
          children: [
            SizedBox(
              height: (MediaQuery.of(context).size.height / 932) * 30,
            ),
            CustomButton(
              color: Static.basiccolor,
              redbl: 20,
              redbr: 20,
              redtl: 20,
              redtr: 20,
              height: (MediaQuery.of(context).size.height / 932) * 58,
              elevation: 7,
              width: (MediaQuery.of(context).size.width / 430) * 220,
              onPressed: () {
                GoRouter.of(context).push(AppRouter.chatview , extra: "1");
              },
              child: Text(
                 "General",
                style: TextStyle(
                    fontFamily: Static.afacadfont,
                    fontWeight: FontWeight.w700,
                    fontSize: (MediaQuery.of(context).size.width / 430) * 23,
                    color: Colors.white),
              ),
            ),
            SizedBox(
              height: (MediaQuery.of(context).size.height / 932) * 27,
            ),
            CustomButton(
                color: Colors.white,
                side: Static.basiccolor,
                redbl: 20,
                redbr: 20,
                redtl: 20,
                redtr: 20,
                elevation: 7,
                height: (MediaQuery.of(context).size.height / 932) * 58,
                width: (MediaQuery.of(context).size.width / 430) * 220,
                onPressed: () {
                  GoRouter.of(context).push(AppRouter.chatview , extra: "2");
                },
                child: Text(
                   "Random",
                  style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w700,
                      fontSize: (MediaQuery.of(context).size.width / 430) * 23,
                      color: Static.basiccolor),
                )),
            SizedBox(
              height: (MediaQuery.of(context).size.height / 932) * 27,
            ),
            CustomButton(
                color: Colors.white,
                side: Static.basiccolor,
                redbl: 20,
                redbr: 20,
                redtl: 20,
                redtr: 20,
                elevation: 7,
                height: (MediaQuery.of(context).size.height / 932) * 58,
                width: (MediaQuery.of(context).size.width / 430) * 220,
                onPressed: () {
                  GoRouter.of(context).push(AppRouter.chatview , extra: "3");
                },
                child: Text(
                   "Help",
                  style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w700,
                      fontSize: (MediaQuery.of(context).size.width / 430) * 23,
                      color: Static.basiccolor),
                )),
          ],
        );
  }
}
