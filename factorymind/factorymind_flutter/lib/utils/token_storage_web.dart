import 'package:web/web.dart' as web;

Future<String?> readPlatformToken(String key) async {
  return web.window.localStorage.getItem(key);
}

Future<void> writePlatformToken(String key, String value) async {
  web.window.localStorage.setItem(key, value);
}
