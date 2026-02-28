import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../services/blockchain_service.dart';

class ScanVoiceScreen extends StatefulWidget {
  const ScanVoiceScreen({super.key});

  @override
  State<ScanVoiceScreen> createState() => _ScanVoiceScreenState();
}

class _ScanVoiceScreenState extends State<ScanVoiceScreen> {
  final _blockchainService = BlockchainService();
  final _player = AudioPlayer();

  Map<String, dynamic>? _certificate;

  void _simulateScan() {
    final cert = _blockchainService.buildCertificate(
      objectName: 'Masque Dan rituel',
      artisanId: 'artisan_korhogo_01',
      imageFingerprint: 'vision:mask_score_0.92',
    );

    setState(() => _certificate = cert);
  }

  Future<void> _playEcho() async {
    await _player.play(
      UrlSource(
        'https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
      ),
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan & Voix certifiés')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Simulation caméra: scanner un masque, vérifier le certificat puis écouter la note vocale “L\'écho des ancêtres”.',
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _simulateScan,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Simuler le scan d\'objet'),
            ),
            const SizedBox(height: 12),
            if (_certificate != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Certificat Blockchain', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Objet: ${_certificate!['objectName']}'),
                      Text('Statut: ${_certificate!['status']}'),
                      Text('Hash: ${_certificate!['hash']}'),
                      Text('Tx: ${_certificate!['mockTxId']}'),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _playEcho,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Lire “L\'écho des ancêtres”'),
            ),
          ],
        ),
      ),
    );
  }
}
