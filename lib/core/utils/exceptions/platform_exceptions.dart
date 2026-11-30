/// Exception class for handling various platform-related errors.
class TPlatformException implements Exception {
  final String code;

  TPlatformException(this.code);

  String get message {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'بيانات الدخول غير صحيحة. يرجى مراجعة معلوماتك والمحاولة مجدداً.';
      case 'too-many-requests':
        return 'تم إرسال طلبات كثيرة جداً. يرجى المحاولة لاحقاً.';
      case 'invalid-argument':
        return 'تم تمرير قيمة غير صالحة لعملية المصادقة.';
      case 'invalid-password':
        return 'كلمة المرور غير صحيحة. يرجى المحاولة مجدداً.';
      case 'invalid-phone-number':
        return 'رقم الجوال المدخل غير صالح.';
      case 'operation-not-allowed':
        return 'هذه العملية غير مسموحة. يرجى التواصل مع الدعم.';
      case 'session-expired':
        return 'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مجدداً.';
      case 'uid-already-exists':
        return 'معرّف المستخدم مستخدم بالفعل لحساب آخر.';
      case 'sign_in_failed':
        return 'فشل تسجيل الدخول. يرجى المحاولة مرة أخرى.';
      case 'network-request-failed':
        return 'فشل الاتصال بالشبكة. يرجى التحقق من اتصالك بالإنترنت.';
      case 'internal-error':
        return 'حدث خطأ داخلي. يرجى المحاولة لاحقاً.';
      case 'invalid-verification-code':
        return 'رمز التحقق غير صالح. يرجى إدخال رمز صحيح.';
      case 'invalid-verification-id':
        return 'معرّف التحقق غير صالح. يرجى طلب رمز تحقق جديد.';
      case 'quota-exceeded':
        return 'تم تجاوز الحد المسموح. يرجى المحاولة لاحقاً.';
      default:
        return 'حدث خطأ غير متوقع في النظام. يرجى المحاولة مرة أخرى.';
    }
  }
}
