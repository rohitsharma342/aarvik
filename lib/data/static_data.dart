import 'package:aarvik_app/data/models/content_item.dart';

class StaticData {
  static List<Map<String, dynamic>> get rhymes => [];
  static List<Map<String, dynamic>> get colors => [];
  static List<Map<String, dynamic>> get maths => [];
  static List<Map<String, dynamic>> get knowledge => [];
  static List<Map<String, dynamic>> get allContent => [];
  static List<Map<String, dynamic>> get trendingContent => [];
  static List<String> get categories => ['rhymes', 'colors', 'maths', 'knowledge'];

  static List<ContentItem> getByCategory(ContentCategory category) {
    return [];
  }

  static List<ContentItem> search(String query) {
    return [];
  }
}