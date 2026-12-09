import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_101/core/router/app_router.dart';

/// Animated splash screen replicating the reference video's two-phase
/// reveal: solid brand canvas followed by an upward pill-curtain wipe.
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
      duration: const Duration(milliseconds: 1900),
    );

    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
    );

    _wipeProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 1.0, curve: Curves.easeInOutCubic),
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
    const splashAccent = Color(0xFFE3C9B4);
    const espressoDark = Color(0xFF120C08);

    return Scaffold(
      backgroundColor: splashAccent,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final wipe = _wipeProgress.value;
          final pillWidth =
              116.0 + (size.width - 116.0) * Curves.easeIn.transform(wipe);
          final pillHeight = size.height * (0.15 + 1.05 * wipe);
          final pillBottom = -pillHeight * (1.0 - wipe) + (wipe * 0);

          return Stack(
            alignment: Alignment.center,
            children: [
              // Phase 1: Centered geometric brand mark on warm champagne canvas.
              Opacity(
                opacity: (1.0 - wipe * 1.4).clamp(0.0, 1.0),
                child: ScaleTransition(
                  scale: Tween<double>(
                    begin: 0.78,
                    end: 1.0,
                  ).animate(_logoScale),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: espressoDark,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Center(
                          child: Text(
                            'N°',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              color: splashAccent,
                              letterSpacing: -1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Phase 2: Upward watercolor-gradient pill curtain with arrow.
              if (wipe > 0.01)
                Positioned(
                  bottom: pillBottom,
                  child: Container(
                    width: pillWidth,
                    height: pillHeight.clamp(120.0, size.height * 1.2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular((1.0 - wipe) * 999),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Color(0xFF8C664A),
                          Color(0xFF4A3224),
                          espressoDark,
                        ],
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.28),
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
                          opacity: (1.0 - wipe * 1.3).clamp(0.0, 1.0),
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: const BoxDecoration(
                              color: splashAccent,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_upward_rounded,
                              size: 28,
                              color: espressoDark,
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
    );
  }
}
