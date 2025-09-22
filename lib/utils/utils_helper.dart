import 'dart:ui';

import 'package:flutter/material.dart';

class AppColors {
  static const Color MAIN_BLACK = Color(0xFF000000);
  static const Color SECONDARY_BLACK = Color(0xFF232222);
  static const Color GRAY =Color(0xFF8F8D8D);
}

TextStyle SNTextStyle16({
  Color color = Colors.black,
  fontWeight = FontWeight.normal,

}) {
  return TextStyle(
    fontSize: 16,
    color: color,
    fontWeight: fontWeight,
  );
}

TextStyle SNTextStyle12({
  Color color = Colors.black,
  fontWeight = FontWeight.normal,

}) {
  return TextStyle(
    fontSize: 12,
    color: color,
    fontWeight: fontWeight,
  );
}

TextStyle SNTextStyle18({
  Color color = Colors.black,
  fontWeight = FontWeight.normal,

}) {
  return TextStyle(
    fontSize: 18,
    color: color,
    fontWeight: fontWeight,
  );
}

TextStyle SNTextStyle14({
  Color color = Colors.black,
  fontWeight = FontWeight.normal,

}) {
  return TextStyle(
    fontSize: 14,
    color: color,
    fontWeight: fontWeight,
  );
}
TextStyle SNTextStyle22({
  Color color = Colors.black,
  fontWeight = FontWeight.normal,

}) {
  return TextStyle(
    fontSize: 22,
    color: color,
    fontWeight: fontWeight,
  );
}