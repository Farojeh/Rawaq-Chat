import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/chat/model/message.dart';
import 'package:flutter_application_1/core/error/failures.dart';
import 'package:flutter_application_1/core/utils/api_service.dart';
import 'package:flutter_application_1/core/utils/service_locator.dart';
import 'package:flutter_application_1/main.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(String roomid) : super(ChatInitial()) {
    print("hellloooooo from here ");
    init(roomid: roomid);
  }

  final apiService = getIt<ApiService>();

  Future<void> init({required String roomid}) async {
    print("ssssssssssssssss");
    emit(ChatLoading());
    print("lllllllllllllllll");
    Response response;
    try {
      response = await apiService.get(
        endPoint: "/rooms/$roomid/messages",
        token: true,
      );
       print("lllllllllllllljjj");
      if (response.statusCode != 200 && response.statusCode != 201) {
        print(response.data);
        var failure = ServerFaliure.fromResponse(
          response.statusCode!,
          response.data,
        );
        emit(ChatFailure(errorMessage: failure.errorMessage));
      } else {
         print("lllllllllllllllllkkkkk");
         print(response.data);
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

  @override
  Future<void> close() {
    sockett.off("message:new");
    sockett.off("message:deleted");
    sockett.off("room:join:success");
    sockett.off("room:join:error");
    return super.close();
  }
}
