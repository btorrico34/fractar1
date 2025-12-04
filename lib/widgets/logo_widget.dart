import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Widget que muestra el logo geométrico de FRACTAR
///
/// El logo está compuesto por un hexágono central con secciones de colores,
/// segmentos exteriores, un triángulo superior y un engranaje inferior.
/// Todo se dibuja usando CustomPaint para un diseño vectorial preciso.
class LogoWidget extends StatelessWidget {
  /// Tamaño del logo (ancho y alto)
  final double size;

  const LogoWidget({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: FractarLogoPainter()),
    );
  }
}

/// Pintor personalizado que dibuja el logo de FRACTAR
///
/// Utiliza CustomPainter para dibujar formas geométricas complejas
/// que forman el logo de la marca.
class FractarLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.35;

    // Hexágono central dividido en tres secciones (azul, teal, naranja)
    _drawCentralHexagon(canvas, center, radius * 0.4);

    // Seis segmentos exteriores formando hexágono más grande
    _drawOuterSegments(canvas, center, radius);

    // Triángulo superior con gradiente púrpura-rosa
    _drawTopTriangle(canvas, center, radius);

    // Engranaje inferior en color púrpura
    _drawBottomGear(canvas, center, radius);
  }

  void _drawCentralHexagon(Canvas canvas, Offset center, double radius) {
    final path = Path();
    final points = _getHexagonPoints(center, radius);

    // Sección azul (arriba-izquierda)
    path.moveTo(center.dx, center.dy);
    path.lineTo(points[0].dx, points[0].dy);
    path.lineTo(points[1].dx, points[1].dy);
    path.close();
    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFF2196F3), // Azul
    );

    // Sección teal (arriba-derecha)
    path.reset();
    path.moveTo(center.dx, center.dy);
    path.lineTo(points[1].dx, points[1].dy);
    path.lineTo(points[2].dx, points[2].dy);
    path.close();
    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFF00BCD4), // Teal
    );

    // Sección naranja (abajo)
    path.reset();
    path.moveTo(center.dx, center.dy);
    path.lineTo(points[2].dx, points[2].dy);
    path.lineTo(points[3].dx, points[3].dy);
    path.lineTo(points[4].dx, points[4].dy);
    path.lineTo(points[5].dx, points[5].dy);
    path.close();
    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFFFF9800), // Naranja
    );
  }

  void _drawOuterSegments(Canvas canvas, Offset center, double radius) {
    final outerRadius = radius * 0.85;
    final innerRadius = radius * 0.5;
    final points = _getHexagonPoints(center, outerRadius);
    final innerPoints = _getHexagonPoints(center, innerRadius);

    // Segmentos superiores izquierdos (azul oscuro)
    for (int i = 0; i < 2; i++) {
      final path = Path();
      path.moveTo(points[i].dx, points[i].dy);
      path.lineTo(innerPoints[i].dx, innerPoints[i].dy);
      path.lineTo(innerPoints[(i + 1) % 6].dx, innerPoints[(i + 1) % 6].dy);
      path.lineTo(points[(i + 1) % 6].dx, points[(i + 1) % 6].dy);
      path.close();
      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFF1565C0), // Azul oscuro
      );
    }

    // Segmentos superiores derechos (teal)
    for (int i = 2; i < 4; i++) {
      final path = Path();
      path.moveTo(points[i].dx, points[i].dy);
      path.lineTo(innerPoints[i].dx, innerPoints[i].dy);
      path.lineTo(innerPoints[(i + 1) % 6].dx, innerPoints[(i + 1) % 6].dy);
      path.lineTo(points[(i + 1) % 6].dx, points[(i + 1) % 6].dy);
      path.close();
      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFF00BCD4), // Teal
      );
    }

    // Segmentos inferiores derechos (naranja)
    for (int i = 4; i < 5; i++) {
      final path = Path();
      path.moveTo(points[i].dx, points[i].dy);
      path.lineTo(innerPoints[i].dx, innerPoints[i].dy);
      path.lineTo(innerPoints[(i + 1) % 6].dx, innerPoints[(i + 1) % 6].dy);
      path.lineTo(points[(i + 1) % 6].dx, points[(i + 1) % 6].dy);
      path.close();
      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFFFF9800), // Naranja
      );
    }

    // Segmentos inferiores izquierdos (teal)
    for (int i = 5; i < 6; i++) {
      final path = Path();
      path.moveTo(points[i].dx, points[i].dy);
      path.lineTo(innerPoints[i].dx, innerPoints[i].dy);
      path.lineTo(innerPoints[0].dx, innerPoints[0].dy);
      path.lineTo(points[0].dx, points[0].dy);
      path.close();
      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFF00BCD4), // Teal
      );
    }
  }

  void _drawTopTriangle(Canvas canvas, Offset center, double radius) {
    final topCenter = Offset(center.dx, center.dy - radius * 1.1);
    final triangleSize = radius * 0.2;

    final path = Path();
    path.moveTo(topCenter.dx, topCenter.dy - triangleSize);
    path.lineTo(topCenter.dx - triangleSize * 0.8, topCenter.dy);
    path.lineTo(topCenter.dx + triangleSize * 0.8, topCenter.dy);
    path.close();

    final paint = Paint()
      ..shader =
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF9C27B0), // Púrpura
              const Color(0xFFE91E63), // Rosa
            ],
          ).createShader(
            Rect.fromLTWH(
              topCenter.dx - triangleSize,
              topCenter.dy - triangleSize,
              triangleSize * 2,
              triangleSize * 2,
            ),
          );

    canvas.drawPath(path, paint);
  }

  void _drawBottomGear(Canvas canvas, Offset center, double radius) {
    final bottomCenter = Offset(center.dx, center.dy + radius * 1.1);
    final gearRadius = radius * 0.15;
    final teethCount = 6;
    final teethLength = gearRadius * 0.3;

    final path = Path();
    final angleStep = (2 * math.pi) / teethCount;

    for (int i = 0; i < teethCount; i++) {
      final angle = i * angleStep;
      final outerRadius = gearRadius + teethLength;
      final innerRadius = gearRadius;

      // Diente exterior
      final x1 =
          bottomCenter.dx +
          outerRadius * 0.7 * math.cos(angle - angleStep * 0.4);
      final y1 =
          bottomCenter.dy +
          outerRadius * 0.7 * math.sin(angle - angleStep * 0.4);
      final x2 =
          bottomCenter.dx +
          outerRadius * 0.7 * math.cos(angle + angleStep * 0.4);
      final y2 =
          bottomCenter.dy +
          outerRadius * 0.7 * math.sin(angle + angleStep * 0.4);

      // Base del diente
      final x3 =
          bottomCenter.dx + innerRadius * math.cos(angle + angleStep * 0.5);
      final y3 =
          bottomCenter.dy + innerRadius * math.sin(angle + angleStep * 0.5);

      if (i == 0) {
        path.moveTo(x1, y1);
      } else {
        path.lineTo(x1, y1);
      }
      path.lineTo(x2, y2);
      path.lineTo(x3, y3);
    }
    path.close();

    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFF9C27B0), // Púrpura
    );

    // Círculo central del engranaje
    canvas.drawCircle(
      bottomCenter,
      gearRadius * 0.6,
      Paint()..color = const Color(0xFF9C27B0),
    );
  }

  List<Offset> _getHexagonPoints(Offset center, double radius) {
    final points = <Offset>[];
    for (int i = 0; i < 6; i++) {
      final angle = (i * math.pi / 3) - (math.pi / 6);
      points.add(
        Offset(
          center.dx + radius * math.cos(angle),
          center.dy + radius * math.sin(angle),
        ),
      );
    }
    return points;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Extensión para facilitar el uso de funciones trigonométricas
extension MathExtension on double {
  double get cos => math.cos(this);
  double get sin => math.sin(this);
}
