import 'dart:math';

import 'package:flutter/material.dart';

import '../model/partile.dart';

class ConfettiWidget extends StatefulWidget {

final int particleCount;
final Duration duration;
final Offset origin;
final List<Color> colors;
final bool autoPlay;
final int side;

  const ConfettiWidget({
    super.key,
    this.particleCount = 100,
    this.duration = const Duration(seconds: 3),
    this.origin = const Offset(0.5, 0),
    this.colors = const [
        Color(0xFFFF6B6B),
        Color(0xFFFFE66D),
        Color(0xFF4ECDC4),
        Color(0xFF45B7D1),
        Color(0xFF96CEB4),
        Color(0xFFFF9FF3),
        Color(0xFFFECA57),
        Color(0xFF48DBFB),
      ],
     this.autoPlay = true,
     this.side = 0,
  });

  @override
  State<ConfettiWidget> createState() => ConfettiWidgetState();
}

class ConfettiWidgetState extends State<ConfettiWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;
  final Random _random = Random();

  void initState(){
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..addListener(() {
      setState(() {});
    });
      _particles = List.generate(widget.particleCount, (_) => Particle.random(_random, widget.colors));

      if (widget.autoPlay) {
        WidgetsBinding.instance.addPostFrameCallback((_) => play());
      }
  }

  void play() {
    _particles = widget.side == 0
        ? List.generate(widget.particleCount, (_) => Particle.random(_random, widget.colors))
        : List.generate(widget.particleCount, (_) => Particle.fromSide(_random, widget.colors, side: widget.side));
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _ConfettiPainter(
          particles: _particles,
          progress: _controller.value,
          origin: widget.side == 1
              ? const Offset(0.0, 0.5)
              : widget.side == -1
                  ? const Offset(1.0, 0.5)
                  : widget.origin,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.particles,
    required this.progress,
    required this.origin,
  });
 
  final List<Particle> particles;
  final double progress;
  final Offset origin;
 
  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;
 
    final originPx = Offset(origin.dx * size.width, origin.dy * size.height);
 
    for (final p in particles) { 
      final t = ((progress - p.startDelay) / (1 - p.startDelay)).clamp(0.0, 1.0);
      if (t <= 0) continue;
  
      final easedT = Curves.decelerate.transform(t);
  
      final x = originPx.dx + p.velocityX * t * size.width;
      final y = originPx.dy +
          p.velocityY * easedT * size.height +
          0.5 * p.gravity * easedT * easedT * size.height;
  
      final opacity = t < 0.7 ? 1.0 : (1.0 - (t - 0.7) / 0.3);
 
      final paint = Paint()
        ..color = p.color.withOpacity(opacity.clamp(0.0, 1.0))
        ..style = PaintingStyle.fill;
 
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rotation + p.rotationSpeed * t * 6 * pi);
  
      switch (p.shape) {
        case Shape.rect:
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size,
              height: p.size * 0.45,
            ),
            paint,
          );
        case Shape.circle:
          canvas.drawCircle(Offset.zero, p.size * 0.4, paint);
        case Shape.ribbon:
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 1.4,
              height: p.size * 0.2,
            ),
            paint,
          );
      }
 
      canvas.restore();
    }
  }
 
  @override
  bool shouldRepaint(_ConfettiPainter old) => true;
}