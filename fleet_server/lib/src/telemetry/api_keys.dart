import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Random device key (192 bits, base64url without "=").
String generateApiKey() {
  final random = Random.secure();
  final bytes = List<int>.generate(24, (_) => random.nextInt(256));
  return base64Url.encode(bytes).replaceAll('=', '');
}

/// Only the key hash is stored in the database, like a password.
String hashApiKey(String apiKey) =>
    sha256.convert(utf8.encode(apiKey)).toString();

/// Constant-time comparison, so response time does not leak the hash.
bool apiKeyMatches(String apiKey, String expectedHash) {
  final actual = hashApiKey(apiKey);
  if (actual.length != expectedHash.length) return false;
  var diff = 0;
  for (var i = 0; i < actual.length; i++) {
    diff |= actual.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
  }
  return diff == 0;
}
