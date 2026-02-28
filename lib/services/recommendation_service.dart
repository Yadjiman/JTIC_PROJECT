import '../models/cultural_site.dart';
import '../models/recommendation_result.dart';

class RecommendationService {
  List<RecommendationResult> topRecommendations({
    required List<CulturalSite> sites,
    required double histoire,
    required double spiritualite,
    required double artisanat,
    required double nature,
  }) {
    final results = sites.map((site) {
      final score =
          (site.storyWeight * histoire) +
          (site.spiritualWeight * spiritualite) +
          (site.artisanatWeight * artisanat) +
          (site.natureWeight * nature) +
          (site.popularity * 0.2);

      final reason = _buildReason(site, histoire, spiritualite, artisanat, nature);
      return RecommendationResult(site: site, score: score, reason: reason);
    }).toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return results.take(3).toList();
  }

  String _buildReason(
    CulturalSite site,
    double histoire,
    double spiritualite,
    double artisanat,
    double nature,
  ) {
    final preferences = <MapEntry<String, double>>[
      MapEntry('histoire', histoire * site.storyWeight),
      MapEntry('spiritualité', spiritualite * site.spiritualWeight),
      MapEntry('artisanat', artisanat * site.artisanatWeight),
      MapEntry('nature', nature * site.natureWeight),
    ]..sort((a, b) => b.value.compareTo(a.value));

    return 'Très pertinent pour ${preferences.first.key} avec forte affinité locale à ${site.city}.';
  }
}
