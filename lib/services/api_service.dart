import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/basics_post.dart';
import '../models/news_item.dart';
import '../models/cve_item.dart';

class ApiConfig {
  static const String wpPostsUrl  = 'https://asecurityguru.com/wp-json/wp/v2/posts';
  static const String newsFeedUrl = 'https://asecurityguru.com/tools/news-feed.php';
  static const String cveFeedUrl  = 'https://asecurityguru.com/tools/cve-feed.php';
}

/// Simple in-memory cache — avoids re-fetching on every tab switch.
class _Cache {
  static final Map<String, _CacheEntry> _store = {};
  static const _ttl = Duration(minutes: 10);

  static dynamic get(String key) {
    final e = _store[key];
    if (e == null) return null;
    if (DateTime.now().difference(e.time) > _ttl) { _store.remove(key); return null; }
    return e.data;
  }

  static void set(String key, dynamic data) {
    _store[key] = _CacheEntry(data, DateTime.now());
  }
}

class _CacheEntry {
  final dynamic data;
  final DateTime time;
  _CacheEntry(this.data, this.time);
}

class ApiService {
  static Future<List<BasicsPost>> fetchBasics({int perPage = 15, bool forceRefresh = false}) async {
    const key = 'basics';
    if (!forceRefresh) {
      final cached = _Cache.get(key);
      if (cached != null) return cached as List<BasicsPost>;
    }
    final uri = Uri.parse('${ApiConfig.wpPostsUrl}?per_page=$perPage');
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) throw Exception('Failed to load basics (${res.statusCode})');
    final List data = jsonDecode(res.body);
    final posts = data.map((e) => BasicsPost.fromJson(e)).toList();
    _Cache.set(key, posts);
    return posts;
  }

  static Future<List<NewsItem>> fetchNews({bool forceRefresh = false}) async {
    const key = 'news';
    if (!forceRefresh) {
      final cached = _Cache.get(key);
      if (cached != null) return cached as List<NewsItem>;
    }
    final res = await http.get(Uri.parse(ApiConfig.newsFeedUrl))
        .timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) throw Exception('Failed to load news (${res.statusCode})');
    final List items = jsonDecode(res.body)['items'] ?? [];
    final news = items.map((e) => NewsItem.fromJson(e)).toList();
    _Cache.set(key, news);
    return news;
  }

  static Future<List<CveItem>> fetchCves({bool forceRefresh = false}) async {
    const key = 'cves';
    if (!forceRefresh) {
      final cached = _Cache.get(key);
      if (cached != null) return cached as List<CveItem>;
    }
    final res = await http.get(Uri.parse(ApiConfig.cveFeedUrl))
        .timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) throw Exception('Failed to load CVEs (${res.statusCode})');
    final List items = jsonDecode(res.body)['items'] ?? [];
    final cves = items.map((e) => CveItem.fromJson(e)).toList();
    _Cache.set(key, cves);
    return cves;
  }
}
