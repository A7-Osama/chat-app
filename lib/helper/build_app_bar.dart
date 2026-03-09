import 'package:flutter/material.dart';
import 'package:a7_chat/constants.dart';
import 'package:a7_chat/widgets/app_bar_items.dart';

PreferredSizeWidget buildAppBar() {
  return AppBar(
    automaticallyImplyLeading: false,
    centerTitle: true,
    backgroundColor: kPrimaryColor,
    title: const AppBarItems(),
  );
}
