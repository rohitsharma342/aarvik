import 'package:aarvik_app/data/models/api_models.dart';

class ContentCache {
  static final ContentCache _instance = ContentCache._internal();
  factory ContentCache() => _instance;
  ContentCache._internal();

  final Map<String, RhymeModel> _rhymesCache = {};
  final Map<String, ContentModel> _contentCache = {};
  List<RhymeModel> _trendingRhymesCache = [];

  void cacheRhyme(RhymeModel rhyme) {
    _rhymesCache[rhyme.id] = rhyme;
  }

  void cacheRhymes(List<RhymeModel> rhymes) {
    for (final rhyme in rhymes) {
      _rhymesCache[rhyme.id] = rhyme;
    }
  }

  RhymeModel? getRhyme(String id) {
    return _rhymesCache[id];
  }

  List<RhymeModel> getAllCachedRhymes() {
    return _rhymesCache.values.toList();
  }

  void cacheTrendingRhymes(List<RhymeModel> rhymes) {
    _trendingRhymesCache = rhymes;
    cacheRhymes(rhymes);
  }

  List<RhymeModel> getTrendingRhymes() {
    return _trendingRhymesCache;
  }

  void cacheContent(ContentModel content) {
    _contentCache[content.id] = content;
  }

  void cacheContentList(List<ContentModel> contentList) {
    for (final content in contentList) {
      _contentCache[content.id] = content;
    }
  }

  ContentModel? getContent(String id) {
    return _contentCache[id];
  }

  List<ContentModel> getAllCachedContent() {
    return _contentCache.values.toList();
  }

  List<ContentModel> getContentByCategory(String category) {
    return _contentCache.values
        .where((c) => c.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  void clearRhymesCache() {
    _rhymesCache.clear();
    _trendingRhymesCache.clear();
  }

  void clearContentCache() {
    _contentCache.clear();
  }

  void clearAll() {
    clearRhymesCache();
    clearContentCache();
  }
}
