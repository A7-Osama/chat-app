import 'package:a7_chat/models/pass_check_model.dart';
import 'package:a7_chat/models/user_login_model.dart';
import 'package:a7_chat/services/login_user.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  UserLoginModel? userLoginModel;
  final GlobalKey<FormState> formKey = GlobalKey();

  Future<void> handleLogin() async {
    emit(LoginLoading());

    CheckModel passCheckModel = await isUserFound(userLoginModel!.password!);

    if (passCheckModel.passHasError) {
      debugPrint(
        passCheckModel.response,
      ); //'Pass Is Not Allowed!! Null Is Returned');
      emit(
        LoginNotFound(errMsg: passCheckModel.response!),
      ); //'Pass Is Not Allowed!! Null Is Returned'));
    } else {
      // try {
      CheckModel loginCheckModel = await loginUser(
        eMail: userLoginModel!.email!,
        passWord: userLoginModel!.password!,
      );
      if (!loginCheckModel.passHasError) {
        userLoginModel!.userName = userDisplayName(
          loginCheckModel.userCredential!,
        );
        emit(LoginSuccess());
      } else {
        emit(LoginFailure(errMsg: loginCheckModel.response ?? 'Unknown Error'));
      }
    }
  }
}

/* 
  Future<void> handleLogin() async {
    debugPrint('LoginCubit: handleLogin() Start');
    emit(LoginLoading());

    debugPrint('LoginCubit: State: Loading State');

    debugPrint('Lets Try to Check Pass');
    CheckModel passCheckModel = await isUserFound(userLoginModel!.password!);

    if (passCheckModel.passHasError) {
      debugPrint(
        passCheckModel.response,
      ); //'Pass Is Not Allowed!! Null Is Returned');
      emit(
        LoginNotFound(errMsg: passCheckModel.response!),
      ); //'Pass Is Not Allowed!! Null Is Returned'));
    } else {
      // try {
      debugPrint('LoginCubit: Try LogIn');
      CheckModel loginCheckModel = await loginUser(
        eMail: userLoginModel!.email!,
        passWord: userLoginModel!.password!,
      );
      debugPrint('LoginCubit: LoginDone, Waiting for result..');
      if (!loginCheckModel.passHasError) {
        debugPrint('LoginCubit: State: Login Success');
        emit(LoginSuccess());
      } else {
        debugPrint('LoginCubit: State: Login Failure');
        emit(LoginFailure(errMsg: loginCheckModel.response ?? 'Unknown Error'));
        debugPrint('LoginCubit: ${loginCheckModel.response}');
      }
    }
  } 
*/
