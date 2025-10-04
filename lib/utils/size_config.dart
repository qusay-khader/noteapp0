import 'package:flutter/widgets.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double defaultSize;
  static late Orientation orientation;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    orientation = _mediaQueryData.orientation;
  }

  static double heightPercentage(double percentage) {
    return screenHeight * percentage;
  }

  static double widthPercentage(double percentage) {
    return screenWidth * percentage;
  }

  static double textSize(double size) {
    return (screenHeight / 812.0) * size;
  }
}
