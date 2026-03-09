import 'package:a7_chat/widgets/upper_text.dart';
import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';

class UpperSide extends StatelessWidget {
  const UpperSide({super.key, required this.pgName});
  final String pgName;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        Image.asset(kLogo, height: 200),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              kProjectName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontFamily: 'pacifico',
              ),
            ),
          ],
        ), //((((((((,
        const SizedBox(height: 50),
        UpperText(pgName: pgName),
        const SizedBox(height: 20),
      ],
    );
  }
}
