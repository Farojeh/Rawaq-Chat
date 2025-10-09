import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/custom_snackbar.dart';
import 'package:flutter_application_1/main.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Static {
  static String afacadfont = "Afacad";
  static String abhayaLibrefont = "AbhayaLibre";
  static Color basiccolor = const Color(0xff6D4685);
  static Color secondcolor = const Color(0xff452C63);
  static Color lightcolor = const Color(0xff353535);
  static Color lightcolor2 = const Color(0xff7C7979);
  static Color? shimmer = Colors.grey[300];
  static String ipconfig = "192.168.1.14";
  static String token = "Token";
  static String userid = "UserId";

  static double gethieght(BuildContext context, double size) {
    return (MediaQuery.of(context).size.height / 932) * size;
  }

  static double getwidth(BuildContext context, double size) {
    return (MediaQuery.of(context).size.width / 430) * size;
  }

  static void failure(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        CustomSnackBar().customSnackBar('Oops', message, ContentType.failure),
      );
  }

  static void success(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        CustomSnackBar().customSnackBar(
          'Welcome',
          message,
          ContentType.success,
        ),
      );
  }

  // static Widget loading() {
  //   return Center(
  //       child: Lottie.asset(
  //     'assets/images/Doctor.json',
  //     width: 300,
  //     height: 300,
  //     fit: BoxFit.contain,
  //   ));
  // }

  static void connectSocket(String token, BuildContext context) {
    sockett = IO.io(
      "http://$ipconfig:3000",
      IO.OptionBuilder()
          .setTransports(['websocket']) // لازم WebSocket
          .setAuth({'token': token}) // تمرير JWT
          .enableAutoConnect() // يعمل connect تلقائي
          .build(),
    );

    // الاستماع للأحداث
    sockett.onConnect((_) {
      print("✅ Connected to socket server");
      success(context, "Connected to socket server");
    });

    sockett.onDisconnect((_) {
      print("❌ Disconnected from socket server");
      failure(context, "Disconnected from socket server");
    });

    sockett.onError((err) {
      print("⚠️ Socket error: $err");
      failure(context, "Socket error: $err");
    });

    // (اختياري) لو ما فعلت autoConnect
    // socket.connect();
  }

  static bool isuser(String id) {
    return userInfo!.getString(Static.userid) == id;
  }
}
