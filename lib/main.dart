import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'booking_form_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final db = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
        'https://tma3084-hotel-reservation-46a8-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  final firestoreDb = FirebaseFirestore.instance;

  await firestoreDb.collection('users').add({
    'name': 'Aisyah',
  });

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