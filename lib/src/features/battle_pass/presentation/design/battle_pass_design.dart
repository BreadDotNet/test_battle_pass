import 'package:flutter/material.dart';

abstract final class BattlePassDesign {
  static const canvasWidth = 2320.0;
  static const canvasHeight = 1080.0;

  static const background = Color(0xFF2D2E34);
  static const sidebarSystemBackdrop = Color(0xFF151727);
  static const primaryText = Color(0xFFE9E9F3);
  static const darkText = Color(0xFF3C0B0B);
  static const progress = Color(0xFFEF4029);
  static const success = Color(0xFF3BCF6C);
  static const gold = Color(0xFFFFD149);

  static const premiumGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEFCB4C), Color(0xFFF7743C)],
  );

  static TextStyle regular22([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 22,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: -0.22,
    color: color,
  );

  static TextStyle medium22([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 22,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: -0.22,
    color: color,
  );

  static TextStyle medium26([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 26,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: -0.26,
    color: color,
  );

  static TextStyle medium30([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 30,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: -0.3,
    color: color,
  );

  static TextStyle semibold36([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.36,
    color: color,
  );

  static TextStyle semibold42([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 42,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.42,
    color: color,
  );

  static TextStyle semibold48([Color color = primaryText]) => TextStyle(
    fontFamily: 'Geologica',
    fontSize: 48,
    fontWeight: FontWeight.w600,
    height: 0.93,
    letterSpacing: -0.48,
    color: color,
  );
}
