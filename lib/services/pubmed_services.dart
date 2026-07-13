import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mindcare_chatbot/models/article_content_model.dart';
import 'package:mindcare_chatbot/models/resource_card_model.dart';

class PubMedService {
  static const String _base = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils';

  // Tab index ke hisaab se query
  static const Map<int, String> _queries = {
    0: 'stress management psychological',
    1: 'anxiety disorder treatment mindfulness',
    2: 'self care mental health wellbeing',
    3: 'motivation positive psychology resilience',
  };

  static const Map<int, String> _tabNames = {
    0: 'Stress',
    1: 'Anxiety',
    2: 'Self-Care',
    3: 'Motivation',
  };

  static const Map<int, IconData> _tabIcons = {
    0: Icons.self_improvement_outlined,
    1: Icons.psychology_alt_outlined,
    2: Icons.favorite_outline,
    3: Icons.emoji_events_outlined,
  };

  /// Tab ke liye articles fetch karo
  Future<List<ResourceArticleModel>> fetchForTab(int tabIndex) async {
    final query = _queries[tabIndex] ?? 'mental health';

    // Step 1: IDs fetch karo
    final searchUri = Uri.parse(
      '$_base/esearch.fcgi'
      '?db=pubmed'
      '&term=${Uri.encodeComponent(query)}'
      '&retmax=6'
      '&sort=relevance'
      '&retmode=json',
    );

    final searchRes = await http
        .get(searchUri)
        .timeout(const Duration(seconds: 10));

    if (searchRes.statusCode != 200) throw Exception('Search failed');

    final ids = (jsonDecode(searchRes.body)['esearchresult']['idlist'] as List)
        .cast<String>();

    if (ids.isEmpty) return [];

    // Step 2: Details fetch karo
    final summaryUri = Uri.parse(
      '$_base/esummary.fcgi'
      '?db=pubmed'
      '&id=${ids.join(',')}'
      '&retmode=json',
    );

    final summaryRes = await http
        .get(summaryUri)
        .timeout(const Duration(seconds: 10));

    if (summaryRes.statusCode != 200) throw Exception('Summary failed');

    final result =
        jsonDecode(summaryRes.body)['result'] as Map<String, dynamic>;

    return ids.where((id) => result.containsKey(id)).map((id) {
      final data = result[id];
      final title = (data['title'] ?? 'No Title').toString();
      final source = (data['source'] ?? 'PubMed').toString();
      final authors =
          (data['authors'] as List?)
              ?.map((a) => a['name'].toString())
              .take(1)
              .join(', ') ??
          source;
      final pubDate = (data['pubdate'] ?? '').toString();

      return ResourceArticleModel(
        id: 'pubmed_$id',
        icon: _tabIcons[tabIndex] ?? Icons.article_outlined,
        title: title.length > 80 ? '${title.substring(0, 77)}...' : title,
        description: 'Published in $source. Tap to read full article.',
        docName: authors.isNotEmpty ? authors : source,
        docIcon: Icons.person_outline,
        time: pubDate.isNotEmpty ? pubDate : 'Recent',
        timeIcon: Icons.calendar_today_outlined,
        isOnline: true,
        articleUrl: 'https://pubmed.ncbi.nlm.nih.gov/$id/',
        contents: [
          ArticleContentModel(
            heading: 'About This Article',
            content:
                'This is a peer-reviewed article from $source. '
                'Tap "Open Article" below to read the full content on PubMed.',
          ),
          ArticleContentModel(
            heading: 'Source',
            content:
                'PubMed • National Library of Medicine\n'
                'https://pubmed.ncbi.nlm.nih.gov/$id/',
          ),
        ],
      );
    }).toList();
  }
}
