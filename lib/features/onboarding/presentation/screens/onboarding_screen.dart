import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_101/core/router/app_router.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/onboarding/presentation/widgets/onboarding_illustrations.dart';

/// Story-style dark onboarding carousel replicating the reference video's
/// progress bar, floating visuals, bold uppercase copy, and pill CTA.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  static const int _slideCount = 4;

  late final AnimationController _storyController;
  late final AnimationController _floatController;
  int _currentSlide = 0;

  static const List<String> _titleKeys = <String>[
    'onboarding_slide1_title',
    'onboarding_slide2_title',
    'onboarding_slide3_title',
    'onboarding_slide4_title',
  ];

  @override
  void initState() {
    super.initState();
    _storyController =
        AnimationController(vsync: this, duration: const Duration(seconds: 4))
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed && mounted) {
              _nextSlide();
            }
          });

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _storyController.forward();
  }

  @override
  void dispose() {
    _storyController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  void _nextSlide() {
    if (_currentSlide < _slideCount - 1) {
      setState(() => _currentSlide++);
      _storyController
        ..reset()
        ..forward();
    } else {
      // Loop gently on the last slide or stay filled like the video.
      _storyController.value = 1.0;
    }
  }

  void _previousSlide() {
    if (_currentSlide > 0) {
      setState(() => _currentSlide--);
    }
    _storyController
      ..reset()
      ..forward();
  }

  void _enterNotices() {
    HapticFeedback.lightImpact();
    context.go(AppRoutes.notices);
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    const bgDark = Color(0xFF091318);
    const accentPill = Color(0xFF38BDF8);
    const trackBg = Color(0x33FFFFFF);

    return Scaffold(
      backgroundColor: bgDark,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) {
            final width = MediaQuery.sizeOf(context).width;
            if (details.localPosition.dx < width * 0.35) {
              _previousSlide();
            } else {
              _nextSlide();
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.lg,
              vertical: spacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top story progress bar
                AnimatedBuilder(
                  animation: _storyController,
                  builder: (context, _) {
                    return Row(
                      children: List<Widget>.generate(_slideCount, (index) {
                        final value = index < _currentSlide
                            ? 1.0
                            : index == _currentSlide
                            ? _storyController.value
                            : 0.0;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              end: index == _slideCount - 1 ? 0 : 6,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: value,
                                minHeight: 3.5,
                                backgroundColor: trackBg,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  accentPill,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),

                const Spacer(flex: 2),

                // Floating 3D-styled illustration
                Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: AnimatedBuilder(
                      key: ValueKey<int>(_currentSlide),
                      animation: _floatController,
                      builder: (context, _) {
                        return OnboardingIllustration(
                          slideIndex: _currentSlide,
                          floatValue: _floatController.value,
                        );
                      },
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // Bold uppercase headline
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  child: Text(
                    _titleKeys[_currentSlide].tr(),
                    key: ValueKey<String>(_titleKeys[_currentSlide]),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontFamilyFallback: <String>['NotoSansBengali'],
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                      letterSpacing: -0.4,
                      color: Color(0xFFF7F3EE),
                    ),
                  ),
                ),

                SizedBox(height: spacing.md),

                // Underlined skip link
                Center(
                  child: TextButton(
                    onPressed: _enterNotices,
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                    ),
                    child: Text(
                      'onboarding_skip'.tr(),
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontFamilyFallback: <String>['NotoSansBengali'],
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFA89A8E),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFFA89A8E),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: spacing.sm),

                // Full-width pill CTA button
                FilledButton(
                  onPressed: _enterNotices,
                  style: FilledButton.styleFrom(
                    backgroundColor: accentPill,
                    foregroundColor: bgDark,
                    minimumSize: const Size(double.infinity, 56),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'onboarding_get_started'.tr(),
                    style: const TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontFamilyFallback: <String>['NotoSansBengali'],
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(height: spacing.xs),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
