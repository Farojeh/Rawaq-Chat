import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/error/failures.dart';
import 'package:flutter_application_1/core/utils/api_service.dart';
import 'package:flutter_application_1/core/utils/service_locator.dart';
import 'package:flutter_application_1/core/utils/static.dart';
import 'package:flutter_application_1/main.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  String password = "";
  String name = "";

  final apiService = getIt<ApiService>();

  Future<void> login({required bool loginbool}) async {
    emit(LoginLoading());
    if (password.isNotEmpty && name.isNotEmpty) {
      Map<String, String> login;
      login = {"username": name, "password": password};
      Response response;
      try {
        if (loginbool) {
          response = await apiService.post(endPoint: "/signin", data: login);
        } else {
          response = await apiService.post(endPoint: "/signup", data: login);
        }

        if (response.statusCode != 200 && response.statusCode != 201) {
          var failure = ServerFaliure.fromResponse(
            response.statusCode!,
            response.data,
          );
          emit(LoginFailure(errorMessage: failure.errorMessage));
        } else {
          userInfo!.setString(Static.token, response.data["token"]);
          userInfo!.setString(
            Static.userid,
            response.data["user"]["id"].toString(),
          );
          emit(LoginSuccess());
        }
      } catch (error) {
        if (error is DioException) {
          var failure = ServerFaliure.fromDioException(error);
          emit(LoginFailure(errorMessage: failure.errorMessage));
        }
      }
    } else {
      emit(LoginFailure(errorMessage: "SomeThing error, please try again"));
    }
  }

  void setregisternumber({required String n}) {
    name = n;
  }

  void setregisterpassword({required String p}) {
    password = p;
  }
}
