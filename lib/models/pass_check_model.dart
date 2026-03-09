import 'package:firebase_auth/firebase_auth.dart';

class CheckModel {
  CheckModel({
    required this.response,
    this.passHasError = true,
    this.userCredential,
  });
  String? response;
  UserCredential? userCredential;
  bool passHasError;
}
