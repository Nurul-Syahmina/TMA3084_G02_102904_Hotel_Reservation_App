import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  Future<void> signup({
    required String email,
    required String password,
  }) async {
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }
}