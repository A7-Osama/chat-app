import 'package:a7_chat/screens/cubit/chat_cubit/chat_cubit.dart';
import 'package:a7_chat/screens/cubit/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/helper/show_snack_bar.dart';
import 'package:a7_chat/models/user_login_model.dart';
import 'package:a7_chat/screens/chat_page.dart';
import 'package:a7_chat/widgets/custom_button.dart';
import 'package:a7_chat/widgets/custom_form_textfield.dart';
import 'package:a7_chat/widgets/leading_line.dart';
import 'package:a7_chat/widgets/upper_side.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static final String id = kLogPID;

  @override
  Widget build(BuildContext context) {
    UserLoginModel userLoginModel = UserLoginModel();
    final GlobalKey<FormState> formKey = GlobalKey();

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          userLoginModel.isLoading = true;
        } else if (state is LoginSuccess) {
          userLoginModel.isLoading = false;
          BlocProvider.of<ChatCubit>(context).getMessages();
          Navigator.pushNamed(context, ChatPage.id);
        } else if (state is LoginFailure) {
          userLoginModel.isLoading = false;
          showSnacksBar(context, state.errMsg);
        } else if (state is LoginNotFound) {
          userLoginModel.isLoading = false;
          showSnacksBar(context, state.errMsg);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: userLoginModel.isLoading,
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: kPrimaryColor,
            body: Padding(
              //We may wrap this widget by singlechildscrollview
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Form(
                key: formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: ListView(
                  children: [
                    const UpperSide(pgName: kLog),
                    CustomFormTextfield(
                      onChange: (data) => userLoginModel.email = data,
                      hinText: kMail,
                    ),
                    const SizedBox(height: 10),
                    CustomFormTextfield(
                      onChange: (data) => userLoginModel.password = data,
                      hinText: kPass,
                    ),
                    const SizedBox(height: 40),
                    CustomButton(
                      text: kLog.toUpperCase(),
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          BlocProvider.of<LoginCubit>(context).userLoginModel =
                              userLoginModel;
                          BlocProvider.of<LoginCubit>(context).handleLogin();
                        }
                      }, //=> handleLogin(context),
                    ),
                    const SizedBox(height: 10),
                    const LeadingLine(
                      isPop: false,
                      pageModel: kLogRM,
                    ), //RoutModel.logPage()),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
