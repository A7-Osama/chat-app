import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/models/send_msg_model.dart';
import 'package:a7_chat/screens/chat_page.dart';

void sendMessage(SendMsgModel sndMsg) {
  // String data = sndMsg.controller!.text; //controller.text;
  // if (data.isNotEmpty) {
  //   sndMsg.messages!.add({
  //     kSingleMessage: data,
  //     kCreatedAt: DateTime.now(),
  //     kUserId: sndMsg.loginState!.email,
  //     kUserName: sndMsg.loginState!.userName,
  //     kTextDirection : sndMsg.textDirection,
  //   });
  //   sndMsg.controller!.clear();
  //   sndMsg.fn!.requestFocus();
  //   Controller.animateTo(
  //     0,
  //     duration: const Duration(seconds: 1),
  //     curve: Curves.fastOutSlowIn,
  //   );
  // }
}
