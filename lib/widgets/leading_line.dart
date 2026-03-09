import 'package:flutter/material.dart';
import 'package:a7_chat/models/rout_model.dart';

class LeadingLine extends StatelessWidget {
  const LeadingLine({super.key, required this.pageModel, this.isPop = false});

  final RoutModel pageModel;
  final bool isPop;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${pageModel.k} have an account? ',
          style: const TextStyle(color: Colors.white),
        ),
        GestureDetector(
          onTap: () {
            isPop
                ? Navigator.pop(context)
                : Navigator.pushNamed(context, pageModel.routK);
          },
          child: Text(
            pageModel.post,
            style: const TextStyle(color: Color(0xffC7EDE6)),
          ),
        ),
      ],
    );
  }
}
