import 'package:flutter/material.dart';

class AppSpacing {
  // Padding & Margin
  static const double xs = 4.0;
  static const double s = 8.0;
  static const double m = 12.0;
  static const double l = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;

  // Edge Insets
  static const EdgeInsets edgeInsetsXS = EdgeInsets.all(xs);
  static const EdgeInsets edgeInsetsS = EdgeInsets.all(s);
  static const EdgeInsets edgeInsetsM = EdgeInsets.all(m);
  static const EdgeInsets edgeInsetsL = EdgeInsets.all(l);
  
  // Border Radius
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 12.0;
  static const double borderRadiusL = 16.0;
  
  // Sized Boxes
  static const SizedBox hS = SizedBox(height: s);
  static const SizedBox hM = SizedBox(height: m);
  static const SizedBox hL = SizedBox(height: l);
  static const SizedBox hXL = SizedBox(height: xl);
  static const SizedBox hXXL = SizedBox(height: xxl);
  static const SizedBox hXXXL = SizedBox(height: xxxl);
  static const SizedBox wS = SizedBox(width: s);
  static const SizedBox wM = SizedBox(width: m);
  static const SizedBox wL = SizedBox(width: l);

  AppSpacing._();
}
