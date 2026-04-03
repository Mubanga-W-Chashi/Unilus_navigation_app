import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/trust_highlight.dart';
import 'trust_chip.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.badgeText,
    required this.headline,
    required this.description,
    required this.highlights,
  });

  final String badgeText;
  final String headline;
  final String description;
  final List<TrustHighlight> highlights;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.74),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.86),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.favorite_rounded,
                size: 18,
                color: AppColors.clay,
              ),
              const SizedBox(width: 8),
              Text(
                badgeText,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(headline, style: theme.textTheme.displaySmall),
        const SizedBox(height: 14),
        Text(description, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: highlights
              .map(
                (highlight) =>
                    TrustChip(icon: highlight.icon, label: highlight.label),
              )
              .toList(),
        ),
      ],
    );
  }
}
