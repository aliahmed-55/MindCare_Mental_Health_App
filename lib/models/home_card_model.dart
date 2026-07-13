import 'package:flutter/material.dart';

class HomeCardModel {
  final String imagePath;
  final String title;
  final String subtitle;
  final Color bgColor;
  final String buttonText;
  final Color buttonColor;
  final Color cardcolor;
  final String route;
  // final Widget screen;

  HomeCardModel({
    required this.imagePath,
    required this.cardcolor,
    required this.title,
    required this.subtitle,
    required this.bgColor,
    required this.buttonText,
    required this.route,
    required this.buttonColor,
  });
}
