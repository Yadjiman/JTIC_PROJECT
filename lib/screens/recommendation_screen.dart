import 'package:flutter/material.dart';

import '../models/recommendation_result.dart';
import '../services/mock_data.dart';
import '../services/recommendation_service.dart';

class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  final _service = RecommendationService();

  double _histoire = 0.8;
  double _spiritualite = 0.6;
  double _artisanat = 0.7;
  double _nature = 0.5;
  List<RecommendationResult> _results = const [];

  void _runRecommendation() {
    setState(() {
      _results = _service.topRecommendations(
        sites: sampleSites,
        histoire: _histoire,
        spiritualite: _spiritualite,
        artisanat: _artisanat,
        nature: _nature,
      );
    });
  }

  @override
  void initState() {
    super.initState();
    _runRecommendation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recommandation IA')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _slider('Histoire', _histoire, (v) => setState(() => _histoire = v)),
          _slider('Spiritualité', _spiritualite, (v) => setState(() => _spiritualite = v)),
          _slider('Artisanat', _artisanat, (v) => setState(() => _artisanat = v)),
          _slider('Nature', _nature, (v) => setState(() => _nature = v)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _runRecommendation,
            child: const Text('Générer 3 suggestions'),
          ),
          const SizedBox(height: 16),
          ..._results.map(
            (r) => Card(
              child: ListTile(
                title: Text(r.site.name),
                subtitle: Text('${r.reason}\nScore: ${r.score.toStringAsFixed(2)}'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slider(String label, double value, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label : ${(value * 100).round()}%'),
        Slider(value: value, onChanged: onChanged),
      ],
    );
  }
}
