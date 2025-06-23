import 'package:flutter/material.dart';

extension IntExtension on dynamic {
  int validate({dynamic value = 0.0}) {
    return this ?? value;
  }
  Widget get kh => SizedBox(
    height: this?.toDouble(),
  );
  Widget get kw => SizedBox(
    width: this?.toDouble(),
  );
}

// extension AppExtensions on num {
//   /// Extension for Responsive Height
//   Widget get kh => SizedBox(height: MediaQueryData.fromView(WidgetsBinding.instance.window).size.height * (this / 100));
//
//   /// Extension for Responsive Width (Optional)
//   Widget get kw => SizedBox(width: MediaQueryData.fromView(WidgetsBinding.instance.window).size.width * (this / 100));
// }
