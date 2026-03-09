import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';

class RevChatBubble extends StatelessWidget {
  const RevChatBubble({
    super.key,
    required this.message,
    required this.username,
    required this.textDirection,
  });
  final String message, username, textDirection;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.only(
          right: 16,
          left: 15,
          top: 10,
          bottom: 25,
        ),
        margin: const EdgeInsets.only(right: 10, left: 35, top: 8, bottom: 0),
        decoration: BoxDecoration(
          color: const Color(0xffD5B4E3), //Color(0xffF4F4F4),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
          border: Border.all(color: kPrimaryColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end, // Align text to the right
          children: [
            // Username at the upper right
            Text(
              username,
              style: TextStyle(
                color: Colors.blueAccent.shade700,
                fontSize: 13, // Appropriately sized username
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10), // Space between username and message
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
