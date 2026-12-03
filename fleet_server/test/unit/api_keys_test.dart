import 'package:fleet_server/src/telemetry/api_keys.dart';
import 'package:test/test.dart';

void main() {
  test('generated keys are unique and have no "="', () {
    final keys = {for (var i = 0; i < 100; i++) generateApiKey()};
    expect(keys, hasLength(100));
    expect(keys.every((k) => !k.contains('=')), isTrue);
  });

  test('a key matches its own hash', () {
    final key = generateApiKey();
    expect(apiKeyMatches(key, hashApiKey(key)), isTrue);
  });

  test('another key does not match', () {
    expect(apiKeyMatches('zly-klucz', hashApiKey('dobry-klucz')), isFalse);
  });

  test('the hash is hex SHA-256', () {
    expect(
      hashApiKey('abc'),
      'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    );
  });
}
