import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/resource_controller.dart';
import 'package:mindcare_chatbot/models/article_content_model.dart';
import 'package:mindcare_chatbot/models/resource_card_model.dart';
import 'package:mindcare_chatbot/models/top_article_model.dart';
import 'package:mindcare_chatbot/widgets/resources_screens/article_bottom_actions.dart';
import 'package:mindcare_chatbot/widgets/resources_screens/article_content.dart';
import 'package:mindcare_chatbot/widgets/resources_screens/article_top_card.dart';
import 'package:share_plus/share_plus.dart';
// import other widgets
import 'package:url_launcher/url_launcher.dart';

// ════════════════════════════════════════════════════════════
//  ArticleScreen
// ════════════════════════════════════════════════════════════

class ArticleScreen extends StatelessWidget {
  final ResourceArticleModel article;
  const ArticleScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgCard,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.textSecondary,
              size: 16,
            ),
          ),
        ),
        title: Text(
          article.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.appBarTitle,
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.scaffoldGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
          child: Column(
            children: [
              ArticleTopCard(
                article: TopArticleModel(
                  icon: article.icon,
                  docField: 'Stress Management',
                  title: article.title,
                  docName: article.docName,
                  time: article.time,
                  timeIcon: article.timeIcon,
                ),
              ),
              const SizedBox(height: 16),
              ArticleContentWidget(contents: article.contents ?? []),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ✅ Open full article — logic unchanged
          if (article.isOnline && article.articleUrl != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () => launchUrl(Uri.parse(article.articleUrl!)),
                    icon: const Icon(
                      Icons.open_in_new_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Open Full Article on PubMed',
                      style: TextStyle(
                        fontFamily: AppText.fontBody,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ArticleBottomActions(article: article),
        ],
      ),
    );
  }
}

class ArticleTopCard extends StatelessWidget {
  final TopArticleModel article;
  const ArticleTopCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentBlue.withOpacity(0.18),
            AppColors.violet.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withOpacity(0.14),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.accentBlue.withOpacity(0.35)),
            ),
            child: Text(
              article.docField,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.accentBlue,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            article.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(article.icon, color: AppColors.accentBlue, size: 14),
              const SizedBox(width: 5),
              Text(
                article.docName,
                style: const TextStyle(
                  color: AppColors.accentBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 12),
              Icon(article.timeIcon, color: AppColors.textMuted, size: 12),
              const SizedBox(width: 5),
              Text(
                article.time,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ArticleContentWidget extends StatelessWidget {
  final List<ArticleContentModel> contents;
  const ArticleContentWidget({super.key, required this.contents});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: contents.asMap().entries.map((entry) {
          final isLast = entry.key == contents.length - 1;
          final item = entry.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        gradient: AppColors.brandGradient,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item.heading, style: AppText.h4)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Text(
                  item.content,
                  style: const TextStyle(
                    fontFamily: AppText.fontBody,
                    fontSize: 14,
                    height: 1.7,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              if (!isLast)
                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  color: Colors.white.withOpacity(0.05),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

// add this import

class ArticleBottomActions extends StatelessWidget {
  final ResourceArticleModel article;
  const ArticleBottomActions({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ResourcesController>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 20),
      child: Row(
        children: [
          // Share button
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                Share.share(
                  'Check out this article: ${article.title}\n\n${article.description}',
                  subject: article.title,
                );
              },
              icon: const Icon(Icons.share_rounded, size: 18),
              label: const Text('Share'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.borderSubtle),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Bookmark button
          Obx(() {
            final saved = controller.isBookmarked(article);
            return Container(
              decoration: BoxDecoration(
                color: saved
                    ? AppColors.teal.withOpacity(0.12)
                    : AppColors.bgCard,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: IconButton(
                onPressed: () => controller.toggleBookmark(article),
                icon: Icon(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: saved ? AppColors.teal : AppColors.textSecondary,
                  size: 20,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
