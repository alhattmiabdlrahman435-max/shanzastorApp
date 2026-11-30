import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/features/personalization/data/models/address_model.dart';
import 'package:t_store/features/personalization/domain/entities/address_entity.dart';
import 'package:t_store/features/personalization/domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  final SupabaseService supabaseService;

  AddressRepositoryImpl({required this.supabaseService});

  String get _userId => supabaseService.currentUser?.id ?? '';

  @override
  Future<Either<String, List<AddressEntity>>> getAddresses() async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      final response = await supabaseService.client
          .from(SupabaseTables.addresses)
          .select()
          .eq(SupabaseColumns.userId, _userId)
          .order(SupabaseColumns.isDefault, ascending: false)
          .order(SupabaseColumns.createdAt, ascending: false);

      final addresses = (response as List)
          .map((json) => AddressModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(addresses);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, AddressEntity>> getAddressById(String id) async {
    try {
      final response = await supabaseService.client
          .from(SupabaseTables.addresses)
          .select()
          .eq(SupabaseColumns.id, id)
          .single();

      return Right(AddressModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, AddressEntity>> addAddress({
    required String fullName,
    required String phone,
    required String addressLine1,
    String? addressLine2,
    required String city,
    String? state,
    String? postalCode,
    required String country,
    bool isDefault = false,
    double? latitude,
    double? longitude,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      if (isDefault) {
        await supabaseService.client
            .from(SupabaseTables.addresses)
            .update({SupabaseColumns.isDefault: false})
            .eq(SupabaseColumns.userId, _userId);
      }

      final response = await supabaseService.client
          .from(SupabaseTables.addresses)
          .insert({
            SupabaseColumns.userId: _userId,
            SupabaseColumns.fullName: fullName,
            SupabaseColumns.phone: phone,
            SupabaseColumns.addressLine1: addressLine1,
            SupabaseColumns.addressLine2: addressLine2,
            SupabaseColumns.city: city,
            SupabaseColumns.state: state,
            SupabaseColumns.postalCode: postalCode,
            SupabaseColumns.country: country,
            SupabaseColumns.isDefault: isDefault,
            if (latitude != null) SupabaseColumns.latitude: latitude,
            if (longitude != null) SupabaseColumns.longitude: longitude,
          })
          .select()
          .single();

      return Right(AddressModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, AddressEntity>> updateAddress({
    required String id,
    required String fullName,
    required String phone,
    required String addressLine1,
    String? addressLine2,
    required String city,
    String? state,
    String? postalCode,
    required String country,
    bool isDefault = false,
    double? latitude,
    double? longitude,
  }) async {
    try {
      if (isDefault) {
        await supabaseService.client
            .from(SupabaseTables.addresses)
            .update({SupabaseColumns.isDefault: false})
            .eq(SupabaseColumns.userId, _userId);
      }

      final response = await supabaseService.client
          .from(SupabaseTables.addresses)
          .update({
            SupabaseColumns.fullName: fullName,
            SupabaseColumns.phone: phone,
            SupabaseColumns.addressLine1: addressLine1,
            SupabaseColumns.addressLine2: addressLine2,
            SupabaseColumns.city: city,
            SupabaseColumns.state: state,
            SupabaseColumns.postalCode: postalCode,
            SupabaseColumns.country: country,
            SupabaseColumns.isDefault: isDefault,
            if (latitude != null) SupabaseColumns.latitude: latitude,
            if (longitude != null) SupabaseColumns.longitude: longitude,
          })
          .eq(SupabaseColumns.id, id)
          .select()
          .single();

      return Right(AddressModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> deleteAddress(String id) async {
    try {
      await supabaseService.client
          .from(SupabaseTables.addresses)
          .delete()
          .eq(SupabaseColumns.id, id)
          .eq(SupabaseColumns.userId, _userId);

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> setDefaultAddress(String id) async {
    try {
      await supabaseService.client
          .from(SupabaseTables.addresses)
          .update({SupabaseColumns.isDefault: false})
          .eq(SupabaseColumns.userId, _userId);

      await supabaseService.client
          .from(SupabaseTables.addresses)
          .update({SupabaseColumns.isDefault: true})
          .eq(SupabaseColumns.id, id);

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }
}
