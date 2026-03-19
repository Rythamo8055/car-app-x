import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ScrollEntryEffectWrapper extends StatefulWidget {
  final Widget child;
  final ScrollDirection scrollDirection;

  const ScrollEntryEffectWrapper({
    super.key,
    required this.child,
    required this.scrollDirection,
  });

  @override
  State<ScrollEntryEffectWrapper> createState() => _ScrollEntryEffectWrapperState();
}

class _ScrollEntryEffectWrapperState extends State<ScrollEntryEffectWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _perspectiveAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<AlignmentGeometry> _alignmentAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));

    _perspectiveAnimation = Tween<double>(begin: -0.006, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _alignmentAnimation = AlignmentTween(
      begin: widget.scrollDirection == ScrollDirection.forward
          ? Alignment.topCenter
          : Alignment.bottomCenter,
      end: Alignment.center,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform(
          alignment: _alignmentAnimation.value,
          transform: Matrix4.identity()
            ..setEntry(3, 1, _perspectiveAnimation.value)
            ..scale(_scaleAnimation.value, _scaleAnimation.value, 1.0),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
