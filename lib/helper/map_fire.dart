import 'package:firebase_auth/firebase_auth.dart';
import 'package:a7_chat/helper/ex_msg.dart';

AuthError mapFire(FirebaseException ex) {
  switch (ex.message) {
    case 'user-not-found':
      return AuthError.userNotFound;
    case 'wrong-password':
      return AuthError.wrongPassword;
    case 'invalid-email':
      return AuthError.invalidEmail;
    default:
      return AuthError.unknownError;
  }
}
