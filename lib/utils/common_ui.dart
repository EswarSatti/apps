import 'package:flutter/widgets.dart';

/// Common UI utilities for calculating responsive sizes (e.g. for font sizes,
/// icon sizes, padding, and spacing) based on layout constraints or screen dimensions.
class CommonUI {
  /// Gets the screen width.
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Gets the screen height.
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Calculates a responsive size based on a reference width (like `constraints.maxWidth`).
  ///
  /// Default behavior uses a factor of 12% of the width (`0.12`),
  /// clamped between a minimum of `10.0` and a maximum of `14.0`.
  static double getResponsiveSize(
    double maxWidth, {
    double factor = 0.12,
    double min = 10.0,
    double max = 14.0,
  }) {
    return (maxWidth * factor).clamp(min, max);
  }

  /// Calculates a standard responsive font size using constraints.
  static double responsiveFontSize(
    double maxWidth, {
    double factor = 0.12,
    double min = 10.0,
    double max = 14.0,
  }) {
    return getResponsiveSize(maxWidth, factor: factor, min: min, max: max);
  }

  /// Calculates a responsive font size based on screen width with custom clamp boundaries.
  static double getFontSize(
    BuildContext context, {
    double factor = 0.025,
    double min = 9.0,
    double max = 16.0,
  }) {
    return (width(context) * factor).clamp(min, max);
  }

  /// Calculates a standard responsive icon size using constraints.
  static double responsiveIconSize(
    double maxWidth, {
    double factor = 0.12,
    double min = 10.0,
    double max = 14.0,
  }) {
    return getResponsiveSize(maxWidth, factor: factor, min: min, max: max);
  }
}

/// Extension on [BoxConstraints] to easily get responsive sizes directly
/// inside a [LayoutBuilder].
extension ResponsiveConstraints on BoxConstraints {
  /// Returns a responsive size using the default factor of 0.12 clamped between 10.0 and 14.0.
  double get responsiveSize => (maxWidth * 0.12).clamp(10.0, 14.0);

  /// Calculates a responsive size with custom parameters from the current constraints.
  double getResponsiveSize({
    double factor = 0.12,
    double min = 10.0,
    double max = 14.0,
  }) {
    return (maxWidth * factor).clamp(min, max);
  }
}
