part of 'text_cubit.dart';

@immutable
sealed class TextState {}

final class TextInitial extends TextState {
  final TextDirection ar = TextDirection.ltr;
}

final class TextArabic extends TextState {
  final TextDirection ar = TextDirection.rtl;
}

final class TextEnglish extends TextState {
  final TextDirection en = TextDirection.ltr;
}
