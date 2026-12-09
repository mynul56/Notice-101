import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_101/core/router/app_router.dart';

/// Clean white animated splash screen with a centered iOS bell badge,
/// unclipped Notice 101 wordmark, and upward pill-curtain transition.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _textFade;
  late final Animation<double> _wipeProgress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.30, curve: Curves.easeOutBack),
    );

    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.14, 0.40, curve: Curves.easeOutCubic),
    );

    _wipeProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 1.0, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        context.go(AppRoutes.notices);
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
    const primaryCyan = Color(0xFF0891B2);
    const deepCyan = Color(0xFF0E7490);
    const iceTint = Color(0xFFE6F6FA);
    const slateInk = Color(0xFF0F2530);
    const mutedSlate = Color(0xFF5A707C);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final wipe = _wipeProgress.value;
            final riseT = (wipe / 0.55).clamp(0.0, 1.0);
            final expandT = ((wipe - 0.55) / 0.45).clamp(0.0, 1.0);

            final pillWidth = lerpDouble(
              112.0,
              size.width,
              Curves.easeInOut.transform(expandT),
            )!;
            final pillHeight = lerpDouble(
              136.0,
              size.height,
              Curves.easeOutCubic.transform(riseT),
            )!;
            final pillRadius = lerpDouble(999.0, 0.0, expandT)!;
            final pillBottom = lerpDouble(-116.0, 0.0, riseT)!;

            return Stack(
              alignment: Alignment.center,
              children: [
                // Subtle soft cyan halo on white background.
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.06),
                          radius: 0.72,
                          colors: <Color>[
                            iceTint.withValues(alpha: 0.85),
                            Colors.white,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Centered icon badge + unclipped Notice 101 wordmark.
                Center(
                  child: Opacity(
                    opacity: (1.0 - riseT * 1.45).clamp(0.0, 1.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScaleTransition(
                          scale: Tween<double>(
                            begin: 0.72,
                            end: 1.0,
                          ).animate(_logoScale),
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: <Color>[primaryCyan, deepCyan],
                              ),
                              borderRadius: BorderRadius.circular(26),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: primaryCyan.withValues(alpha: 0.28),
                                  blurRadius: 28,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Icon(
                                CupertinoIcons.bell_fill,
                                size: 36,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        FadeTransition(
                          opacity: _textFade,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.25),
                              end: Offset.zero,
                            ).animate(_textFade),
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Notice 101',
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans',
                                    fontSize: 28,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.6,
                                    color: slateInk,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'STUDENT NOTICE BOARD',
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 2.6,
                                    color: mutedSlate,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Upward pill-curtain wipe into NoticesScreen.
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
                            primaryCyan,
                            iceTint,
                            Color(0xFFF5FAFC),
                          ],
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: primaryCyan.withValues(alpha: 0.22),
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
                              width: 72,
                              height: 72,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                CupertinoIcons.arrow_up,
                                size: 28,
                                color: primaryCyan,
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
