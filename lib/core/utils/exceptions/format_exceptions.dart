/// Custom exception class to handle various format-related errors.
class TFormatException implements Exception {
  final String message;

  const TFormatException([
    this.message =
        'حدث خطأ غير متوقع في تنسيق البيانات. يرجى التحقق من المدخلات.',
  ]);

  factory TFormatException.fromMessage(String message) {
    return TFormatException(message);
  }

  String get formattedMessage => message;

  factory TFormatException.fromCode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return const TFormatException(
          'صيغة البريد الإلكتروني غير صالحة. يرجى إدخال بريد إلكتروني صحيح.',
        );
      case 'invalid-phone-number-format':
        return const TFormatException(
          'صيغة رقم الجوال غير صالحة. يرجى إدخال رقم صحيح.',
        );
      case 'invalid-date-format':
        return const TFormatException(
          'صيغة التاريخ غير صالحة. يرجى إدخال تاريخ صحيح.',
        );
      case 'invalid-url-format':
        return const TFormatException(
          'صيغة الرابط غير صالحة. يرجى إدخال رابط صحيح.',
        );
      case 'invalid-credit-card-format':
        return const TFormatException(
          'رقم البطاقة الائتمانية غير صالح. يرجى التحقق من الرقم.',
        );
      case 'invalid-numeric-format':
        return const TFormatException('يجب أن يكون الإدخال بصيغة رقمية صالحة.');
      default:
        return const TFormatException();
    }
  }
}
