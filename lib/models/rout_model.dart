import 'package:a7_chat/constants.dart';

class RoutModel {
  final String k, routK, post;

  const RoutModel({required this.k, required this.routK, required this.post});

  static RoutModel logPage() {
    return const RoutModel(k: 'Dont', routK: kRegPID, post: kReg);
  }

  static RoutModel regPage() {
    return const RoutModel(k: 'Aready', routK: kLogPID, post: kLog);
  }
}
