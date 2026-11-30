import 'package:flutter/material.dart';

class SectionHeadingModel {
  final Color? textColor;
  final bool showActionButton;
  final String title;
  final String? actionButtonTitle;
  final Function()? actionButtonOnPressed;

  SectionHeadingModel({
    this.textColor,
    this.showActionButton = true,
    required this.title,
    this.actionButtonTitle,
    this.actionButtonOnPressed,
  });
}
