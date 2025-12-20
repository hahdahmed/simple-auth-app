import 'package:flutter/material.dart';
import 'package:welcome_pro/pages/home.dart';
import 'package:welcome_pro/pages/login.dart';
import 'package:welcome_pro/pages/signup.dart';
import 'package:welcome_pro/pages/welcome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => const Welcome(),
        "/login": (context) => const Login(),
        "/signup": (context) => const Signup(),
        "/home": (context) => const Home(),
      },
    );
  }
}
