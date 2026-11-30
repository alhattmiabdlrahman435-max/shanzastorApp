import 'package:flutter/material.dart';

class ProfileEntityTileModel {
  final String title;
  final String value;
  final void Function()? onTap;
  final IconData? trailing;
  const ProfileEntityTileModel({
    required this.value,
    required this.title,
    this.trailing,
    this.onTap,
  });
}
