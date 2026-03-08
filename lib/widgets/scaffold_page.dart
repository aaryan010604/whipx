import 'package:flutter/material.dart';
import 'app_bar.dart';

Widget scaffoldPage(String title) {
  return Scaffold(
    backgroundColor: Colors.black,
    appBar: whipxAppBar(),
    body: Center(
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}
