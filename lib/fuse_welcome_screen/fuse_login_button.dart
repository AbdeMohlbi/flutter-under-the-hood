import 'package:flutter/widgets.dart';

class FuseLoginButton extends StatefulWidget {
  const FuseLoginButton.primary({
    required this.image,
    required this.label,
    required this.onPressed,
    super.key,
  }) : _isPrimary = true;

  const FuseLoginButton.secondary({
    required this.image,
    required this.label,
    required this.onPressed,
    super.key,
  }) : _isPrimary = false;

  final String image;

  final String label;

  final VoidCallback onPressed;

  final bool _isPrimary;

  @override
  State<FuseLoginButton> createState() => _FuseLoginButtonState();
}

class _FuseLoginButtonState extends State<FuseLoginButton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 125),
  );

  late final Animation<double> _scale = Tween<double>(
    begin: 1,
    end: 0.98,
  ).animate(_controller);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final button = DecoratedBox(
      decoration: BoxDecoration(
        color: widget._isPrimary
            ? const Color(0xFFFFFFFF)
            : const Color(0x33B1EEFF),
        borderRadius: const BorderRadius.all(Radius.circular(100)),
        border: widget._isPrimary
            ? null
            : const Border.fromBorderSide(BorderSide(color: Color(0x33B0EDFF))),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Image.asset(widget.image, width: 16, height: 16),
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 24),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    widget.label,
                    overflow: .ellipsis,
                    style: TextStyle(
                      color: widget._isPrimary
                          ? const Color(0xFF000000)
                          : const Color(0xFFFFFFFF),
                      fontSize: 15,
                      fontFamily: 'Inter',
                      fontWeight: .w600,
                      height: 1,
                      letterSpacing: -0.25,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Semantics(
      container: true,
      button: true,
      enabled: true,
      child: GestureDetector(
        onTapDown: (_) {
          _controller.forward();
        },
        onTapUp: (_) async {
          widget.onPressed();

          if (!_controller.isCompleted) {
            await _controller.forward();
          }

          if (!mounted) {
            return;
          }

          await _controller.reverse();
        },
        onTapCancel: () {
          _controller.reverse();
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: ScaleTransition(scale: _scale, child: button),
        ),
      ),
    );
  }
}
