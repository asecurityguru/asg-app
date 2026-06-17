import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Placeholder terms — wire this to a real WordPress endpoint later
/// (e.g. a "glossary" custom post type or tag) the same way Basics works.
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  static final List<Map<String, String>> _terms = [
    {
      'term': 'CVE',
      'full': 'Common Vulnerabilities and Exposures',
      'desc': 'A unique ID assigned to a publicly known security flaw, so '
          'everyone can refer to the same issue without confusion.',
    },
    {
      'term': 'CVSS',
      'full': 'Common Vulnerability Scoring System',
      'desc': 'A 0–10 scale ranking how severe a vulnerability is.',
    },
    {
      'term': 'Zero Trust',
      'full': 'Zero Trust Architecture',
      'desc': 'A security model that assumes no implicit trust, even inside '
          'the network perimeter.',
    },
    {
      'term': 'OWASP Top 10',
      'full': 'OWASP Top 10',
      'desc': 'The most critical web application security risks, updated '
          'periodically by the OWASP Foundation.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Glossary')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _terms.length,
        itemBuilder: (context, i) {
          final t = _terms[i];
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
                  Text(t['term']!, style: Theme.of(context).textTheme.titleLarge),
                  Text(t['full']!, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 6),
                  Text(t['desc']!, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
