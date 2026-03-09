import 'package:firebase_auth/firebase_auth.dart';
import 'package:a7_chat/helper/ex_msg.dart';

AuthError mapFireAuth(FirebaseAuthException ex) {
  switch (ex.code) {
    case 'user-not-found':
      return AuthError.userNotFound;
    case 'network-request-failed':
      return AuthError.networkRequestFailed;
    case 'wrong-password':
      return AuthError.wrongPassword;
    case 'INVALID_LOGIN_CREDENTIALS' || 'invalid-credential':
      return AuthError.invalidCredential;
    case 'invalid-email':
      return AuthError.invalidEmail;
    case 'operation-not-allowed':
      return AuthError.operationNotAllowed;
    default:
      return AuthError.unknownError; //AuthError.unknownError;
  }
}
