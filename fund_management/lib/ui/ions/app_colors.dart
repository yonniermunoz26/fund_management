import 'dart:ui';

class AppColors {
  static const Color backgroundColor = Color.fromRGBO(237, 240, 244, 1);
  static const Color cardBackground = Color.fromRGBO(255, 255, 255, 1);
  static const Color lightText = Color.fromRGBO(206, 212, 225, 1);
  static const Color darkText = Color.fromRGBO(68, 60, 94, 1);
  static const Color primary = Color.fromRGBO(121, 93, 203, 1);
  static const Color secondary = Color.fromRGBO(215, 200, 229, 1);

  static const AppColorValue error = AppColorValue(
    soft: Color.fromRGBO(243, 203, 203, 1),
    strong: Color.fromRGBO(255, 0, 0, 1),
  );

  static const AppColorValue success = AppColorValue(
    soft: Color.fromRGBO(203, 243, 203, 1),
    strong: Color.fromRGBO(11, 60, 11, 1),
  );
}

class AppColorValue {
  final Color strong;
  final Color soft;

  const AppColorValue({required this.strong, required this.soft});
}
