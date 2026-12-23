import 'download_helper_stub.dart'
    if (dart.library.js_interop) 'download_helper_web.dart';

/// Triggers a browser file download on Web, or returns false on non-web platforms.
bool downloadTextFile({
  required String filename,
  required String content,
  required String mimeType,
}) {
  return platformDownloadTextFile(
    filename: filename,
    content: content,
    mimeType: mimeType,
  );
}
