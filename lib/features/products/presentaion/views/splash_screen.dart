import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:session_17_10/features/auth/presentaion/views/login_view.dart';

abstract final class _C {
  static const primary = Color(0xff536DFE);
  static const primaryDark = Color(0xff3949D8);
  static const accent = Color(0xffFFB74D);
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  /// Minimum time the splash stays on screen.
  static const _minDuration = Duration(milliseconds: 2400);

  /// Plays once: logo -> badge -> text -> footer.
  late final AnimationController _intro;

  /// Repeats forever: floating icons + loading dots.
  late final AnimationController _loop;

  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _badgeScale;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _footerFade;

  bool _started = false;

  @override
  void initState() {
    super.initState();

    _intro = AnimationController(vsync: this, duration: _minDuration);
    _loop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    Animation<double> interval(double begin, double end, Curve curve) =>
        CurvedAnimation(
          parent: _intro,
          curve: Interval(begin, end, curve: curve),
        );

    _logoFade = interval(0.0, 0.25, Curves.easeOut);
    _logoScale = Tween(
      begin: 0.5,
      end: 1.0,
    ).animate(interval(0.0, 0.5, Curves.elasticOut));
    _badgeScale = interval(0.4, 0.65, Curves.easeOutBack);
    _textFade = interval(0.45, 0.8, Curves.easeOut);
    _textSlide = Tween(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(interval(0.45, 0.8, Curves.easeOutCubic));
    _footerFade = interval(0.7, 1.0, Curves.easeOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // MediaQuery is not safe in initState, so we start here (only once).
    if (_started) return;
    _started = true;
    _bootstrap(reduceMotion: MediaQuery.of(context).disableAnimations);
  }

  /// Runs the intro animation AND startup work in parallel,
  /// then navigates when both are done.
  Future<void> _bootstrap({required bool reduceMotion}) async {
    try {
      if (reduceMotion) {
        _intro.value = 1;
      } else {
        _loop.repeat();
      }

      final Future<void> introDone = reduceMotion
          ? Future<void>.delayed(const Duration(milliseconds: 600))
          : _intro.forward().orCancel;

      // Dart 3 record `.wait` -> waits for both futures, keeps their types.
      final (_, nextPage) = await (introDone, _resolveStartPage()).wait;

      if (!mounted) return;
      _goTo(nextPage);
    } on TickerCanceled {
      // Screen was disposed while animating. Nothing to do.
    }
  }

  /// Decide where the user goes next. Add your real startup logic here.
  Future<Widget> _resolveStartPage() async {
    try {
      // await Hive.initFlutter();
      // final box = await Hive.openBox('settings');
      // final token = box.get('token');
      // if (token != null) return const HomeView();
      return const LoginView();
    } catch (_) {
      return const LoginView(); // never leave the user stuck on splash
    }
  }

  void _goTo(Widget page) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light, // white status bar icons
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_C.primary, _C.primaryDark],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _FloatingIcons(loop: _loop, intro: _intro),
              SafeArea(
                child: Column(
                  children: [
                    const Spacer(flex: 5),
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: _Logo(badgeScale: _badgeScale),
                      ),
                    ),
                    const SizedBox(height: 36),
                    FadeTransition(
                      opacity: _textFade,
                      child: SlideTransition(
                        position: _textSlide,
                        child: const _Brand(),
                      ),
                    ),
                    const Spacer(flex: 5),
                    FadeTransition(
                      opacity: _footerFade,
                      child: _PulseDots(animation: _loop),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── Logo ─────────────────────────

class _Logo extends StatelessWidget {
  const _Logo({required this.badgeScale});

  final Animation<double> badgeScale;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(38),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 40,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: const Icon(
            Icons.shopping_bag_rounded,
            size: 64,
            color: _C.primary,
          ),
        ),
        Positioned(
          top: -10,
          right: -10,
          child: ScaleTransition(
            scale: badgeScale,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _C.accent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: const Icon(
                Icons.local_offer_rounded,
                size: 20,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ───────────────────────── Brand text ─────────────────────────

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'ShopLite',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Little finds. Big happiness.',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xCCFFFFFF), // white 80%
          ),
        ),
      ],
    );
  }
}

// ───────────────────────── Floating background icons ─────────────────────────

class _Floater {
  const _Floater(this.icon, this.alignment, this.size, this.phase);

  final IconData icon;
  final Alignment alignment;
  final double size;
  final double phase; // 0..1 so icons do not move in sync
}

class _FloatingIcons extends StatelessWidget {
  const _FloatingIcons({required this.loop, required this.intro});

  final Animation<double> loop;
  final Animation<double> intro;

  static const _items = [
    _Floater(Icons.local_offer_outlined, Alignment(-0.8, -0.7), 34, 0.0),
    _Floater(Icons.shopping_cart_outlined, Alignment(0.85, -0.45), 42, 0.3),
    _Floater(Icons.favorite_border_rounded, Alignment(-0.85, 0.35), 30, 0.6),
    _Floater(Icons.card_giftcard_rounded, Alignment(0.8, 0.6), 38, 0.85),
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: Listenable.merge([loop, intro]),
        builder: (_, __) {
          return Stack(
            children: [
              for (final item in _items)
                Align(
                  alignment: item.alignment,
                  child: Transform.translate(
                    offset: Offset(
                      0,
                      math.sin((loop.value + item.phase) * 2 * math.pi) * 8,
                    ),
                    child: Opacity(
                      opacity: 0.16 * intro.value,
                      child: Icon(
                        item.icon,
                        size: item.size,
                        color: Colors.white,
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

// ───────────────────────── Loading dots ─────────────────────────

class _PulseDots extends StatelessWidget {
  const _PulseDots({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // each dot is shifted in time -> wave effect
            final t = (animation.value * 2 * math.pi) - (i * 0.8);
            final k = (math.sin(t) + 1) / 2; // 0..1
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 8 + 3 * k,
              height: 8 + 3 * k,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.4 + 0.6 * k),
              ),
            );
          }),
        );
      },
    );
  }
}
