import 'package:flutter/widgets.dart';
import 'package:t_store/l10n/app_localizations.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  String get localeCode => Localizations.localeOf(this).languageCode;
}
