import 'package:flutter/material.dart';

class PlatformAccessOption {
  const PlatformAccessOption({
    required this.icon,
    required this.title,
    required this.body,
    required this.isPrimary,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool isPrimary;
}
