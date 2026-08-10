import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  Future<UserCredential> createUserWithEmailAndPassword(
    String emailAddress,
    String password,
  ) async {
    return await auth.createUserWithEmailAndPassword(
      email: emailAddress,
      password: password,
    );
  }

  Future<UserCredential> signInWithEmailandPassword(
    String emailAddress,
    String password,
  ) async {
    return await auth.signInWithEmailAndPassword(
      email: emailAddress,
      password: password,
    );
  }

  Future<void> passwordResetEmail(String emialAddress) async {
    await auth.sendPasswordResetEmail(email: emialAddress);
  }

  Future<void> signOut() async {
    await auth.signOut();
  }
}
