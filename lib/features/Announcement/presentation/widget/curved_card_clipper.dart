
import 'dart:ui';

import 'package:flutter/material.dart';

class CurvedCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(20, 0);
    path.quadraticBezierTo(0, 0, 0, 20);
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(0, size.height, 30, size.height);
    path.lineTo(size.width - 30, size.height);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width,
      size.height - 30,
    );
    path.lineTo(size.width, 30);
    path.quadraticBezierTo(size.width, 0, size.width - 10, 0);
    path.lineTo(20, 0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
