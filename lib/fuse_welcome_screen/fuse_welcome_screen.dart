import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'fuse_features_carousel.dart';
import 'fuse_login_button.dart';

class FuseWelcomeScreen extends StatefulWidget {
  const FuseWelcomeScreen({super.key});

  @override
  State<FuseWelcomeScreen> createState() => _FuseWelcomeScreenState();
}

class _FuseWelcomeScreenState extends State<FuseWelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: CustomMultiChildLayout(
          delegate: _LayoutDelegate(
            carouselFeatureHeight: FuseFeaturesCarousel.featureHeightFor(
              context,
            ),
          ),
          children: [
            LayoutId(
              id: FuseFeaturesCarousel,
              child: const FuseFeaturesCarousel(),
            ),
            LayoutId(id: _Gradient, child: const _Gradient()),
            LayoutId(id: _Body, child: const _Body()),
          ],
        ),
      ),
    );
  }
}

class _LayoutDelegate extends MultiChildLayoutDelegate {
  _LayoutDelegate({required this.carouselFeatureHeight});

  final double carouselFeatureHeight;

  @override
  void performLayout(Size size) {
    final bodySize = layoutChild(
      _Body,
      BoxConstraints.tightFor(width: size.width),
    );
    final bodyPosition = Offset(0, size.height - bodySize.height);

    positionChild(_Body, bodyPosition);

    const gradientTopPadding = 105.0;
    const gradientHorizontalPadding = 60.0;
    final gradientPreferredSize = Size(
      bodySize.width + gradientHorizontalPadding * 2,
      math.max(bodySize.height + gradientTopPadding, _Gradient.minSide),
    );

    layoutChild(_Gradient, BoxConstraints.tight(gradientPreferredSize));
    final gradientPosition = Offset(
      -gradientHorizontalPadding,
      bodyPosition.dy - gradientTopPadding,
    );

    positionChild(_Gradient, gradientPosition);

    final carouselSize = layoutChild(
      FuseFeaturesCarousel,
      BoxConstraints.tightFor(width: size.width),
    );
    final carouselPosition = Offset(
      0,
      gradientPosition.dy - carouselSize.height + carouselFeatureHeight,
    );

    positionChild(FuseFeaturesCarousel, carouselPosition);
  }

  @override
  bool shouldRelayout(_LayoutDelegate oldDelegate) => false;
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 12, left: 32, right: 32),
      child: Column(
        mainAxisSize: .min,
        mainAxisAlignment: .end,
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              spacing: 18,
              children: [
                Image.asset(
                  'assets/images/fuse_logo.png',
                  width: 42,
                  height: 42,
                  alignment: .centerLeft,
                ),
                const Text(
                  'Your money,\nupgraded',
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize: 30,
                    fontFamily: 'InterTight',
                    fontWeight: .w500,
                    height: 34 / 30,
                    letterSpacing: 0.50,
                  ),
                ),
                const Text(
                  'Save, earn and invest\nwith stablecoins and digital '
                  'assets.',
                  style: TextStyle(
                    color: Color(0x99FFFFFF),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: .w500,
                    height: 18 / 14,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          FuseLoginButton.primary(
            image: 'assets/images/apple.png',
            label: 'Continue with Apple',
            onPressed: () {},
          ),
          const SizedBox(height: 10),
          FuseLoginButton.secondary(
            image: 'assets/images/recover.png',
            label: 'Recover existing wallet',
            onPressed: () {},
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _Gradient extends StatelessWidget {
  const _Gradient();

  static const minSide = 580.0;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 31.6, sigmaY: 31.6),
      child: CustomPaint(painter: _GradientPainter()),
    );
  }
}

class _GradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = math.max(size.width, _Gradient.minSide) / size.height;
    final center = Offset(size.width / (2 * scaleX), size.height);
    final radius = size.height;

    final paint = Paint()
      ..shader = ui.Gradient.radial(
        center,
        radius,
        const [
          Color(0xFF0052FF),
          Color(0xFF00D7FF),
          Color(0xFF00D7FF),
          Color(0xFF0CC5FF),
          Color(0xFFC1E4FF),
          Color(0xFFFFFFFF),
        ],
        [0.447, 0.6, 0.733, 0.834, 0.899, 1],
        TileMode.clamp,
        Float64List.fromList([
          scaleX, 0.0, 0.0, 0.0, //
          0.0, 1.0, 0.0, 0.0, //
          0.0, 0.0, 1.0, 0.0, //
          0.0, 0.0, 0.0, 1.0, //
        ]),
      );

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(_GradientPainter oldDelegate) => false;
}
