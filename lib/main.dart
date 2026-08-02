import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const EventiSalentoApp());
}

class EventiSalentoApp extends StatelessWidget {
  const EventiSalentoApp({super.key});

  static const Color primaryBlue = Color(0xFF1167D8);
  static const Color accentYellow = Color(0xFFFFC107);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eventi Salento',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          primary: primaryBlue,
          secondary: accentYellow,
        ),
      ),
      home: const HomePage(),
    );
  }
}
