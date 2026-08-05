import 'package:flutter/material.dart';


final lightTheme = ThemeData(

  brightness: Brightness.light,

  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.green,
  ),

);


final darkTheme = ThemeData(

  brightness: Brightness.dark,

  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.green,
    brightness: Brightness.dark,
  ),

);