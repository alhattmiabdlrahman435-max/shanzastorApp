import 'package:flutter/material.dart';
import 'package:t_store/l10n/app_localizations.dart';

class TValidator {
  static String? validateConfirmPassword(
    String? value,
    TextEditingController passwordController, {
    AppLocalizations? l10n,
  }) {
    if (value != passwordController.text) {
      return l10n?.passwordsDoNotMatch ?? 'كلمتا المرور غير متطابقتين.';
    }
    return null;
  }

  static String? validateEmail(String? value, {AppLocalizations? l10n}) {
    if (value == null || value.isEmpty) {
      return l10n?.emailRequired ?? 'البريد الإلكتروني مطلوب.';
    }

    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return l10n?.invalidEmail ?? 'يرجى إدخال بريد إلكتروني صحيح.';
    }

    return null;
  }

  static String? validatePassword(String? value, {AppLocalizations? l10n}) {
    if (value == null || value.isEmpty) {
      return l10n?.passwordRequired ?? 'كلمة المرور مطلوبة.';
    }

    if (value.length < 6) {
      return l10n?.passwordMinLength ??
          'يجب أن تكون كلمة المرور 6 أحرف على الأقل.';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return l10n?.passwordUppercase ??
          'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل.';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return l10n?.passwordNumber ??
          'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل.';
    }

    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return l10n?.passwordSpecialChar ??
          'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل.';
    }

    return null;
  }

  /// Normalizes Arabic/Persian numerals and strips formatting characters
  /// (spaces, hyphens, parentheses) while keeping a leading `+`.
  static String normalizePhoneNumber(String value) {
    const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
    const easternArabicIndic = '۰۱۲۳۴۵۶۷۸۹';
    final buffer = StringBuffer();

    for (final rune in value.trim().runes) {
      final char = String.fromCharCode(rune);
      final arIndex = arabicIndic.indexOf(char);
      if (arIndex != -1) {
        buffer.write(arIndex);
        continue;
      }
      final faIndex = easternArabicIndic.indexOf(char);
      if (faIndex != -1) {
        buffer.write(faIndex);
        continue;
      }
      if (char == ' ' || char == '-' || char == '(' || char == ')') {
        continue;
      }
      buffer.write(char);
    }

    return buffer.toString();
  }

  static String? validatePhoneNumber(String? value, {AppLocalizations? l10n}) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.phoneRequired ?? 'رقم الجوال مطلوب.';
    }

    final normalized = normalizePhoneNumber(value);
    final phoneRegExp = RegExp(r'^\+?\d{9,15}$');

    if (!phoneRegExp.hasMatch(normalized)) {
      return l10n?.invalidPhone ??
          'صيغة رقم الجوال غير صحيحة (أدخل 9 إلى 15 رقماً).';
    }

    return null;
  }

  static String? validateRequired(
    String? value, {
    String? message,
    AppLocalizations? l10n,
  }) {
    if (value == null || value.trim().isEmpty) {
      return message ?? l10n?.fieldRequired ?? 'هذا الحقل مطلوب.';
    }
    return null;
  }
}
