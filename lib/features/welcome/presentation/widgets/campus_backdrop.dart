import 'package:flutter/material.dart';

class CampusBackdrop extends StatelessWidget {
  const CampusBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF6F0E5), Color(0xFFEEDFCB), Color(0xFFF8F5EF)],
            ),
          ),
        ),
        Positioned(
          top: -80,
          right: -30,
          child: _GlowCircle(
            size: 200,
            color: const Color(0xFFBFD6BF).withValues(alpha: 0.75),
          ),
        ),
        Positioned(
          top: 180,
          left: -70,
          child: _GlowCircle(
            size: 150,
            color: const Color(0xFFF0C7A7).withValues(alpha: 0.72),
          ),
        ),
        Positioned(
          bottom: -40,
          right: 10,
          child: _GlowCircle(
            size: 160,
            color: const Color(0xFFE6E1B8).withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.30),
              blurRadius: 32,
              spreadRadius: 4,
            ),
          ],
        ),
      ),
    );
  }
}
