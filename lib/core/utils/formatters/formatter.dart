import 'package:intl/intl.dart';

class TFormatter {
  static const String defaultLocale = 'ar';
  static const String defaultCurrencySymbol = 'ر.ي';

  static String formatDate(DateTime? date, {String locale = defaultLocale}) {
    date ??= DateTime.now();
    return DateFormat('dd MMMM yyyy', locale).format(date);
  }

  static String formatShortDate(
    DateTime? date, {
    String locale = defaultLocale,
  }) {
    date ??= DateTime.now();
    return DateFormat('dd MMM yyyy', locale).format(date);
  }

  static String formatNumber(num value, {String locale = defaultLocale}) {
    return NumberFormat.decimalPattern(locale).format(value);
  }

  static String formatCurrency(
    double amount, {
    String locale = defaultLocale,
    String? symbol,
  }) {
    final currencySymbol =
        symbol ?? (locale == 'ar' ? defaultCurrencySymbol : 'YER');
    final hasDecimals = amount % 1 != 0;
    final formatted = NumberFormat.currency(
      locale: locale,
      symbol: '',
      decimalDigits: hasDecimals ? 2 : 0,
    ).format(amount).replaceAll(RegExp(r'[\u200E\u200F]'), '').trim();
    return '$formatted $currencySymbol';
  }

  static String formatPriceString(
    String rawPrice, {
    String locale = defaultLocale,
    String? symbol,
  }) {
    final parsed = double.tryParse(rawPrice.trim());
    if (parsed == null) {
      final currencySymbol =
          symbol ?? (locale == 'ar' ? defaultCurrencySymbol : 'YER');
      return '$rawPrice $currencySymbol';
    }
    return formatCurrency(parsed, locale: locale, symbol: symbol);
  }

  static String formatDiscount(
    double percentage, {
    String locale = defaultLocale,
  }) {
    final rounded = percentage.round();
    return '${formatNumber(rounded, locale: locale)}%';
  }

  static String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 10) {
      return '${phoneNumber.substring(0, 3)} ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '${phoneNumber.substring(0, 4)} ${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}';
    }
    return phoneNumber;
  }

  static String internationalFormatPhoneNumber(String phoneNumber) {
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 3) return phoneNumber;

    final countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    int i = 0;
    while (i < digitsOnly.length) {
      int groupLength = 2;
      if (i == 0 && countryCode == '+1') {
        groupLength = 3;
      }

      int end = i + groupLength;
      if (end > digitsOnly.length) end = digitsOnly.length;
      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }
      i = end;
    }

    return formattedNumber.toString();
  }
}
