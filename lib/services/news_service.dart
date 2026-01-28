import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  final String apiKey = '5772f15508b14a9ab153f43761226eef';
  final String baseUrl =
      'https://newsapi.org/v2/top-headlines?country=us';

  Future<List<NewsModel>> fetchNews() async {
    final response = await http.get(
      Uri.parse('$baseUrl&apiKey=$apiKey'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List articles = data['articles'];

      return articles
          .map((article) => NewsModel.fromJson(article))
          .toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
