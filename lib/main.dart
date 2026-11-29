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
          seedColor: Colors.deepPurple,
        ),
        appBarTheme:const AppBarTheme(
          backgroundColor: Color(0xFFF2EAF7),
          foregroundColor: Color(0xFF24212A),
        ),
        useMaterial3: true,
      ),
      home: const BookingFormPage(),
    );
  }
}