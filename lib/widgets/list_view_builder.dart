import 'package:a7_chat/screens/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:a7_chat/models/messages_model.dart';
import 'package:a7_chat/widgets/chat_bubble.dart';
import 'package:a7_chat/widgets/rev_chat_bubble.dart';

class ListViewBuilder extends StatelessWidget {
  const ListViewBuilder({
    super.key,
    required this.msgList,
    required this.email,
  });
  final List<MessagesModel> msgList;
  final String email;
  //final AsyncSnapshot<QuerySnapshot<Object?>> snapshot;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      reverse: true,
      controller: controll,
      itemCount: msgList.length, //snapshot.data!.docs.length,
      itemBuilder: (context, index) {
        return email == msgList[index].mail
            ? ChatBubble(
              message: msgList[index].msgText,
              username: msgList[index].username,
              textDirection: msgList[index].textDirection,
            )
            : RevChatBubble(
              message: msgList[index].msgText,
              username: msgList[index].username,
              textDirection: msgList[index].textDirection,
            ); //snapshot.data!.docs[index][KSingleMessage]);
      },
    );
  }
}
