import 'package:a7_chat/constants.dart';
import 'package:a7_chat/models/messages_model.dart';
import 'package:a7_chat/models/send_msg_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  List<MessagesModel> messageList = [];

  final CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollecion,
  );

  Future<void> sendMessage(SendMsgModel sndMsg) async {
    String data = sndMsg.controller!.text; //controller.text;
    if (data.isNotEmpty) {
      try {
        sndMsg.controller!.clear();
        sndMsg.fn!.requestFocus();

        await sndMsg.messages!.add({
          kSingleMessage: data,
          kCreatedAt: DateTime.now(),
          kUserId: sndMsg.loginState!.email,
          kUserName: sndMsg.loginState!.userName,
          kTextDirection: sndMsg.textDirection,
        });
        sndMsg.controller!.clear();
        sndMsg.fn!.requestFocus();
        emit(ChatInitial());
      } on Exception catch (e) {
        throw 'Failed to add user: $e';
      }
    }
  }

  getMessages() {
    messages.orderBy(kCreatedAt, descending: true).snapshots().listen((event) {
      messageList.clear();
      for (var doc in event.docs) {
        messageList.add(MessagesModel.fromjson(doc));
      }
      emit(ChatSuccess(msgList: messageList));
    });
  }
}
