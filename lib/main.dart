import 'package:flutter/material.dart';
import 'booking_form_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel Reservation App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
        ),
        appBarTheme:const AppBarTheme(
          backgroundColor: Color(0xFFFCE4EC),
          foregroundColor: Color(0xFF880E4F),
        ),
        useMaterial3: true,
      ),
      home: const BookingFormPage(),
    );
  }
}