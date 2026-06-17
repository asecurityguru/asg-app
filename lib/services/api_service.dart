import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/basics_post.dart';
import '../models/news_item.dart';
import '../models/cve_item.dart';

/// ⚠️ EDIT THESE if your URLs differ from the defaults below.
class ApiConfig {
  static const String wpPostsUrl =
      'https://asecurityguru.com/wp-json/wp/v2/posts';
  static const String newsFeedUrl =
      'https://asecurityguru.com/tools/news-feed.php';
  static const String cveFeedUrl =
      'https://asecurityguru.com/tools/cve-feed.php';
}

class ApiService {
  static Future<List<BasicsPost>> fetchBasics({int perPage = 10}) async {
    final uri = Uri.parse('${ApiConfig.wpPostsUrl}?per_page=$perPage');
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) {
      throw Exception('Failed to load basics (${res.statusCode})');
    }
    final List data = jsonDecode(res.body);
    return data.map((e) => BasicsPost.fromJson(e)).toList();
  }

  static Future<List<NewsItem>> fetchNews() async {
    final uri = Uri.parse(ApiConfig.newsFeedUrl);
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) {
      throw Exception('Failed to load news (${res.statusCode})');
    }
    final Map data = jsonDecode(res.body);
    final List items = data['items'] ?? [];
    return items.map((e) => NewsItem.fromJson(e)).toList();
  }

  static Future<List<CveItem>> fetchCves() async {
    final uri = Uri.parse(ApiConfig.cveFeedUrl);
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) {
      throw Exception('Failed to load CVEs (${res.statusCode})');
    }
    final Map data = jsonDecode(res.body);
    final List items = data['items'] ?? [];
    return items.map((e) => CveItem.fromJson(e)).toList();
  }
}
