import 'package:flutter/material.dart';

class CustomFormTextfield extends StatelessWidget {
  const CustomFormTextfield({
    super.key,
    required this.hinText,
    required this.onChange,
  });
  final String hinText;
  final Function(String) onChange;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (data) {
        if (data!.isEmpty) {
          return 'Field value is required!';
        } else {
          return null;
        }
      },
      onChanged: onChange,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hinText,
        hintStyle: const TextStyle(color: Colors.white),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
