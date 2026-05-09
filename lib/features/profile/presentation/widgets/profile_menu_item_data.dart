import 'package:flutter/material.dart';

class ProfileMenuItemData {
  final String title;
  final String iconPath;

  final VoidCallback? onTap;

  const ProfileMenuItemData(
    this.title,
    this.iconPath, {
    this.onTap,
  });
}
