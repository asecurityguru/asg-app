import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../services/api_service.dart';
import '../models/cve_item.dart';
import '../theme/app_theme.dart';

class CveScreen extends StatefulWidget {
  const CveScreen({super.key});
  @override
  State<CveScreen> createState() => _CveScreenState();
}

class _CveScreenState extends State<CveScreen> {
  late Future<List<CveItem>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchCves();
  }

  Future<void> _refresh() async {
    setState(() => _future = ApiService.fetchCves(forceRefresh: true));
  }

  Color _severityColor(String s) {
    switch (s) {
      case 'Critical': return AppColors.critical;
      case 'High':     return AppColors.high;
      case 'Medium':   return AppColors.medium;
      case 'Low':      return AppColors.low;
      default:         return AppColors.muted;
    }
  }

  Color _severityText(String s) =>
    (s == 'High' || s == 'Medium') ? const Color(0xFF3A2200) : Colors.white;

  String _timeAgo(String? published) {
    if (published == null) return '';
    final dt = DateTime.tryParse(published);
    if (dt == null) return '';
    final diff = DateTime.now().difference(dt);
    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('CVE Tracker')),
      body: RefreshIndicator(
        color: AppColors.amber,
        onRefresh: _refresh,
        child: FutureBuilder<List<CveItem>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _SkeletonList();
            }
            if (snapshot.hasError) {
              return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.wifi_off_rounded, size: 48, color: AppColors.muted),
                const SizedBox(height: 12),
                const Text("Couldn't load CVEs", style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: _refresh, child: const Text('Retry')),
              ]));
            }
            final items = snapshot.data ?? [];
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final sColor = _severityColor(item.severity);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: sColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(item.severity.toUpperCase(),
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800,
                                    color: _severityText(item.severity), letterSpacing: 0.5),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(item.cveId,
                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                                    color: AppColors.navy),
                              ),
                            ),
                            Text(_timeAgo(item.published),
                              style: const TextStyle(fontSize: 11, color: AppColors.muted),
                            ),
                          ]),
                          const SizedBox(height: 10),
                          Text(item.description,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13, color: AppColors.bodyText, height: 1.5),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.cvssScore != null
                                ? 'CVSS Score: ${item.cvssScore!.toStringAsFixed(1)}'
                                : 'CVSS: Pending',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                                  color: AppColors.navy),
                            ),
                          ),
                        ],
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
            height: 130,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
    );
  }
}
