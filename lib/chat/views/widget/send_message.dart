import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/widget/custom_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SendMessage extends StatelessWidget {
  const SendMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withValues(alpha: 0),
      padding: EdgeInsets.symmetric(
        horizontal: Static.getwidth(context, 30),
        vertical: 10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: Static.gethieght(context, 70),
            width: Static.getwidth(context, 300),
            child: CustomTextField(
              controller: context.read<ChatCubit>().controller,
              isEnglish: true,
              prefixIcon: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  "assets/images/paperclip.png",
                  height: Static.gethieght(context, 20),
                  width: Static.getwidth(context, 20),
                  fit: BoxFit.contain,
                ),
              ),
              height: (MediaQuery.of(context).size.height / 932) * 81,
              onChanged: (data) {
                BlocProvider.of<ChatCubit>(context).setmessage(data.toString());
              },
              hint: "Enter Message",
              backgroundcolor: const Color.fromARGB(
                255,
                235,
                235,
                235,
              ).withValues(alpha: 0.2),
              hintcolor: Static.lightcolor,
              hintsize: (MediaQuery.of(context).size.width / 430) * 16,
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            overlayColor: WidgetStatePropertyAll(
              Colors.white.withValues(alpha: 0),
            ),
            onTap: () {
              BlocProvider.of<ChatCubit>(context).sendMessage();
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(13),
              height: Static.gethieght(context, 57),
              width: Static.getwidth(context, 55),
              decoration: BoxDecoration(
                color: Static.basiccolor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset("assets/images/send.png", fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}
