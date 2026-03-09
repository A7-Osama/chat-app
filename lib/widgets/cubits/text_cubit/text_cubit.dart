import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'text_state.dart';

class TextCubit extends Cubit<TextState> {
  TextCubit() : super(TextInitial());
  // String? text;
  void detectLanguage(String text) {
    if (text.isNotEmpty) {
      bool isArabic = RegExp(r'^[\u0600-\u06FF]').hasMatch(text);
      isArabic ? emit(TextArabic()) : emit(TextEnglish());
    } else {
      emit(TextEnglish());
    }
  }
}
