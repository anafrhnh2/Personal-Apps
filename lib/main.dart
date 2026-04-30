import 'package:flutter/material.dart';
import 'package:aina_personal_app/home.dart';

void main() {
  runApp(MaterialApp(
    initialRoute: 'home',
    debugShowCheckedModeBanner: false,
    routes: {
      'home': (context) => MyHome(),
    },
  ));
}

