import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../services/api_service.dart';
import '../models/basics_post.dart';
import '../theme/app_theme.dart';
import 'article_view_screen.dart';

class BasicsScreen extends StatefulWidget {
  const BasicsScreen({super.key});
  @override
  State<BasicsScreen> createState() => _BasicsScreenState();
}

class _BasicsScreenState extends State<BasicsScreen> {
  late Future<List<BasicsPost>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchBasics();
  }

  Future<void> _refresh() async {
    setState(() => _future = ApiService.fetchBasics(forceRefresh: true));
  }

  void _open(BasicsPost post) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => ArticleViewScreen(url: post.link, title: post.title),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Security Basics')),
      body: RefreshIndicator(
        color: AppColors.amber,
        onRefresh: _refresh,
        child: FutureBuilder<List<BasicsPost>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _SkeletonList();
            }
            if (snapshot.hasError) {
              return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.wifi_off_rounded, size: 48, color: AppColors.muted),
                const SizedBox(height: 12),
                const Text("Couldn't load posts", style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: _refresh, child: const Text('Retry')),
              ]));
            }
            final posts = snapshot.data ?? [];
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              itemCount: posts.length,
              itemBuilder: (context, i) {
                final post = posts[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _open(post),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            width: 4, height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.amber,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.amber.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text('Security Basics',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                                      color: AppColors.amber),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(post.title,
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                                    color: AppColors.navy, height: 1.3),
                              ),
                              if (post.excerpt.isNotEmpty) ...[
                                const SizedBox(height: 5),
                                Text(post.excerpt,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.muted, height: 1.4),
                                ),
                              ],
                            ],
                          )),
                          const SizedBox(width: 8),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
                        ]),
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
            height: 90,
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
