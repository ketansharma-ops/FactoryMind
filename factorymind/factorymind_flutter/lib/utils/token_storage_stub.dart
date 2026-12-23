final Map<String, String> _mem = {};

Future<String?> readPlatformToken(String key) async => _mem[key];

Future<void> writePlatformToken(String key, String value) async {
  _mem[key] = value;
}
