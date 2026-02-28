import 'cultural_site.dart';

class RecommendationResult {
  const RecommendationResult({required this.site, required this.score, required this.reason});

  final CulturalSite site;
  final double score;
  final String reason;
}
