import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../services/mock_data.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final markers = sampleSites
        .map(
          (site) => Marker(
            markerId: MarkerId(site.id),
            position: LatLng(site.lat, site.lng),
            infoWindow: InfoWindow(title: site.name, snippet: site.city),
          ),
        )
        .toSet();

    return Scaffold(
      appBar: AppBar(title: const Text('Exploration culturelle')),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(7.54, -5.55),
                zoom: 6.0,
              ),
              markers: markers,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Sites suggérés: ${sampleSites.map((s) => s.name).join(' • ')}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
