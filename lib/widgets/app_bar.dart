import 'package:flutter/material.dart';
import 'package:whipx/theme/whipx_theme.dart';

PreferredSizeWidget whipxAppBar() {
  return AppBar(
    backgroundColor: WhipxColors.appBar,
    elevation: 0,
    centerTitle: true,
    title: const Text(
      'Whipx',
      style: TextStyle(
        color: WhipxColors.accent,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
    ),
  );
}
