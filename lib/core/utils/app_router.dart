import 'package:flutter_application_1/Auth/controller/login_cubit.dart';
import 'package:flutter_application_1/Auth/view/login_view.dart';
import 'package:flutter_application_1/Auth/view/role_selection_page.dart';
import 'package:flutter_application_1/Onboarding/on_boarding.dart';
import 'package:flutter_application_1/chat/controller/cubit/chat_cubit.dart';
import 'package:flutter_application_1/chat/views/chat_view.dart';
import 'package:flutter_application_1/splash_view/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const welcomView = "/onBoarding";
  static const signUp = "/signUp";
  static const login = "/login";
  static const rooms = "/rooms";
  static const chatview = "/chatview";

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(
        path: welcomView,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider<LoginCubit>(
          create: (context) => LoginCubit(),
          child: const LogInView(),
        ),
      ),
      GoRoute(
        path: rooms,
        builder: (context, state) => const RoleSelectionPage(),
      ),
      GoRoute(
        path: chatview,
        builder: (context, state) {
           print("GoRoute builder called, extra: ${state.extra}");
          final String roomid = state.extra as String;
          return BlocProvider<ChatCubit>(
            create: (context) => ChatCubit(roomid),
            child: ChatView(),
          );
        },
      ),
    ],
  );
}
