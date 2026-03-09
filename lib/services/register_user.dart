import 'package:a7_chat/models/pass_check_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<CheckModel> registerUser({
  required String eMail,
  required String passWord,
  required String? username,
}) async {
  UserCredential userCredential;
  try {
    userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: eMail,
      password: passWord,
    );
    // await updateUserProfile(userCredential, username);
    return CheckModel(
      passHasError: false,
      response: 'register has been done successfully',
      userCredential: userCredential,
    );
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

updateUserProfile(UserCredential userCredential, String username) async {
  User? user = userCredential.user;
  if (user != null) {
    await user.updateProfile(displayName: username);
    await user.reload(); // Refresh user object
  }
  return true;
} 


  // FirebaseFirestore fireSStore = FirebaseFirestore.instance;
  // QuerySnapshot querySnapshot =
  //     await fireSStore
  //         .collection('allowed')
  //         .where('passCode', isEqualTo: passWord)
  //         .get();

  // if (querySnapshot.docs.isNotEmpty) {
//   UserCredential userCredential = await FirebaseAuth.instance
//       .createUserWithEmailAndPassword(email: eMail, password: passWord);

//   User? user = userCredential.user;
//   if (user != null) {
//     await user.updateProfile(displayName: username);
//     await user.reload(); // Refresh user object
//   }
//   return true;
// } 
  // else {
  //   return false;
  // }
// }
//  try {

  //registeration code
 // final dynamic context, //on constructor


    // Store user details in Firestore (since Firestore rules are now restrictive)
    /*  await FirebaseFirestore.instance
        .collection(KUserCollection)
        .doc(userCredential.user!.uid)
        .set({
          'email': eMail,
          'username': username,
          'createdAt': FieldValue.serverTimestamp(),
        }); */

  /* } on FirebaseAuthException catch (ex) {
    showSnackBar(context, mapFireAuth(ex));
  } on FirebaseException catch (ex) {
    showSnackBar(context, mapFire(ex));
  } */