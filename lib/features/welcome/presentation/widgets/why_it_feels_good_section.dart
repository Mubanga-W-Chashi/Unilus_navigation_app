import 'package:flutter/material.dart';

import '../models/feature_highlight.dart';
import 'feature_card.dart';

class WhyItFeelsGoodSection extends StatelessWidget {
  const WhyItFeelsGoodSection({super.key, required this.features});

  final List<FeatureHighlight> features;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < features.length; index++) ...[
          FeatureCard(
            icon: features[index].icon,
            title: features[index].title,
            body: features[index].body,
          ),
          if (index < features.length - 1) const SizedBox(height: 14),
        ],
      ],
    );
  }
}
