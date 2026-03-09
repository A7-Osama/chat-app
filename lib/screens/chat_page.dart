import 'package:a7_chat/models/user_login_model.dart';
import 'package:a7_chat/screens/cubit/chat_cubit/chat_cubit.dart';
import 'package:a7_chat/screens/cubit/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/helper/build_app_bar.dart';
import 'package:a7_chat/models/send_msg_model.dart';
import 'package:a7_chat/widgets/list_view_builder.dart';
import 'package:a7_chat/widgets/text_field_chat.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  static String id = 'ChatPage';

  @override
  Widget build(BuildContext context) {
    final UserLoginModel userInfo =
        BlocProvider.of<LoginCubit>(
          context,
        ).userLoginModel!; //ModalRoute.of(context)!.settings.arguments;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: buildAppBar(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(kWallPaper),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<ChatCubit, ChatState>(
                listener: (context, state) {
                  // if (state is ChatInitial) {
                  controll.animateTo(
                    0,
                    duration: const Duration(seconds: 1),
                    curve: Curves.fastOutSlowIn,
                  );
                  // }
                },
                builder: (context, state) {
                  return ListViewBuilder(
                    msgList: BlocProvider.of<ChatCubit>(context).messageList,
                    email: userInfo.email!,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                surfaceTintColor: kPrimaryColor,
                shadowColor: kPrimaryColor,
                elevation: 10,
                color: Colors.white,
                child: TexFieldChat(
                  sndMsg: SendMsgModel(
                    TextEditingController(),
                    BlocProvider.of<ChatCubit>(context).messages,
                    FocusNode(),
                    userInfo,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final ScrollController controll = ScrollController();
