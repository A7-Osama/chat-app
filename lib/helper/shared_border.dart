import 'package:flutter/material.dart';

OutlineInputBorder sharedBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: color, width: 2.0),
  );
}
