import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static double? defaultSize;
  static late Orientation orientation;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    orientation = _mediaQueryData.orientation;
  }
}

// Get the proportionate height as per screen size
double getProportionateScreenHeight(double inputHeight) {
  return (inputHeight / 815.0) * SizeConfig.screenHeight;
}

// Get the proportionate width as per screen size
double getProportionateScreenWidth(double inputWidth) {
  return (inputWidth / 414.0) * SizeConfig.screenWidth;
}

// For adding free space vertically
class VerticalSpacing extends StatelessWidget {
  const VerticalSpacing({super.key, this.of = 25});

  final double of;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: getProportionateScreenHeight(of));
  }
}
