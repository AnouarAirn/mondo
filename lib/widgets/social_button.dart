import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Message affiché pour les fonctions pas encore disponibles.
void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(const SnackBar(content: Text('Bientôt disponible')));
}

/// Logo Google "G" aux 4 couleurs (dessiné, aucune image nécessaire).
class GoogleMark extends StatelessWidget {
  final double size;

  const GoogleMark({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _GooglePainter());
  }
}

class _GooglePainter extends CustomPainter {
  static const _red = Color(0xFFEA4335);
  static const _yellow = Color(0xFFFBBC05);
  static const _green = Color(0xFF34A853);
  static const _blue = Color(0xFF4285F4);

  double _rad(double deg) => deg * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final stroke = s * 0.2;
    final center = Offset(s / 2, s / 2);
    final radius = s / 2 - stroke / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    void arc(double startDeg, double sweepDeg, Color color) {
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, _rad(startDeg), _rad(sweepDeg), false, paint);
    }

    arc(215, 105, _red);
    arc(140, 75, _yellow);
    arc(45, 95, _green);
    arc(0, 45, _blue);

    // Barre horizontale bleue du "G".
    canvas.drawRect(
      Rect.fromLTRB(center.dx, center.dy - stroke / 2, s, center.dy + stroke / 2),
      Paint()..color = _blue,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Bouton arrondi "Se connecter avec ..." (Google ou Apple).
class SocialButton extends StatelessWidget {
  final String label;
  final Widget leading;
  final bool dark;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.label,
    required this.leading,
    required this.onTap,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: dark ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: dark ? Colors.black : const Color(0xFFDADCE0),
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            SizedBox(width: 26, child: Center(child: leading)),
            Expanded(
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: dark ? Colors.white : const Color(0xFF3C4043),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}
