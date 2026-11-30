import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/core/utils/validators/validation.dart';
import 'package:t_store/features/auth/data/models/user_model.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseService supabaseService;

  AuthRepositoryImpl({required this.supabaseService});

  @override
  Future<Either<String, UserEntity?>> getCurrentUser() async {
    try {
      final user = supabaseService.currentUser;
      if (user == null) {
        return const Right(null);
      }

      // Get profile data
      final profileData = await supabaseService.client
          .from(SupabaseTables.profiles)
          .select()
          .eq('id', user.id)
          .maybeSingle();

      if (profileData != null) {
        final parsed = UserModel.fromJson(profileData);
        if (parsed.isBlocked) {
          await supabaseService.signOut();
          final reason = parsed.blockedReason;
          return Left(
            reason != null && reason.isNotEmpty
                ? 'تم حظر حسابك: $reason'
                : 'تم حظر حسابك من قبل الإدارة',
          );
        }
        return Right(parsed);
      }

      // Return basic user info if no profile exists
      return Right(
        UserEntity(
          id: user.id,
          email: user.email ?? '',
          fullName: user.userMetadata?['full_name'] as String?,
          phone: user.phone ?? user.userMetadata?['phone'] as String?,
        ),
      );
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, UserEntity>> signIn({
    String? phone,
    String? email,
    required String password,
  }) async {
    try {
      final normalizedPhone = (phone != null && phone.trim().isNotEmpty)
          ? TValidator.normalizePhoneNumber(phone)
          : null;
      final normalizedEmail = (email != null && email.trim().isNotEmpty)
          ? email.trim()
          : null;

      if (normalizedPhone == null && normalizedEmail == null) {
        return const Left('رقم الجوال مطلوب.');
      }

      late final AuthResponse response;
      if (normalizedPhone != null) {
        final resolvedEmail = await supabaseService.resolveEmailByPhone(
          normalizedPhone,
        );
        if (resolvedEmail != null) {
          response = await supabaseService.signIn(
            email: resolvedEmail,
            password: password,
          );
        } else {
          response = await supabaseService.signIn(
            phone: normalizedPhone,
            password: password,
          );
        }
      } else {
        response = await supabaseService.signIn(
          email: normalizedEmail,
          password: password,
        );
      }

      if (response.user == null) {
        return const Left('فشل تسجيل الدخول');
      }

      // Get profile
      final profileData = await supabaseService.client
          .from(SupabaseTables.profiles)
          .select()
          .eq('id', response.user!.id)
          .maybeSingle();

      if (profileData != null) {
        final parsed = UserModel.fromJson(profileData);
        if (parsed.isBlocked) {
          await supabaseService.signOut();
          final reason = parsed.blockedReason;
          return Left(
            reason != null && reason.isNotEmpty
                ? 'تم حظر حسابك: $reason'
                : 'تم حظر حسابك من قبل الإدارة',
          );
        }
        return Right(parsed);
      }

      return Right(
        UserEntity(
          id: response.user!.id,
          email: response.user!.email ?? normalizedEmail ?? '',
          phone: response.user!.phone ?? normalizedPhone,
        ),
      );
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, UserEntity>> signUp({
    String? email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    try {
      final normalizedPhone = (phone != null && phone.trim().isNotEmpty)
          ? TValidator.normalizePhoneNumber(phone)
          : null;
      final normalizedEmail = (email != null && email.trim().isNotEmpty)
          ? email.trim()
          : null;

      if (normalizedPhone == null && normalizedEmail == null) {
        return const Left('رقم الجوال مطلوب.');
      }

      final response = await supabaseService.signUp(
        email: normalizedEmail,
        phone: normalizedPhone,
        password: password,
        data: {
          'full_name': fullName,
          if (normalizedPhone != null) 'phone': normalizedPhone,
        },
      );

      if (response.user == null) {
        return const Left('فشل إنشاء الحساب');
      }

      return Right(
        UserEntity(
          id: response.user!.id,
          email: response.user!.email ?? normalizedEmail ?? '',
          fullName: fullName,
          phone: response.user!.phone ?? normalizedPhone,
        ),
      );
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, bool>> signInWithGoogle() async {
    try {
      final success = await supabaseService.signInWithGoogle();
      return Right(success);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, bool>> signInWithFacebook() async {
    try {
      final success = await supabaseService.signInWithFacebook();
      return Right(success);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, bool>> signInWithApple() async {
    try {
      final success = await supabaseService.signInWithApple();
      return Right(success);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> signOut() async {
    try {
      await supabaseService.signOut();
      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> resetPassword(String email) async {
    try {
      await supabaseService.resetPassword(email);
      return const Right(null);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> updatePassword(String newPassword) async {
    try {
      await supabaseService.updatePassword(newPassword);
      return const Right(null);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> resendConfirmation(String email) async {
    try {
      await supabaseService.resendConfirmation(email);
      return const Right(null);
    } on AuthException catch (e) {
      return Left(_getAuthErrorMessage(e.message));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  bool get isLoggedIn => supabaseService.isLoggedIn;

  @override
  Stream<UserEntity?> get authStateChanges {
    return supabaseService.authStateChanges.asyncMap((state) async {
      if (state.session?.user == null) {
        return null;
      }

      final user = state.session!.user;

      // Get profile
      final profileData = await supabaseService.client
          .from(SupabaseTables.profiles)
          .select()
          .eq('id', user.id)
          .maybeSingle();

      if (profileData != null) {
        final parsed = UserModel.fromJson(profileData);
        if (parsed.isBlocked) {
          await supabaseService.signOut();
          return null;
        }
        return parsed;
      }

      return UserEntity(
        id: user.id,
        email: user.email ?? '',
        fullName: user.userMetadata?['full_name'] as String?,
        phone: user.phone ?? user.userMetadata?['phone'] as String?,
      );
    });
  }

  String _getAuthErrorMessage(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('invalid login credentials')) {
      return 'رقم الجوال أو كلمة المرور غير صحيحة';
    }
    if (lowerMessage.contains('phone not confirmed')) {
      return 'يرجى تأكيد رقم الجوال أولاً';
    }
    if (lowerMessage.contains('email not confirmed')) {
      return 'يرجى تأكيد بريدك الإلكتروني أولاً';
    }
    if (lowerMessage.contains('user already registered')) {
      return 'هذا الحساب مسجل بالفعل';
    }
    if (lowerMessage.contains('phone')) {
      return 'يرجى إدخال رقم جوال صحيح';
    }
    if (lowerMessage.contains('password')) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    if (lowerMessage.contains('email')) {
      return 'يرجى إدخال بريد إلكتروني صحيح';
    }
    if (lowerMessage.contains('rate limit')) {
      return 'تم تجاوز عدد المحاولات المسموحة. يرجى المحاولة لاحقاً';
    }

    return message;
  }
}
