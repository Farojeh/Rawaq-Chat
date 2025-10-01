import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/utils/api_service.dart';
import 'package:get_it/get_it.dart';
final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
}