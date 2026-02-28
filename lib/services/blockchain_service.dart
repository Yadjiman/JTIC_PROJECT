import 'dart:convert';

import 'package:crypto/crypto.dart';

class BlockchainService {
  String generateHash(Map<String, dynamic> payload) {
    final encoded = jsonEncode(payload);
    return sha256.convert(utf8.encode(encoded)).toString();
  }

  Map<String, dynamic> buildCertificate({
    required String objectName,
    required String artisanId,
    required String imageFingerprint,
  }) {
    final now = DateTime.now().toUtc();
    final payload = {
      'objectName': objectName,
      'artisanId': artisanId,
      'imageFingerprint': imageFingerprint,
      'timestamp': now.toIso8601String(),
    };

    final hash = generateHash(payload);
    return {
      ...payload,
      'hash': hash,
      'status': 'verified',
      'mockTxId': 'ATE-${hash.substring(0, 10).toUpperCase()}',
    };
  }
}
