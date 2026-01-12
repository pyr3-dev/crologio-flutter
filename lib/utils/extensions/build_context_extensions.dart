import 'package:flutter/material.dart';

/// An extension on [BuildContext] to provide convenient access to commonly used properties.
extension BuildContextExtension on BuildContext {
  /// Returns the [ThemeData] of the current [BuildContext].
  ThemeData get themeData => Theme.of(this);

  /// Returns the [TextTheme] of the current [ThemeData].
  TextTheme get textThemeData => Theme.of(this).textTheme;

  /// Returns the width of the screen from the [MediaQuery] of the current [BuildContext].
  double get sizeWidth => MediaQuery.of(this).size.width;

  /// Returns the height of the screen from the [MediaQuery] of the current [BuildContext].
  double get sizeHeight => MediaQuery.of(this).size.height;

  /// Returns the [Orientation] of the device from the [MediaQuery] of the current [BuildContext].
  Orientation get orientation => MediaQuery.of(this).orientation;
}
