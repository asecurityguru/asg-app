class CveItem {
  final String cveId;
  final String description;
  final double? cvssScore;
  final String severity;
  final String? published;

  CveItem({
    required this.cveId,
    required this.description,
    this.cvssScore,
    required this.severity,
    this.published,
  });

  factory CveItem.fromJson(Map<String, dynamic> json) {
    return CveItem(
      cveId: json['cve_id'] ?? '',
      description: json['description'] ?? '',
      cvssScore: (json['cvss_score'] as num?)?.toDouble(),
      severity: json['severity'] ?? 'Unknown',
      published: json['published'],
    );
  }
}
