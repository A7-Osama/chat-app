import 'package:flutter/material.dart';
import 'package:a7_chat/helper/ex_msg.dart';

void showSnackBar(BuildContext context, AuthError error) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(error.message)), // Use the message from the enum
  );
}

void showSnacksBar(BuildContext context, String error) {
  ScaffoldMessenger.of(context).showSnackBar(
    // Use the message from the enum
    SnackBar(content: Text(error)),
  );
}
