import 'package:dartz/dartz.dart';
import 'package:t_store/core/usecases/usecase.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/domain/repositories/auth_repository.dart';

class SignInUsecase implements UseCase<UserEntity, SignInParams> {
  final AuthRepository repository;

  SignInUsecase(this.repository);

  @override
  Future<Either<String, UserEntity>> call(SignInParams params) async {
    return await repository.signIn(
      phone: params.phone,
      email: params.email,
      password: params.password,
    );
  }
}

class SignInParams {
  final String? phone;
  final String? email;
  final String password;

  SignInParams({this.phone, this.email, required this.password})
    : assert(
        (phone != null && phone.isNotEmpty) ||
            (email != null && email.isNotEmpty),
        'Either phone or email must be provided',
      );
}
