class CulturalSite {
  const CulturalSite({
    required this.id,
    required this.name,
    required this.city,
    required this.tags,
    required this.storyWeight,
    required this.spiritualWeight,
    required this.artisanatWeight,
    required this.natureWeight,
    required this.popularity,
    required this.lat,
    required this.lng,
  });

  final String id;
  final String name;
  final String city;
  final List<String> tags;
  final double storyWeight;
  final double spiritualWeight;
  final double artisanatWeight;
  final double natureWeight;
  final double popularity;
  final double lat;
  final double lng;

  factory CulturalSite.fromMap(String id, Map<String, dynamic> map) {
    return CulturalSite(
      id: id,
      name: map['name'] as String,
      city: map['city'] as String,
      tags: List<String>.from(map['tags'] as List<dynamic>),
      storyWeight: (map['storyWeight'] as num).toDouble(),
      spiritualWeight: (map['spiritualWeight'] as num).toDouble(),
      artisanatWeight: (map['artisanatWeight'] as num).toDouble(),
      natureWeight: (map['natureWeight'] as num).toDouble(),
      popularity: (map['popularity'] as num).toDouble(),
      lat: (map['lat'] as num).toDouble(),
      lng: (map['lng'] as num).toDouble(),
    );
  }
}
