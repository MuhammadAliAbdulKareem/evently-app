import 'package:flutter/material.dart';

class SizeConfig {
  static const double desktop = 1200;
  static const double tablet = 800;

  static double width(BuildContext context) => MediaQuery.sizeOf(context).width;
  static double height(BuildContext context) => MediaQuery.sizeOf(context).height;
}

extension ResponsiveText on num {
  double sp(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double scaleFactor;

    if (width < SizeConfig.tablet) {
      scaleFactor = width / 375;
    } else if (width < SizeConfig.desktop) {
      scaleFactor = width / 800;
    } else {
      scaleFactor = width / 1200;
    }

    double responsiveFontSize = this * scaleFactor;

    double lowerLimit = this * 0.8;
    double upperLimit = this * 1.3;

    return responsiveFontSize.clamp(lowerLimit, upperLimit);
  }
}
