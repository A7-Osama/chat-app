import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.username,
    required this.textDirection,
  });
  final String message, username, textDirection;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 15,
          top: 10,
          bottom: 25,
        ),
        margin: const EdgeInsets.only(left: 10, right: 35, top: 8, bottom: 0),
        decoration: BoxDecoration(
          color: const Color(0xffC7EDE6),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),
          border: Border.all(color: kPrimaryColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Username at the top-left
            Text(
              username,
              style: const TextStyle(
                color: Colors.purple, //white70, // Lighter white for contrast
                fontSize: 13, // Smaller font size
                fontWeight: FontWeight.bold, // Emphasize username
              ),
            ),
            const SizedBox(height: 10), // Spacing between username and message
            Text(
              message,
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textDirection:
                  textDirection == 'En' ? TextDirection.ltr : TextDirection.rtl,
              textAlign:
                  textDirection == 'En' ? TextAlign.left : TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}
