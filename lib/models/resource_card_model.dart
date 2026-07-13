import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/models/article_content_model.dart';

class ResourceArticleModel {
  final IconData icon;
  final String id;
  final String title;
  final String description;
  final bool isBookmarked;
  final String docName;
  final IconData docIcon;
  final String time;
  final IconData timeIcon;
  final List<ArticleContentModel>? contents;
  final bool isOnline; // ✅ NEW: API se aya?
  final String? articleUrl; // ✅ NEW: PubMed link

  ResourceArticleModel({
    required this.icon,
    required this.id,
    required this.title,
    required this.description,
    this.isBookmarked = false,
    required this.docName,
    required this.docIcon,
    required this.time,
    required this.timeIcon,
    this.contents,
    this.isOnline = false, // ✅ default false
    this.articleUrl, // ✅ optional
  });
}
