class AppConstants {
  static const String appName = 'Aarvik';
  static const String tagline = 'Made With BrainBox';
  static const String appDescription = 'Fun & Educational for Toddlers';

  static const int splashDuration = 3;
  static const int defaultUsageLimit = 30;

  static const List<String> languages = ['English', 'Hindi'];
  static const List<int> ageGroups = [1, 2, 3];

  static const Map<String, String> categoryNames = {
    'rhymes': 'Rhymes',
    'colors': 'Colors',
    'maths': 'Maths',
    'knowledge': 'Knowledge',
  };

  static const Map<String, String> categoryNamesHindi = {
    'rhymes': 'कविताएं',
    'colors': 'रंग',
    'maths': 'गणित',
    'knowledge': 'ज्ञान',
  };

  static const String noResultsMessage = 'No results found. Try a different search!';
  static const String noResultsMessageHindi = 'कोई परिणाम नहीं मिला। कुछ और खोजें!';

  static const String noFavoritesMessage = 'No favorites yet! Start exploring and add some!';
  static const String noFavoritesMessageHindi = 'अभी तक कोई पसंदीदा नहीं! एक्सप्लोर करें और जोड़ें!';

  static const String audioErrorMessage = 'Could not play audio. Please try again.';
  static const String audioErrorMessageHindi = 'ऑडियो नहीं चला सका। कृपया पुनः प्रयास करें।';
}