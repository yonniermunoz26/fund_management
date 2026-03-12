import 'package:flutter/material.dart';

class Responsive {
  late double _height, _width;
  late bool _isWeb;

  double get height => _height;
  double get width => _width;

  bool get isWeb => _isWeb;

  static Responsive of(BuildContext context) => Responsive(context);

  Responsive(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    _width = size.width;
    _height = size.height;
    _isWeb = size.width >= 800;
  }

  double wp(double percent) => _width * percent / 100;
  double hp(double percent) => _height * percent / 100;
}
