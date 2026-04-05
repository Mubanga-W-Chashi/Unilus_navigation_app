import 'package:flutter/material.dart';

import '../../../../core/platform/app_platform_context.dart';
import '../viewmodels/welcome_view_model.dart';
import '../widgets/action_section.dart';
import '../widgets/campus_backdrop.dart';
import '../widgets/get_app_prompt.dart';
import '../widgets/hero_section.dart';
import '../widgets/journey_preview_card.dart';
import '../widgets/platform_access_card.dart';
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
  late final WelcomeViewModel _viewModel;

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
    _viewModel = WelcomeViewModel(platform: AppPlatformContext.current());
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
      floatingActionButton:
          _viewModel.showGetAppPrompt
              ? GetAppPrompt(onPressed: _showGetAppSheet)
              : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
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
                              child:
                                  _viewModel.showPlatformAccessCard
                                      ? PlatformAccessCard(
                                        title: _viewModel.platformAccessTitle,
                                        body: _viewModel.platformAccessBody,
                                        options: _viewModel.platformAccessOptions,
                                      )
                                      : const SizedBox.shrink(),
                            ),
                            if (_viewModel.showPlatformAccessCard)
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

  Future<void> _showGetAppSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: FractionallySizedBox(
            heightFactor: 0.88,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose how you want to use Unilus Navigator',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Android is planned as the flagship live-navigation build. '
                    'iOS is still in production, and the web app is the quickest way in for now.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  ..._viewModel.platformAccessOptions.map(
                    (option) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _AccessSheetTile(
                        icon: option.icon,
                        title: option.title,
                        body: option.body,
                        isPrimary: option.isPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onSecondaryPressed();
                      },
                      icon: const Icon(Icons.language_rounded),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text(
                          'Continue with web app',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AccessSheetTile extends StatelessWidget {
  const _AccessSheetTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.isPrimary,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isPrimary ? const Color(0xFFF7E2D4) : Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8DDCF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: isPrimary ? const Color(0xFFC67B53) : const Color(0xFF1F4D3D)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF122026),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
