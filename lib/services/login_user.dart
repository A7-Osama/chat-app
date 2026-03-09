import 'package:a7_chat/models/pass_check_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

Future<CheckModel> loginUser({
  required String eMail,
  required String passWord,
}) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: eMail, password: passWord);
    return CheckModel(
      response: 'LogIn Process Success',
      passHasError: false,
      userCredential: userCredential,
    );
    // userDisplayName(userCredential);
  } on FirebaseAuthException catch (ex) {
    return CheckModel(
      passHasError: true,
      response:
          ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}',
    );
  } on FirebaseException catch (ex) {
    return CheckModel(
      passHasError: true,
      response:
          ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}',
    );
  } on Exception catch (ex) {
    return CheckModel(passHasError: true, response: ex.toString());
  }
}

String? userDisplayName(UserCredential userCredential) {
  User? crntUser = userCredential.user;
  if (crntUser != null && crntUser.displayName != null) {
    return crntUser.displayName!;
  }

  return null;
}

Future<CheckModel> isUserFound(String password) async {
  CheckModel passCheckModel = CheckModel(response: '');
  QuerySnapshot querySnapshot;
  try {
    FirebaseFirestore fireSStore = FirebaseFirestore.instance;
    querySnapshot =
        await fireSStore
            .collection('allowed')
            .where('passCode', isEqualTo: password)
            .get();

    if (querySnapshot.docs.isEmpty) {
      passCheckModel.passHasError = true;
      passCheckModel.response = 'Not Allowed: Checking Password Process Failed';
    } else {
      passCheckModel.passHasError = false; // Password not allowed}
      passCheckModel.response = 'Checking Password Process Success';
    }
    return passCheckModel;
  } catch (e) {
    passCheckModel.passHasError = true;
    passCheckModel.response = 'Check your network!';
    return passCheckModel;
  }
}

//Debugged Version

// Future<CheckModel> loginUser({
//   required String eMail,
//   required String passWord,
// }) async {
//   debugPrint('Lets Try to LogIn User');
//   try {
//     debugPrint('Here WE Try to LogIn User');
//     UserCredential userCredential = await FirebaseAuth.instance
//         .signInWithEmailAndPassword(email: eMail, password: passWord);
//     debugPrint('LogIn Process Success');
//     return CheckModel(
//       response: 'LogIn Process Success',
//       passHasError: false,
//       userCredential: userCredential,
//     );
//     // userDisplayName(userCredential);
//   } on FirebaseAuthException catch (ex) {
//     debugPrint(
//       'LogIn Funtion: ${ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}'}',
//     );
//     return CheckModel(
//       passHasError: true,
//       response:
//           ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}',
//     );
//   } on FirebaseException catch (ex) {
//     debugPrint(
//       'LogIn Funtion: ${ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}'}',
//     );
//     return CheckModel(
//       passHasError: true,
//       response:
//           ex.message == null ? 'Code: ${ex.code}' : 'Message: ${ex.message}',
//     );
//   } on Exception catch (ex) {
//     debugPrint('LogIn Funtion: $ex');
//     return CheckModel(passHasError: true, response: ex.toString());
//   }
// }

// String? userDisplayName(UserCredential userCredential) {
//   User? crntUser = userCredential.user;
//   debugPrint('Lets Try to Print User Display Name');
//   if (crntUser != null && crntUser.displayName != null) {
//     debugPrint('User Display Name Is: ${crntUser.displayName}');
//     return crntUser.displayName!;
//   } else {
//     debugPrint('User Display Name Is Not Found. Null Returned!');
//     return null;
//   }
// }

// Future<CheckModel> isUserFound(String password) async {
//   CheckModel passCheckModel = CheckModel(response: '');
//   try {
//     debugPrint('Here We Try to Check Password');
//     FirebaseFirestore fireSStore = FirebaseFirestore.instance;
//     QuerySnapshot querySnapshot =
//         await fireSStore
//             .collection('allowed')
//             .where('passCode', isEqualTo: password)
//             .get();
//     debugPrint('Checking Password is Done. Waiting For Result..');
//     if (querySnapshot.docs.isEmpty) {
//       passCheckModel.passHasError = true;
//       passCheckModel.response = 'Checking Password Process Failed';
//       debugPrint(passCheckModel.response);
//     } else {
//       passCheckModel.passHasError = false; // Password not allowed}
//       passCheckModel.response = 'Checking Password Process Success';
//       debugPrint(passCheckModel.response);
//     }
//     // debugPrint(
//     //       'Checking Password Process Failed'
//     //       'Checking Password Process Success',
//     // );
//     return passCheckModel;
//   } catch (e) {
//     passCheckModel.passHasError = true;
//     passCheckModel.response = 'Check your network!';
//     debugPrint(passCheckModel.response);
//     debugPrint('Checking Password Process Failed. Check your network!');
//     return passCheckModel;
//   }
// }
