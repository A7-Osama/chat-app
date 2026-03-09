import 'package:a7_chat/models/pass_check_model.dart';
import 'package:a7_chat/models/user_login_model.dart';
import 'package:a7_chat/services/login_user.dart';
import 'package:a7_chat/services/register_user.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());
  UserLoginModel? userRegisterModel;

  Future<void> handleRegister() async {
    emit(RegisterLoading());

    CheckModel passCheckModel = await isUserFound(userRegisterModel!.password!);

    if (passCheckModel.passHasError) {
      debugPrint(passCheckModel.response);
      emit(RegisterNotFound(errMsg: passCheckModel.response!));
    } else {
      CheckModel registerCheckModel = await registerUser(
        eMail: userRegisterModel!.email!,
        passWord: userRegisterModel!.password!,
        username: userRegisterModel!.userName!,
      );
      if (!registerCheckModel.passHasError) {
        updateUserProfile(
          registerCheckModel.userCredential!,
          userRegisterModel!.userName!,
        );
        emit(RegisterSuccess());
      } else {
        emit(
          RegisterFailure(
            errMsg: registerCheckModel.response ?? 'Unknown Error',
          ),
        );
      }
    }
  }
}
