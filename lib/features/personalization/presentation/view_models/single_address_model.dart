import 'package:flutter/material.dart';

class SingleAddressModel {
  final String name;
  final String phoneNumber;
  final String address;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  SingleAddressModel({
    required this.name,
    required this.phoneNumber,
    required this.address,
    required this.isSelected,
    this.onTap,
    this.onDelete,
  });
}
