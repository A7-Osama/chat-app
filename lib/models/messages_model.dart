import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:a7_chat/constants.dart';

class MessagesModel {
  MessagesModel(this.msgText, this.mail, this.username, this.textDirection);
  final String msgText;
  final String mail;
  final String username;
  final String textDirection;

  factory MessagesModel.fromjson(jsonData) {
    //I can add here jsonData[KUserName]
    return MessagesModel(
      jsonData[kSingleMessage],
      jsonData[kUserId],
      jsonData[kUserName],
      jsonData[kTextDirection],
    );
  }

  static List<MessagesModel> parseList(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) => MessagesModel.fromjson(doc)).toList();
  }
}
