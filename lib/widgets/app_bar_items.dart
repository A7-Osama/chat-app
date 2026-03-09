import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';

class AppBarItems extends StatelessWidget {
  const AppBarItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(kLogo, height: 50),
        const Text(kProjectName, style: TextStyle(color: Color(0xffC7EDE6))),
      ],
    );
  }
}
