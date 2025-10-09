import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/chat/model/message.dart';
import 'package:flutter_application_1/core/error/failures.dart';
import 'package:flutter_application_1/core/utils/api_service.dart';
import 'package:flutter_application_1/core/utils/service_locator.dart';
import 'package:flutter_application_1/main.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(String roomid) : super(ChatInitial()) {
    init(roomidd: roomid);
  }

  String message = "";
  String roomid = "";
  String sendmessage = "";

  final TextEditingController controller = TextEditingController();

  final apiService = getIt<ApiService>();

  final ScrollController scrollController = ScrollController();

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
      }
    });
  }

  Future<void> init({required String roomidd}) async {
    roomid = roomidd;
    emit(ChatLoading());
    Response response;
    try {
      response = await apiService.get(
        endPoint: "/rooms/$roomid/messages",
        token: true,
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        print(response.data);
        var failure = ServerFaliure.fromResponse(
          response.statusCode!,
          response.data,
        );
        emit(ChatFailure(errorMessage: failure.errorMessage));
      } else {
        final List<dynamic> data = response.data;
        final List<Message> messages = data
            .map((e) => Message.fromJson(e))
            .toList();
        emit(ChatSuccess(messages: messages));

        if (state is ChatSuccess) {
          sockett.emit("room:join", roomid);

          sockett.on("room:join:success", (data) {
            print("✅ Joined room: $data");
          });

          sockett.on("room:join:error", (err) {
            print("❌ Failed to join: $err");
            emit(ChatFailure(errorMessage: "❌ Failed to join: $err"));
          });

          // 3. الاستماع للرسائل الجديدة
          sockett.on("message:new", (data) {
            final List<Message> currentMessages =
                (state as ChatSuccess).messages;
            final List<Message> newMessages = List.from(currentMessages)
              ..add(Message.fromJson(data));
            emit(ChatSuccess(messages: newMessages));
          });

          // 4. الاستماع لحذف الرسائل
          sockett.on("message:deleted", (data) {
            final List<Message> currentMessages =
                (state as ChatSuccess).messages;
            final List<Message> newMessages = currentMessages
                .where((m) => m.id != data["id"].toString()) // id المحذوف
                .toList();

            emit(ChatSuccess(messages: newMessages));
          });
        }
      }
    } catch (error) {
      if (error is DioException) {
        var failure = ServerFaliure.fromDioException(error);
        emit(ChatFailure(errorMessage: failure.errorMessage));
      }
    }
  }

  void setmessage(String ss) {
    message = ss;
  }

  void deleteMessage(String id) {
    sockett.emitWithAck(
      "message:delete",
      {"messageId": int.parse(id)},
      ack: (response) {
        controller.clear();
        message = "";
      },
    );
  }

  void sendMessage() {
    if (message.isNotEmpty) {
      sockett.emitWithAck(
        "message:send",
        {"roomId": int.parse(roomid), "content": message},
        ack: (response) {
          sendmessage = response["message"]["id"].toString();
          controller.clear();
          message = "";
        },
      );
    }
  }

  @override
  Future<void> close() {
    sockett.off("message:new");
    sockett.off("message:deleted");
    sockett.off("room:join:success");
    sockett.off("room:join:error");
    controller.dispose();
    scrollController.dispose();
    return super.close();
  }
}
