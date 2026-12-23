import 'dart:js_interop';
import 'package:web/web.dart' as web;

bool platformDownloadTextFile({
  required String filename,
  required String content,
  required String mimeType,
}) {
  final parts = <JSAny>[content.toJS].toJS;
  final blob = web.Blob(parts, web.BlobPropertyBag(type: mimeType));
  final url = web.URL.createObjectURL(blob);
  final anchor = web.document.createElement('a') as web.HTMLAnchorElement
    ..href = url
    ..download = filename;
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  web.URL.revokeObjectURL(url);
  return true;
}
