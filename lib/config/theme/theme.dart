import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.deepPurple,
  Colors.deepPurpleAccent,
  Colors.purple,
  Colors.purpleAccent,
  Colors.cyanAccent,
  Colors.blueAccent,
  Colors.blue,
];

class AppTheme {
  final int selectedColor;
  AppTheme({this.selectedColor = 0})
    : assert(selectedColor >= 0, 'Selected color must be greater than 0'),
      assert(
        selectedColor < colorList.length,
        'Selected color must be less or equal to ${colorList.length - 1}',
      );

  ThemeData getTheme() => ThemeData(
    // useMaterial2: true;
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(
      centerTitle: true,
    )
  );
}
