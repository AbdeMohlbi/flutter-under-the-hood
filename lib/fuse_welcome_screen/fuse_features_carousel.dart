// ignore_for_file: use_late_for_private_fields_and_variables, document_ignores

import 'package:flutter/widgets.dart';

class FuseFeaturesCarousel extends StatefulWidget {
  const FuseFeaturesCarousel({super.key});

  // Returns the height of the single feature item, considering the text
  // scaling options.
  static double featureHeightFor(BuildContext context) {
    return MediaQuery.textScalerOf(context).scale(54) + 16;
  }

  @override
  State<FuseFeaturesCarousel> createState() => _FuseFeaturesCarouselState();
}

class _FuseFeaturesCarouselState extends State<FuseFeaturesCarousel>
    with SingleTickerProviderStateMixin {
  final _features = [
    const _Feature(image: 'assets/images/save.png', label: 'Save'),
    const _Feature(image: 'assets/images/earn.png', label: 'Earn'),
    const _Feature(image: 'assets/images/spend.png', label: 'Spend'),
    const _Feature(image: 'assets/images/invest.png', label: 'Invest'),
    const _Feature(image: 'assets/images/pay.png', label: 'Pay'),
  ];

  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );

  late final Animation<Offset> _translation = Tween(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_controller);

  @override
  void initState() {
    super.initState();

    _controller
      ..addStatusListener(_statusListener)
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _statusListener(AnimationStatus status) async {
    if (status == AnimationStatus.completed) {
      await Future<void>.delayed(const Duration(milliseconds: 1000));

      if (!mounted) {
        return;
      }

      setState(() {
        final last = _features.removeLast();
        _features.insert(0, last);
      });
      _controller.forward(from: 0).ignore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ClipRect(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  SlideTransition(
                    position: _translation,
                    child: _FeatureItem(feature: _features[4]),
                  ),
                  SlideTransition(
                    position: _translation,
                    child: _FeatureItem(feature: _features[0]),
                  ),
                  SlideTransition(
                    position: _translation,
                    child: _FeatureItem(
                      feature: _features[1],
                      animation: _controller,
                    ),
                  ),
                  SlideTransition(
                    position: _translation,
                    child: _FeatureItem(
                      feature: _features[2],
                      animation: ReverseAnimation(_controller),
                    ),
                  ),
                  SlideTransition(
                    position: _translation,
                    child: _FeatureItem(feature: _features[3]),
                  ),
                  Align(
                    alignment: .bottomLeft,
                    heightFactor: 0,
                    child: SlideTransition(
                      position: _translation,
                      child: FractionalTranslation(
                        translation: const Offset(0, 1),
                        child: _FeatureItem(feature: _features[4]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              child: SizedBox(
                height: FuseFeaturesCarousel.featureHeightFor(context),
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xE6FFFFFF),
                        Color(0x4DFFFFFF),
                      ],
                      stops: [0, 0.35, 1],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Feature {
  const _Feature({required this.image, required this.label});

  final String image;

  final String label;
}

class _FeatureItem extends StatefulWidget {
  const _FeatureItem({required this.feature, this.animation});

  final _Feature feature;

  final Animation<double>? animation;

  @override
  State<_FeatureItem> createState() => _FeatureItemState();
}

class _FeatureItemState extends State<_FeatureItem> {
  static const _regularFontSize = 36.0;

  static const double _regularFontHeight = 46 / _regularFontSize;

  static const _focusedFontSize = 42.0;

  static const double _fontSizeRatio = _focusedFontSize / _regularFontSize;

  static const _regularColor = Color(0xFFECECEC);

  static const _focusedColor = Color(0xFF1E1E1E);

  static const _regularTextStyle = TextStyle(
    color: _regularColor,
    fontSize: _regularFontSize,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    height: _regularFontHeight,
  );

  static const _imageSize = 40.0;

  static const _gap = 12.0;

  CurvedAnimation? _curvedAnimation;

  Animation<Color?>? _labelColor;

  CurvedAnimation? _imageOpacity;

  Animation<double>? _imageScale;

  Animation<Offset>? _imageTranslation;

  @override
  void initState() {
    super.initState();
    _updateCurvedAnimation();
  }

  @override
  void didUpdateWidget(_FeatureItem oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.animation != widget.animation) {
      _updateCurvedAnimation();
    }
  }

  @override
  void dispose() {
    _curvedAnimation?.dispose();
    _imageOpacity?.dispose();
    super.dispose();
  }

  void _updateCurvedAnimation() {
    _curvedAnimation?.dispose();
    _imageOpacity?.dispose();

    final animation = widget.animation;

    if (animation == null) {
      return;
    }

    _curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: const Cubic(0.215, 0.61, 0.355, 1),
      reverseCurve: const Cubic(0.215, 0.61, 0.355, 1).flipped,
    );

    _labelColor = ColorTween(
      begin: _regularColor,
      end: _focusedColor,
    ).animate(_curvedAnimation!);

    _imageOpacity = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.5, curve: Curves.easeInOut),
      reverseCurve: const Interval(0.5, 1, curve: Curves.easeInOut),
    );

    _imageScale = Tween<double>(begin: 0.5, end: 1).animate(_curvedAnimation!);

    _imageTranslation = Tween(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(_curvedAnimation!);
  }

  @override
  Widget build(BuildContext context) {
    final height = FuseFeaturesCarousel.featureHeightFor(context);

    final curvedAnimation = _curvedAnimation;

    if (curvedAnimation == null) {
      return SizedBox(
        height: height,
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(widget.feature.label, style: _regularTextStyle),
        ),
      );
    }

    return SizedBox(
      height: height,
      child: Row(
        mainAxisSize: .min,
        children: [
          SlideTransition(
            position: _imageTranslation!,
            child: ScaleTransition(
              scale: _imageScale!,
              child: Padding(
                padding: const EdgeInsets.only(right: _gap),
                child: Image.asset(
                  widget.feature.image,
                  opacity: _imageOpacity,
                  width: _imageSize,
                  height: _imageSize,
                ),
              ),
            ),
          ),
          Flexible(
            child: MatrixTransition(
              animation: curvedAnimation,
              alignment: .centerLeft,
              onTransform: (value) {
                final scale = 1 + value * (_fontSizeRatio - 1);
                final translation = -(_imageSize + _gap) * (1 - value);

                return Matrix4.identity()
                  ..scaleByDouble(scale, scale, scale, 1)
                  ..translateByDouble(translation, 0, 0, 1);
              },
              child: AnimatedBuilder(
                animation: _labelColor!,
                builder: (context, _) {
                  return Text(
                    widget.feature.label,
                    style: _regularTextStyle.copyWith(
                      color: _labelColor!.value,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
