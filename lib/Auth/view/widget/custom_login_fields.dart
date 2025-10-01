
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/controller/login_cubit.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/widget/custom_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomLoginFields extends StatefulWidget {
  const CustomLoginFields({super.key});

  @override
  State<CustomLoginFields> createState() => _CustomLoginFieldsState();
}

class _CustomLoginFieldsState extends State<CustomLoginFields> {
  String? number;

  String? password;
  @override
  Widget build(BuildContext context) {
     return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: (MediaQuery.of(context).size.height / 932) * 25,
            ),
            CustomTextField(
              isEnglish:true,
              prefixIcon: Padding(
                padding: const EdgeInsets.only(right: 20 ),
                child: Icon(
                 Icons.person,
                  color: Colors.black,
                  size: 27,
                ),
              ),
              isname: true,
              height: (MediaQuery.of(context).size.height / 932) * 81,
              onsaved: (data) {
                number = data;
                BlocProvider.of<LoginCubit>(context)
                    .setregisternumber(n: number!);
              },
              hint: "Enter your Name      ",
              backgroundcolor: const Color(0xffF5F5F5),
              hintcolor: Static.lightcolor,
              hintsize: (MediaQuery.of(context).size.width / 430) * 16,
            ),
            SizedBox(
              height: (MediaQuery.of(context).size.height / 932) * 10,
            ),
            CustomTextField(
              isEnglish:true,
              prefixIcon: const Padding(
                padding: EdgeInsets.only(right: 20),
                child: Icon(
                  Icons.password_sharp,
                  color: Colors.black,
                  size: 30,
                ),
              ),
              height: (MediaQuery.of(context).size.height / 932) * 81,
              ispass: true,
              onsaved: (data) {
                password = data;
                BlocProvider.of<LoginCubit>(context)
                    .setregisterpassword(p: password!);
              },
              obscureText: true,
              hint: "Enter your Password      ",
              backgroundcolor: const Color(0xffF5F5F5),
              hintcolor: Static.lightcolor,
              hintsize: (MediaQuery.of(context).size.width / 430) * 16,
            ),
          ],
        );

  }

}
