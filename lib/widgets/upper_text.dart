import 'package:flutter/material.dart';

class UpperText extends StatelessWidget {
  const UpperText({super.key, required this.pgName});
  final String pgName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(pgName, style: const TextStyle(color: Colors.white, fontSize: 24)),
      ],
    );
  }
}
