import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/view/widget/background_login.dart';
import 'package:flutter_application_1/Auth/view/widget/login_body.dart';

class LogInView extends StatelessWidget {
  const LogInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundLogin(screen: LogInBody()),
    );
  }
}