import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:a7_chat/models/user_login_model.dart';

class SendMsgModel {
  final TextEditingController? controller;
  final CollectionReference<Object?>? messages;
  final UserLoginModel? loginState;
  final FocusNode? fn;
  String textDirection = 'En';

  SendMsgModel(this.controller, this.messages, this.fn, this.loginState);
}
