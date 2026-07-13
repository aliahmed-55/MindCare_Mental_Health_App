import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mindcare_chatbot/data/resource_article_data.dart';
import 'package:mindcare_chatbot/models/resource_card_model.dart';
import 'package:mindcare_chatbot/services/pubmed_services.dart';

class ResourcesController extends GetxController {
  final box = GetStorage();
  final _pubMed = PubMedService();

  var selectedTabIndex = 0.obs;
  var savedArticleIds = <String>[].obs;
  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var isOnline = true.obs;

  // ✅ API articles — tab index ke hisaab se cache
  final _apiCache = <int, List<ResourceArticleModel>>{};

  // ✅ Current tab ki displayed list
  var displayedArticles = <ResourceArticleModel>[].obs;

  StreamSubscription? _connectivitySub;

  @override
  void onInit() {
    super.onInit();
    loadSavedIds();
    _checkConnectivity();
    _listenConnectivity();
    _loadTabArticles(0); // pehla tab load karo
  }

  @override
  void onClose() {
    _connectivitySub?.cancel();
    super.onClose();
  }

  // ── Connectivity ──────────────────────────────────────────
  Future<void> _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    isOnline.value = result != ConnectivityResult.none;
  }

  void _listenConnectivity() {
    _connectivitySub = Connectivity().onConnectivityChanged.listen((result) {
      final wasOffline = !isOnline.value;
      isOnline.value = result != ConnectivityResult.none;

      // Wapas online aya? Current tab reload karo
      if (wasOffline && isOnline.value) {
        _apiCache.remove(selectedTabIndex.value); // cache clear
        _loadTabArticles(selectedTabIndex.value);
        Get.snackbar(
          '🌐 Online',
          'Fresh articles load ho rahe hain',
          duration: const Duration(seconds: 2),
        );
      }
    });
  }

  // ── Tab Load ──────────────────────────────────────────────
  Future<void> _loadTabArticles(int tabIndex) async {
    isLoading.value = true;

    // Pehle local data dikhao (instant)
    displayedArticles.value = _localArticles(tabIndex);

    if (isOnline.value) {
      // Cache mein hai?
      if (_apiCache.containsKey(tabIndex)) {
        displayedArticles.value = _apiCache[tabIndex]!;
        isLoading.value = false;
        return;
      }

      try {
        final apiArticles = await _pubMed.fetchForTab(tabIndex);
        if (apiArticles.isNotEmpty) {
          _apiCache[tabIndex] = apiArticles;
          displayedArticles.value = apiArticles;
        }
        // API articles nahi mile? Local hi rehne do
      } catch (e) {
        // API fail — local articles already dikh rahe hain
        Get.snackbar(
          '⚠️ Notice',
          'Could not load online articles. Showing local content.',
          duration: const Duration(seconds: 3),
        );
      }
    }

    isLoading.value = false;
  }

  // ── Tab change ────────────────────────────────────────────
  void changeTab(int index) {
    selectedTabIndex.value = index;
    searchQuery.value = '';
    _loadTabArticles(index);
  }

  // ── Refresh (pull to refresh) ─────────────────────────────
  Future<void> refreshCurrentTab() async {
    _apiCache.remove(selectedTabIndex.value);
    await _loadTabArticles(selectedTabIndex.value);
  }

  // ── Search filter ─────────────────────────────────────────
  List<ResourceArticleModel> get filteredArticles {
    if (searchQuery.isEmpty) return displayedArticles;
    final q = searchQuery.value.toLowerCase();
    return displayedArticles
        .where(
          (a) =>
              a.title.toLowerCase().contains(q) ||
              a.description.toLowerCase().contains(q),
        )
        .toList();
  }

  void updateSearch(String query) => searchQuery.value = query;

  // ── Local data ────────────────────────────────────────────
  List<ResourceArticleModel> _localArticles(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return ResourceArticleData.stressResources;
      case 1:
        return ResourceArticleData.anxietyResources;
      case 2:
        return ResourceArticleData.selfCareResources;
      case 3:
        return ResourceArticleData.motivationResources;
      default:
        return [];
    }
  }

  // ── Bookmark ──────────────────────────────────────────────
  void loadSavedIds() {
    List<String>? saved = box.read<List>('savedArticleIds')?.cast<String>();
    if (saved != null) savedArticleIds.value = saved;
  }

  void _saveIds() => box.write('savedArticleIds', savedArticleIds.toList());

  void toggleBookmark(ResourceArticleModel article) {
    if (savedArticleIds.contains(article.id)) {
      savedArticleIds.remove(article.id);
      Get.snackbar('Removed', 'Article removed from saved');
    } else {
      savedArticleIds.add(article.id);
      Get.snackbar('Saved', 'Article saved for later');
    }
    _saveIds();
  }

  bool isBookmarked(ResourceArticleModel article) =>
      savedArticleIds.contains(article.id);
}
