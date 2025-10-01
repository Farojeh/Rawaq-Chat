import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/controller/login_cubit.dart';
import 'package:flutter_application_1/Auth/view/widget/custom_login_fields.dart';
import 'package:flutter_application_1/Auth/view/widget/reset_password.dart';
import 'package:flutter_application_1/Auth/view/widget/top_login_page.dart';
import 'package:flutter_application_1/core/utils/app_router.dart';
import 'package:flutter_application_1/core/utils/custom_snackbar.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/widget/custom_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogInBody extends StatefulWidget {
  const LogInBody({super.key});

  @override
  State<LogInBody> createState() => _LogInBodyState();
}

class _LogInBodyState extends State<LogInBody> {
  final GlobalKey<FormState> formkey = GlobalKey();

  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  bool login = true;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              CustomSnackBar().customSnackBar(
                'Oops',
                state.errorMessage,
                ContentType.failure,
              ),
            );
        } else if (state is LoginSuccess) {
          Static.connectSocket(userInfo!.getString(Static.token)! , context);
          GoRouter.of(context).push(AppRouter.rooms);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TopLoginPage(login: login),
          Form(
            autovalidateMode: autovalidateMode,
            key: formkey,
            child: CustomLoginFields(),
          ),
          login ? const ResetPassword() : Container(),
          SizedBox(height: (MediaQuery.of(context).size.height / 932) * 35),
          CustomButton(
            color: Static.basiccolor,
            redbl: 20,
            redbr: 20,
            redtl: 20,
            redtr: 20,
            height: (MediaQuery.of(context).size.height / 932) * 58,
            width: MediaQuery.of(context).size.width * 0.44,
            onPressed: () async {
              if (formkey.currentState!.validate()) {
                try {
                  var cubit = BlocProvider.of<LoginCubit>(context);
                  formkey.currentState!.save();
                  await cubit.login(loginbool: login);
                } catch (error) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      CustomSnackBar().customSnackBar(
                        'Oops',
                        'password is\'t equal confirm password',
                        ContentType.failure,
                      ),
                    );
                }
              } else {
                autovalidateMode = AutovalidateMode.always;
              }
            },
            child: BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                if (state is LoginLoading) {
                  return const CircularProgressIndicator(color: Colors.white);
                } else {
                  return Text(
                    login ? "Login" : "Sign Up",
                    style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w700,
                      fontSize: (MediaQuery.of(context).size.width / 430) * 23,
                      color: Colors.white,
                    ),
                  );
                }
              },
            ),
          ),
          SizedBox(height: (MediaQuery.of(context).size.height / 932) * 10),
          Align(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  login ? "Create Account ? " : "Have Account ? ",
                  style: TextStyle(
                    decorationThickness: 1,
                    fontFamily: Static.afacadfont,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: (MediaQuery.of(context).size.width / 430) * 16,
                  ),
                ),
                InkWell(
                  overlayColor: WidgetStatePropertyAll(
                    Colors.white.withValues(alpha: 0),
                  ),
                  onTap: () {
                    setState(() {
                      login = !login;
                    });
                  },
                  child: Text(
                    login ? "Sign Up" : "Login",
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
