import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class GetAppPrompt extends StatelessWidget {
  const GetAppPrompt({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: Colors.white,
      foregroundColor: AppColors.ink,
      elevation: 2,
      icon: const Icon(Icons.download_rounded),
      label: const Text(
        'Get app',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
