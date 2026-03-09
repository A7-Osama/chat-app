import 'package:a7_chat/screens/cubit/register_cubit/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/helper/show_snack_bar.dart';
import 'package:a7_chat/models/user_login_model.dart';
import 'package:a7_chat/widgets/custom_button.dart';
import 'package:a7_chat/widgets/custom_form_textfield.dart';
import 'package:a7_chat/widgets/leading_line.dart';
import 'package:a7_chat/widgets/upper_side.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
  static String id = kRegPID;

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey();
    final UserLoginModel userRegisterModel = UserLoginModel();

    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          userRegisterModel.isLoading = true;
        } else if (state is RegisterSuccess) {
          Navigator.pop(context);
        } else if (state is RegisterFailure) {
          showSnacksBar(context, state.errMsg);
        } else if (state is RegisterNotFound) {
          showSnacksBar(context, state.errMsg);
        }
      },
      child: ModalProgressHUD(
        inAsyncCall: userRegisterModel.isLoading,
        child: Scaffold(
          backgroundColor: kPrimaryColor,
          resizeToAvoidBottomInset: true,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: ListView(
                children: [
                  const UpperSide(pgName: kReg),
                  CustomFormTextfield(
                    onChange: (data) => userRegisterModel.userName = data,
                    hinText: 'User Name',
                  ),
                  const SizedBox(height: 10),
                  CustomFormTextfield(
                    onChange: (data) => userRegisterModel.email = data,
                    hinText: kMail,
                  ),
                  const SizedBox(height: 10),
                  CustomFormTextfield(
                    onChange: (data) => userRegisterModel.password = data,
                    hinText: kPass,
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: kReg.toUpperCase(),
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        BlocProvider.of<RegisterCubit>(context)
                            .userRegisterModel = userRegisterModel;
                        BlocProvider.of<RegisterCubit>(
                          context,
                        ).handleRegister();
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  const LeadingLine(isPop: true, pageModel: kRegRM),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
