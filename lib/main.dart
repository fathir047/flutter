import 'package:flutter/material.dart';
import 'package:flutter_fathir/pages/auth/login_page.dart';
import 'package:flutter_fathir/pages/booking/booking_history_page.dart';
import 'package:flutter_fathir/pages/booking/booking_page.dart';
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
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => LoginPage());

          case '/home':
            return MaterialPageRoute(builder: (_) => const HomePage());

          case '/ruangan':
            return MaterialPageRoute(builder: (_) => const RuangPage());

          case '/history':
            return MaterialPageRoute(
              builder: (_) => const BookingHistoryPage(),
            );

          case '/booking':
            final ruangId = settings.arguments as int?;
            return MaterialPageRoute(
              builder: (_) => BookingPage(ruangId: ruangId ?? 0),
            );

          default:
            return MaterialPageRoute(builder: (_) => const HomePage());
        }
      },
    );
  }
}
