import 'package:flutter/material.dart';
import 'features/splash/presentation/page/splash.dart';
import 'features/auth/presentation/page/login.dart';
import 'features/auth/presentation/page/register.dart';
import 'features/auth/presentation/page/forgot_password.dart';
import 'features/dashboard/presentation/page/dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App",
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
      initialRoute: '/',
      routes: {
        "/":(context) => const SplashPage(),
        "/login": (context) => const Login(),
        '/registro': (context) => Register(),
        '/recuperar': (context) => ForgotPassword(),
        '/dashboard': (context) => Dashboard(),
      },
    );
  }
}