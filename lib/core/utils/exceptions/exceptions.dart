/// Exception class for handling various errors (localized in Arabic).
class TExceptions implements Exception {
  final String message;

  const TExceptions([
    this.message = 'حدث خطأ غير متوقع. يرجى المحاولة مرة أخرى.',
  ]);

  factory TExceptions.fromCode(String code) {
    switch (code) {
      case 'email-already-in-use':
      case 'user_already_exists':
        return const TExceptions(
          'البريد الإلكتروني مسجل بالفعل. يرجى استخدام بريد إلكتروني آخر.',
        );
      case 'invalid-email':
      case 'invalid_email':
        return const TExceptions(
          'البريد الإلكتروني المدخل غير صالح. يرجى إدخال بريد إلكتروني صحيح.',
        );
      case 'weak-password':
      case 'weak_password':
        return const TExceptions(
          'كلمة المرور ضعيفة جداً. يرجى اختيار كلمة مرور أقوى.',
        );
      case 'user-disabled':
      case 'user_banned':
        return const TExceptions(
          'تم تعطيل هذا الحساب. يرجى التواصل مع الدعم الفني.',
        );
      case 'user-not-found':
      case 'user_not_found':
        return const TExceptions(
          'بيانات الدخول غير صحيحة. لم يتم العثور على المستخدم.',
        );
      case 'wrong-password':
      case 'invalid_credentials':
      case 'INVALID_LOGIN_CREDENTIALS':
        return const TExceptions(
          'البريد الإلكتروني أو كلمة المرور غير صحيحة. يرجى التحقق والمحاولة مجدداً.',
        );
      case 'too-many-requests':
      case 'over_request_rate_limit':
        return const TExceptions(
          'تم تجاوز عدد المحاولات المسموحة. يرجى المحاولة لاحقاً.',
        );
      case 'invalid-argument':
        return const TExceptions('تم تمرير بيانات غير صالحة لعملية المصادقة.');
      case 'invalid-password':
        return const TExceptions(
          'كلمة المرور غير صحيحة. يرجى المحاولة مجدداً.',
        );
      case 'invalid-phone-number':
        return const TExceptions('رقم الجوال المدخل غير صالح.');
      case 'operation-not-allowed':
        return const TExceptions(
          'هذه العملية غير مسموحة حالياً. يرجى التواصل مع الدعم.',
        );
      case 'session-expired':
      case 'session_expired':
        return const TExceptions(
          'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مجدداً.',
        );
      case 'uid-already-exists':
        return const TExceptions('معرّف المستخدم مستخدم بالفعل لحساب آخر.');
      case 'sign_in_failed':
        return const TExceptions('فشل تسجيل الدخول. يرجى المحاولة مرة أخرى.');
      case 'network-request-failed':
        return const TExceptions(
          'فشل الاتصال بالشبكة. يرجى التحقق من اتصالك بالإنترنت.',
        );
      case 'internal-error':
        return const TExceptions('حدث خطأ داخلي. يرجى المحاولة لاحقاً.');
      case 'invalid-verification-code':
      case 'otp_expired':
        return const TExceptions(
          'رمز التحقق غير صالح أو منتهي الصلاحية. يرجى إدخال رمز صحيح.',
        );
      case 'invalid-verification-id':
        return const TExceptions(
          'معرّف التحقق غير صالح. يرجى طلب رمز تحقق جديد.',
        );
      case 'quota-exceeded':
        return const TExceptions(
          'تم تجاوز الحد المسموح. يرجى المحاولة لاحقاً.',
        );
      case 'email_not_confirmed':
        return const TExceptions(
          'يرجى تأكيد بريدك الإلكتروني قبل تسجيل الدخول.',
        );
      case 'phone_not_confirmed':
        return const TExceptions('يرجى تأكيد رقم جوالك قبل تسجيل الدخول.');
      case 'signup_disabled':
        return const TExceptions(
          'التسجيل غير متاح حالياً. يرجى المحاولة لاحقاً.',
        );
      case 'email_provider_disabled':
        return const TExceptions(
          'تسجيل الدخول بالبريد الإلكتروني غير متاح حالياً.',
        );
      case 'sms_send_failed':
        return const TExceptions(
          'فشل إرسال الرسالة النصية. يرجى المحاولة لاحقاً.',
        );
      default:
        return const TExceptions();
    }
  }

  factory TExceptions.fromApi(Map<String, dynamic> map) {
    if (map.containsKey('message')) {
      return TExceptions(map['message'].toString());
    }
    if (map.containsKey('error')) {
      return TExceptions(map['error'].toString());
    }
    if (map.containsKey('error_description')) {
      return TExceptions(map['error_description'].toString());
    }
    return const TExceptions();
  }
}
