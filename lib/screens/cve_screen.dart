import 'package:flutter/material.dart';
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
    setState(() => _future = ApiService.fetchCves());
  }

  Color _severityColor(String severity) {
    switch (severity) {
      case 'Critical':
        return AppColors.critical;
      case 'High':
        return AppColors.high;
      case 'Medium':
        return AppColors.medium;
      case 'Low':
        return AppColors.low;
      default:
        return AppColors.muted;
    }
  }

  Color _severityTextColor(String severity) {
    // Amber/yellow badges need dark text for contrast
    if (severity == 'High' || severity == 'Medium') return const Color(0xFF3A2200);
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CVE Tracker')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<CveItem>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        "Couldn't load CVEs. Pull down to retry.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ),
                  ),
                ],
              );
            }
            final items = snapshot.data ?? [];
            return ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppColors.line),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.cveId, style: Theme.of(context).textTheme.titleMedium),
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: _severityColor(item.severity),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                item.severity.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: _severityTextColor(item.severity),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.cvssScore != null
                              ? 'CVSS ${item.cvssScore}'
                              : 'CVSS unknown',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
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
