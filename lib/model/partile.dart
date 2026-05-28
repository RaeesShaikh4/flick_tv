import 'dart:math';

import 'package:flutter/material.dart';

enum Shape { rect, circle, ribbon }

class Particle {
  Particle({
    required this.color,
    required this.shape,
    required this.size,
    required this.velocityX,
    required this.velocityY,
    required this.gravity,
    required this.rotation,
    required this.rotationSpeed,
    required this.startDelay,
  });
 
  final Color color;
  final Shape shape;
  final double size;
  final double velocityX;
  final double velocityY;
  final double gravity;
  final double rotation;
  final double rotationSpeed;
  final double startDelay;
 
  factory Particle.random(Random rng, List<Color> colors) {
    final angle = rng.nextDouble() * pi;
    final speed = 0.3 + rng.nextDouble() * 0.5;
    return Particle(
      color: colors[rng.nextInt(colors.length)],
      shape: Shape.values[rng.nextInt(Shape.values.length)],
      size: 10 + rng.nextDouble() * 14,
      velocityX: cos(angle) * speed * (rng.nextBool() ? 1 : -1),
      velocityY: -(sin(angle) * speed * 0.6),
      gravity: 1.2 + rng.nextDouble() * 0.8,
      rotation: rng.nextDouble() * 2 * pi,
      rotationSpeed: (rng.nextDouble() - 0.5) * 4,
      startDelay: rng.nextDouble() * 0.4,
    );
  }

  factory Particle.fromSide(Random rng, List<Color> colors, {required int side}) {
    // 40°–65° above horizontal → angled inward toward center-top
    final upAngle = pi / 4 + rng.nextDouble() * (pi * 5 / 36);
    final speed = 0.6 + rng.nextDouble() * 0.55;
    return Particle(
      color: colors[rng.nextInt(colors.length)],
      shape: Shape.values[rng.nextInt(Shape.values.length)],
      size: 9 + rng.nextDouble() * 13,
      velocityX: side * cos(upAngle) * speed,
      velocityY: -sin(upAngle) * speed * 1.3,
      gravity: 0.5 + rng.nextDouble() * 0.5,
      rotation: rng.nextDouble() * 2 * pi,
      rotationSpeed: (rng.nextDouble() - 0.5) * 5,
      startDelay: rng.nextDouble() * 0.25,
    );
  }
}