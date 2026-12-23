import 'token_storage_stub.dart'
    if (dart.library.js_interop) 'token_storage_web.dart';

/// Persists the isolated session token safely in browser localStorage on Web
/// (or an in-memory map during VM/widget tests).
abstract class TokenStorage {
  static Future<String?> read(String key) => readPlatformToken(key);
  static Future<void> write(String key, String value) => writePlatformToken(key, value);
}
