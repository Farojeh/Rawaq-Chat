import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/widget/custom_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteMessageDialog extends StatelessWidget {
  final String message;
  final String id;
  const DeleteMessageDialog({
    super.key,
    required this.message,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 5),
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(
                "Do you want to delete $message",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: Static.afacadfont,
                  fontSize: Static.getwidth(context, 17),
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  onPressed: () => Navigator.pop(context),
                  redbl: 10,
                  redbr: 10,
                  redtl: 10,
                  redtr: 10,
                  color: Static.basiccolor,
                  height: 30,
                  width: 45,
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                CustomButton(
                  onPressed: () {
                    BlocProvider.of<ChatCubit>(context).deleteMessage(id);
                    Navigator.pop(context);
                  },
                  redbl: 10,
                  redbr: 10,
                  redtl: 10,
                  redtr: 10,
                  color: Static.basiccolor,
                  height: 30,
                  width: 45,
                  child: Text(
                    "Delete",
                    style: TextStyle(
                      fontFamily: Static.afacadfont,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
