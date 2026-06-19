import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../services/api_service.dart';
import '../models/news_item.dart';
import '../theme/app_theme.dart';
import 'article_view_screen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});
  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<NewsItem>> _future;

  static const _sourceColors = {
    'Krebs on Security':  Color(0xFF1A3A5C),
    'The Hacker News':    Color(0xFF7B2D8B),
    'Bleeping Computer':  Color(0xFF1565C0),
    'Dark Reading':       Color(0xFF2E7D32),
    'Security Week':      Color(0xFFC62828),
    'CISA Advisories':    Color(0xFF37474F),
  };

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchNews();
  }

  Future<void> _refresh() async {
    setState(() => _future = ApiService.fetchNews(forceRefresh: true));
  }

  void _open(NewsItem item) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => ArticleViewScreen(url: item.link, title: item.source),
    ));
  }

  String _timeAgo(String? published) {
    if (published == null) return '';
    final dt = DateTime.tryParse(published);
    if (dt == null) return '';
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24)   return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Security News'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.white12),
        ),
      ),
      body: RefreshIndicator(
        color: AppColors.amber,
        onRefresh: _refresh,
        child: FutureBuilder<List<NewsItem>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _SkeletonList();
            }
            if (snapshot.hasError) {
              return _ErrorView(onRetry: _refresh);
            }
            final items = snapshot.data ?? [];
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final color = _sourceColors[item.source] ?? AppColors.navyLight;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _open(item),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: color.withOpacity(0.3)),
                                ),
                                child: Text(item.source,
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: color),
                                ),
                              ),
                              const Spacer(),
                              Text(_timeAgo(item.published),
                                style: const TextStyle(fontSize: 11, color: AppColors.muted),
                              ),
                            ]),
                            const SizedBox(height: 10),
                            Text(item.title,
                              style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600,
                                color: AppColors.navy, height: 1.4,
                              ),
                            ),
                            if (item.summary.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(item.summary,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12.5, color: AppColors.muted, height: 1.5),
                              ),
                            ],
                            const SizedBox(height: 10),
                            Row(children: [
                              const Spacer(),
                              Text('Read more →',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                                    color: AppColors.navy.withOpacity(0.6)),
                              ),
                            ]),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _SkeletonList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE8ECF4),
      highlightColor: Colors.white,
      child: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 6,
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Container(
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});
  @override
  Widget build(BuildContext context) {
    return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.wifi_off_rounded, size: 48, color: AppColors.muted),
      const SizedBox(height: 12),
      const Text("Couldn't load news", style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 16),
      ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
    ]));
  }
}
