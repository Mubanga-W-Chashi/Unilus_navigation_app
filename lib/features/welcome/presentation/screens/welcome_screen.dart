import 'package:flutter/material.dart';

import '../viewmodels/welcome_view_model.dart';
import '../widgets/action_section.dart';
import '../widgets/campus_backdrop.dart';
import '../widgets/hero_section.dart';
import '../widgets/journey_preview_card.dart';
import '../widgets/staggered_fade_slide.dart';
import '../widgets/why_it_feels_good_section.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({
    super.key,
    required this.onPrimaryPressed,
    required this.onSecondaryPressed,
  });

  final VoidCallback onPrimaryPressed;
  final VoidCallback onSecondaryPressed;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  final WelcomeViewModel _viewModel = const WelcomeViewModel();

  late final AnimationController _controller;
  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final Animation<double> _contentFade;
  late final Animation<Offset> _contentSlide;
  late final Animation<double> _actionsFade;
  late final Animation<Offset> _actionsSlide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _heroFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.34, curve: Curves.easeOutCubic),
    );
    _heroSlide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.38, curve: Curves.easeOutCubic),
          ),
        );

    _contentFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.62, curve: Curves.easeOutCubic),
    );
    _contentSlide =
        Tween<Offset>(begin: const Offset(0, 0.10), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.22, 0.66, curve: Curves.easeOutCubic),
          ),
        );

    _actionsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.48, 1.0, curve: Curves.easeOutCubic),
    );
    _actionsSlide =
        Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.52, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CampusBackdrop(),
          SafeArea(
            child: CustomScrollView(
              key: const PageStorageKey<String>('welcome-scroll'),
              physics: const ClampingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StaggeredFadeSlide(
                              opacity: _heroFade,
                              position: _heroSlide,
                              child: HeroSection(
                                badgeText: _viewModel.badgeText,
                                headline: _viewModel.headline,
                                description: _viewModel.description,
                                highlights: _viewModel.trustHighlights,
                              ),
                            ),
                            const SizedBox(height: 24),
                            StaggeredFadeSlide(
                              opacity: _contentFade,
                              position: _contentSlide,
                              child: JourneyPreviewCard(
                                heading: _viewModel.routeHeading,
                                stops: _viewModel.journeyStops,
                              ),
                            ),
                            const SizedBox(height: 20),
                            StaggeredFadeSlide(
                              opacity: _contentFade,
                              position: _contentSlide,
                              child: WhyItFeelsGoodSection(
                                features: _viewModel.featureHighlights,
                              ),
                            ),
                            const SizedBox(height: 26),
                            StaggeredFadeSlide(
                              opacity: _actionsFade,
                              position: _actionsSlide,
                              child: ActionSection(
                                primaryLabel: _viewModel.primaryActionLabel,
                                secondaryLabel: _viewModel.secondaryActionLabel,
                                supportingText: _viewModel.confidenceMessage,
                                onPrimaryPressed: widget.onPrimaryPressed,
                                onSecondaryPressed: widget.onSecondaryPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
