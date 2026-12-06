import 'package:flutter_test/flutter_test.dart';
import 'package:personaltskmng/mushaf/models/mushaf_fit.dart';

void main() {
  group('MushafFit.compute', () {
    test('sizes the glyphs so the widest line fills the width', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 2000,
        lines: 15,
      );
      expect(fit.fontSize, closeTo(100 * 400 * MushafFit.widthSlack / 2000, 1e-9));
      // A tall room: the lines are not pulled apart without end ...
      expect(fit.pitch, closeTo(fit.fontSize * MushafFit.maxPitchFactor, 1e-9));
      // ... the page is centered instead.
      expect(fit.top, closeTo((2000 - fit.pitch * 15) / 2, 1e-9));
    });

    test('the text size changes the letters, never the lines', () {
      MushafFit fit(double scale) => MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        tightestAtRef: 1900,
        width: 400,
        height: 2000,
        lines: 15,
        scale: scale,
      );
      final normal = fit(1.0);
      final small = fit(0.7);
      // The grid is the one of the normal size: the lines stay on their rows,
      // and the page stays where it is.
      expect(small.pitch, normal.pitch);
      expect(small.top, normal.top);
      // Only the letters changed.
      expect(small.fontSize, closeTo(normal.fontSize * 0.7, 1e-9));
      expect(small.baseFontSize, normal.baseFontSize);
      expect(normal.fontSize, normal.baseFontSize);
    });

    test('the letters can grow only as far as the widest line has room', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        tightestAtRef: 1900,
        width: 400,
        height: 2000,
        lines: 15,
        scale: 1.05,
      );
      // 2000 / 1900: the widest line gives up its gaps and no more.
      expect(fit.maxScale, closeTo(2000 / 1900, 1e-9));
      expect(fit.fontSize, closeTo(fit.baseFontSize * 1.05, 1e-9));

      final past = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        tightestAtRef: 1900,
        width: 400,
        height: 2000,
        lines: 15,
        scale: 1.5,
      );
      // Asking for more than there is room for gives the most there is.
      expect(past.fontSize, closeTo(past.baseFontSize * past.maxScale, 1e-9));
      // The widest line still fits the width.
      expect(past.fontSize * 1900 / 100, lessThanOrEqualTo(400));
    });

    test('a short room has no room to grow in: the lines would crowd', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        tightestAtRef: 1900,
        width: 400,
        height: 300,
        lines: 15,
        scale: 1.05,
      );
      expect(fit.maxScale, 1);
      expect(fit.fontSize, fit.baseFontSize);
      // It can still be made smaller.
      final small = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        tightestAtRef: 1900,
        width: 400,
        height: 300,
        lines: 15,
        scale: 0.8,
      );
      expect(small.fontSize, closeTo(small.baseFontSize * 0.8, 1e-9));
      expect(small.pitch, fit.pitch);
    });

    test('without the tight measure there is no room to grow', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 2000,
        lines: 15,
        scale: 1.05,
      );
      expect(fit.maxScale, 1);
      expect(fit.fontSize, fit.baseFontSize);
    });

    test('a size that is not a number is the normal size', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 2000,
        lines: 15,
        scale: double.nan,
      );
      expect(fit.fontSize, fit.baseFontSize);
    });

    test('a short room shrinks the glyphs instead of crowding the lines', () {
      final fit = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 300,
        lines: 15,
      );
      expect(fit.pitch, closeTo(20, 1e-9));
      expect(fit.fontSize, closeTo(20 / MushafFit.minPitchFactor, 1e-9));
      expect(fit.top, closeTo(0, 1e-9));
    });

    test('the lines of a page never take more room than it has', () {
      for (final height in [200.0, 400.0, 640.0, 1200.0]) {
        for (final lines in [8, 15]) {
          final fit = MushafFit.compute(
            refSize: 100,
            widestAtRef: 1800,
            width: 360,
            height: height,
            lines: lines,
          );
          expect(fit.pitch * lines + fit.top, lessThanOrEqualTo(height + 1e-9));
          expect(fit.top, greaterThanOrEqualTo(0));
          expect(fit.fontSize, greaterThan(0));
        }
      }
    });

    test('a page with fewer than 15 lines is spread wider', () {
      final full = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 2000,
        lines: 15,
      );
      final short = MushafFit.compute(
        refSize: 100,
        widestAtRef: 2000,
        width: 400,
        height: 2000,
        lines: 8,
      );
      expect(short.fontSize, full.fontSize);
      expect(short.pitch, greaterThan(full.pitch));
    });

    test('nothing to measure or no room gives nothing to draw', () {
      MushafFit fit({
        double widest = 100,
        double width = 100,
        double height = 100,
        int lines = 15,
      }) => MushafFit.compute(
        refSize: 100,
        widestAtRef: widest,
        width: width,
        height: height,
        lines: lines,
      );
      expect(fit(widest: 0).fontSize, 0);
      expect(fit(width: 0).fontSize, 0);
      expect(fit(height: 0).fontSize, 0);
      expect(fit(lines: 0).fontSize, 0);
    });
  });
}
