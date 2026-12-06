/// The size of the letters of the Mushaf page, as the reader sets it.
///
/// It is a factor of the size the page is fitted with: 100% is the page as it
/// has always been drawn (the widest line fills the width). The page itself
/// never moves: the lines stay on the rows they are on and every line keeps its
/// two ends, so a smaller size only makes the letters smaller inside their
/// lines, and a bigger one makes them bigger until the widest line of the
/// page has no room left (each page has its own ceiling, see
/// `MushafFit.maxScale`).
abstract final class MushafTextSize {
  /// The smallest size, the size the page is fitted with, the biggest size the
  /// slider offers, and the step of the slider.
  static const double min = 0.70;
  static const double normal = 1.0;
  static const double max = 1.05;
  static const double step = 0.05;

  /// [value] on the slider's grid and inside its range (two decimals, so a
  /// value read back is the value that was kept).
  static double snap(double value) {
    if (value.isNaN) return normal;
    final clamped = value.clamp(min, max);
    final snapped = (clamped / step).round() * step;
    return double.parse(snapped.clamp(min, max).toStringAsFixed(2));
  }

  /// A size as the reader reads it: a percentage.
  static String percent(double value) => '${(value * 100).round()}%';
}
