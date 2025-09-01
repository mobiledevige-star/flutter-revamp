import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Helper class for animations, replacing FlutterFlow animation system
class AppAnimations {
  /// Creates a slide animation from left
  static List<Effect> slideFromLeft({
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOut,
    Duration? delay,
  }) {
    return [
      MoveEffect(
        curve: curve,
        delay: delay ?? Duration.zero,
        duration: duration,
        begin: const Offset(-100, 0),
        end: const Offset(0, 0),
      ),
    ];
  }

  /// Creates a slide animation from right
  static List<Effect> slideFromRight({
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOut,
    Duration? delay,
  }) {
    return [
      MoveEffect(
        curve: curve,
        delay: delay ?? Duration.zero,
        duration: duration,
        begin: const Offset(100, 0),
        end: const Offset(0, 0),
      ),
    ];
  }

  /// Creates a slide animation from bottom
  static List<Effect> slideFromBottom({
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOut,
    Duration? delay,
  }) {
    return [
      MoveEffect(
        curve: curve,
        delay: delay ?? Duration.zero,
        duration: duration,
        begin: const Offset(0, 100),
        end: const Offset(0, 0),
      ),
    ];
  }

  /// Creates a fade animation
  static List<Effect> fade({
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOut,
    Duration? delay,
  }) {
    return [
      FadeEffect(
        curve: curve,
        delay: delay ?? Duration.zero,
        duration: duration,
        begin: 0,
        end: 1,
      ),
    ];
  }
}
