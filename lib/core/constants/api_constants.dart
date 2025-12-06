class ApiConstants {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com';
  static const String feedEndpoint = '/v5/feed';
  static const String detailsEndpoint = '/v5/feed/details';

  static String get feedUrl => '$baseUrl$feedEndpoint';
  static String get detailsUrl => '$baseUrl$detailsEndpoint';
}