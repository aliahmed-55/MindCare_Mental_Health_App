import 'package:flutter/material.dart';

class TopArticleModel {
  final IconData icon;
  final String docField;
  final String title;
  final String docName;
  final String time;
  final IconData timeIcon;

  TopArticleModel({
    required this.icon,
    required this.docField,
    required this.title,
    required this.docName,
    required this.time,
    required this.timeIcon,
  });
}
