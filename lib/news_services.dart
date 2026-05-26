import 'dart:convert';

import 'package:news_app/news_model.dart';
import 'package:http/http.dart' as http;

class NewsService {
  static const String _apiKey = '5dfc411f5d324731a64be02a9cbadd85';
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<NewsModel>> fetchSources() async {
    final url = Uri.parse(
      '$_baseUrl/sources'
      '?apiKeys=$_apiKey'
    );

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ).timeout(
      const Duration(seconds: 10),
      onTimeout: () => throw Exception('Request timed out'),
    );

    if (response.statusCode == 200) {
      final Map<

   
  }
}