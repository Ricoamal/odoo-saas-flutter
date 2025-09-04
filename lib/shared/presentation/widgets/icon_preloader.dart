import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class IconPreloader extends StatefulWidget {
  final Widget child;
  final double size;
  final Color? backgroundColor;
  final Duration animationDuration;

  const IconPreloader({
    super.key,
    required this.child,
    this.size = 48.0,
    this.backgroundColor,
    this.animationDuration = const Duration(milliseconds: 1500),
  });

  @override
  State<IconPreloader> createState() => _IconPreloaderState();
}

class _IconPreloaderState extends State<IconPreloader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _controller.repeat();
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
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value * 2 * 3.14159,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    widget.backgroundColor ?? AppTheme.primaryPurple,
                    AppTheme.primaryPink,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: widget.child,
              ),
            ),
          ),
        );
      },
    );
  }
}
