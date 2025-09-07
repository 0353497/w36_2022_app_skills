import 'package:flutter/material.dart';

class CustomWaves extends CustomPainter {
  CustomWaves(this.color, {required this.transform});

  final double transform;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    final path = Path();
    
    final double waveLength = size.width;
    final double offset = (transform * waveLength) % waveLength;
    
    path.moveTo(-waveLength + offset, size.height);
    
    for (int i = -1; i <= 2; i++) {
      final double baseX = i * waveLength + offset;
      
      path.quadraticBezierTo(
        baseX + waveLength * 0.25, size.height * 0.7,
        baseX + waveLength * 0.5, size.height * 0.95
      );
      
      path.quadraticBezierTo(
        baseX + waveLength * 0.75, size.height * 0.9,
        baseX + waveLength, size.height * 0.8
      );
    }
    
    path.lineTo(size.width, size.height);
    path.lineTo(-waveLength + offset, size.height);
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return (oldDelegate as CustomWaves).transform != transform;
  }
}