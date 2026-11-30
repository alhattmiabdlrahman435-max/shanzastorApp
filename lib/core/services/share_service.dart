import 'package:flutter/services.dart';

class ShareService {
  static const MethodChannel _channel = MethodChannel('com.tstore/share');

  /// Shares text (product link & details) using the platform's native share sheet.
  static Future<void> share({required String text, String? title}) async {
    try {
      await _channel.invokeMethod('share', {
        'text': text,
        'title': title,
      });
    } on PlatformException catch (_) {
      // Fallback: Copy to clipboard if platform sharing fails
      await Clipboard.setData(ClipboardData(text: text));
      // You can log or handle this silently
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
    }
  }
}
