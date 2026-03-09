import 'package:a7_chat/screens/cubit/chat_cubit/chat_cubit.dart';
import 'package:a7_chat/widgets/cubits/text_cubit/text_cubit.dart';
import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/helper/shared_border.dart';
import 'package:a7_chat/models/send_msg_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TexFieldChat extends StatelessWidget {
  const TexFieldChat({super.key, required this.sndMsg});
  final SendMsgModel sndMsg;

  // Default direction
  @override
  Widget build(BuildContext context) {
    TextDirection textDirection = TextDirection.ltr;
    return BlocConsumer<TextCubit, TextState>(
      listener: (context, state) {
        if (state is TextArabic) {
          sndMsg.textDirection = 'Ar';
          textDirection = state.ar;
        } else {
          sndMsg.textDirection = 'En';
          textDirection = TextDirection.ltr;
        }
      },
      builder: (context, state) {
        return TextField(
          textDirection: textDirection,
          minLines: 1,
          maxLines: 3,
          focusNode: sndMsg.fn,
          controller: sndMsg.controller,
          onChanged:
              (value) =>
                  BlocProvider.of<TextCubit>(context).detectLanguage(value),
          onSubmitted:
              (data) => BlocProvider.of<ChatCubit>(context).sendMessage(sndMsg),
          decoration: InputDecoration(
            suffixIcon: IconButton(
              onPressed:
                  () => BlocProvider.of<ChatCubit>(context).sendMessage(sndMsg),
              icon: const Icon(Icons.send),
            ), //Icon(Icons.send),
            suffixIconColor: kPrimaryColor,
            hintText: 'Write Here ...',
            border: sharedBorder(Color(0xff4682B4)),
            enabledBorder: sharedBorder(kPrimaryColor),
            focusedBorder: sharedBorder(Color(0xff4682B4)),
          ),
        );
      },
    );
  }
}
