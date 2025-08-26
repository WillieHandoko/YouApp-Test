import 'package:flutter/material.dart';

class AppGradients {
  static const LinearGradient primary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF4DA5FF), Color(0xFF55E0FF)],
  );

  static const LinearGradient authBg = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x1A55E0FF), Color(0x00000000)],
    stops: [0.0, 0.6],
  );
}
