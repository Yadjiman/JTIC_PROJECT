import 'package:akwaba_trust_explore/services/mock_data.dart';
import 'package:akwaba_trust_explore/services/recommendation_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('returns exactly 3 recommendations sorted by score', () {
    final service = RecommendationService();

    final results = service.topRecommendations(
      sites: sampleSites,
      histoire: 1,
      spiritualite: 0.4,
      artisanat: 0.2,
      nature: 0.3,
    );

    expect(results.length, 3);
    expect(results[0].score >= results[1].score, isTrue);
    expect(results[1].score >= results[2].score, isTrue);
  });
}
