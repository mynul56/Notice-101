import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_101/core/router/app_router.dart';

/// Animated splash screen replicating the reference video's two-phase
/// reveal: centered brand mark followed by an upward pill-curtain wipe.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _wipeProgress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2100),
    );

    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.32, curve: Curves.easeOutBack),
    );

    _wipeProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.38, 1.0, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        context.go(AppRoutes.onboarding);
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    const splashAccent = Color(0xFF0891B2);
    const slateDark = Color(0xFF0F2530);

    return Scaffold(
      backgroundColor: splashAccent,
      body: SizedBox.expand(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final wipe = _wipeProgress.value;
            // Phase 2a (0.0 -> 0.55): tall vertical pill rises from bottom.
            // Phase 2b (0.55 -> 1.0): pill expands horizontally to fill screen.
            final riseT = (wipe / 0.55).clamp(0.0, 1.0);
            final expandT = ((wipe - 0.55) / 0.45).clamp(0.0, 1.0);

            final pillWidth = lerpDouble(
              116.0,
              size.width,
              Curves.easeInOut.transform(expandT),
            )!;
            final pillHeight = lerpDouble(
              140.0,
              size.height,
              Curves.easeOutCubic.transform(riseT),
            )!;
            final pillRadius = lerpDouble(999.0, 0.0, expandT)!;
            final pillBottom = lerpDouble(-120.0, 0.0, riseT)!;

            return Stack(
              alignment: Alignment.center,
              children: [
                // Phase 1: Centered geometric brand mark on warm canvas.
                Center(
                  child: Opacity(
                    opacity: (1.0 - riseT * 1.4).clamp(0.0, 1.0),
                    child: ScaleTransition(
                      scale: Tween<double>(
                        begin: 0.78,
                        end: 1.0,
                      ).animate(_logoScale),
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: slateDark,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Center(
                          child: Text(
                            'Notice 101',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontSize: 30,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: -1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Phase 2: Upward gradient pill curtain with circular arrow.
                if (wipe > 0.005)
                  Positioned(
                    bottom: pillBottom,
                    child: Container(
                      width: pillWidth,
                      height: pillHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(pillRadius),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: <Color>[
                            Color(0xFF0E7490),
                            Color(0xFF0F2530),
                            Color(0xFF091318),
                          ],
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 32,
                            offset: const Offset(0, -8),
                          ),
                        ],
                      ),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Opacity(
                            opacity: (1.0 - expandT * 1.8).clamp(0.0, 1.0),
                            child: Container(
                              width: 76,
                              height: 76,
                              decoration: const BoxDecoration(
                                color: Color(0xFFE6F6FA),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                CupertinoIcons.arrow_up,
                                size: 30,
                                color: slateDark,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
