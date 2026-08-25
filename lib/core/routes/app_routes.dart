import 'package:flutter/material.dart';

import '../../features/auth/presentation/page/login.dart';
import '../../features/auth/presentation/page/register.dart';
import '../../features/auth/presentation/page/forgot_password.dart';
import '../../features/dashboard/presentation/page/dashboard.dart';
import '../../features/profile/presentation/page/profile_page.dart';
import '../../features/splash/presentation/page/splash.dart';


class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashPage(),
    login: (context) => const Login(),
    register: (context) => const Register(),
    forgotPassword: (context) => const ForgotPassword(),
    dashboard: (context) => const Dashboard(),
    profile: (context) => const Profile(),
  };
}