import 'package:flutter_test/flutter_test.dart';
import 'package:personaltskmng/mushaf/models/mushaf_text_size.dart';

void main() {
  group('MushafTextSize', () {
    test('the normal size is inside the range and on the grid of the slider', () {
      expect(MushafTextSize.normal, 1.0);
      expect(MushafTextSize.snap(MushafTextSize.normal), MushafTextSize.normal);
      expect(MushafTextSize.min, lessThan(MushafTextSize.normal));
      expect(MushafTextSize.max, greaterThan(MushafTextSize.normal));
    });

    test('a value is brought to the nearest step and kept to two decimals', () {
      expect(MushafTextSize.snap(0.8249), 0.8);
      expect(MushafTextSize.snap(0.826), 0.85);
      expect(MushafTextSize.snap(0.97), 0.95);
      expect(MushafTextSize.snap(0.98), 1.0);
    });

    test('a value outside the range is the closest end', () {
      expect(MushafTextSize.snap(0), MushafTextSize.min);
      expect(MushafTextSize.snap(3), MushafTextSize.max);
    });

    test('something that is not a number is the normal size', () {
      expect(MushafTextSize.snap(double.nan), MushafTextSize.normal);
    });

    test('is read as a percentage', () {
      expect(MushafTextSize.percent(1.0), '100%');
      expect(MushafTextSize.percent(0.75), '75%');
    });
  });
}
