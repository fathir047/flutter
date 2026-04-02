import 'package:flutter/material.dart';
import 'package:flutter_fathir/pages/auth/login_page.dart';
import 'package:flutter_fathir/pages/home_page.dart';
import 'package:flutter_fathir/pages/ruang/ruang_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RUANGIN',
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/home': (context) => const HomePage(),
        '/ruangan': (context) => const RuangPage(),
      },
    );
  }
}
