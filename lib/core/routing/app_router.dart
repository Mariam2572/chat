import 'package:chat/core/di/service_locator.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:chat/features/auth/presentation/login_screen.dart';
import 'package:chat/features/auth/presentation/register_screen.dart';
import 'package:chat/core/routing/routes.dart';
import 'package:chat/features/home/chat_screen.dart';
import 'package:chat/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.register:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => sl<AuthCubit>(),
                  child: const RegisterScreen(),
                ));
      case Routes.chat:
        return MaterialPageRoute(builder: (_) => const ChatScreenBody());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
