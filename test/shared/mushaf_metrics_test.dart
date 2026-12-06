import 'package:flutter_test/flutter_test.dart';
import 'package:personaltskmng/mushaf/models/mushaf_fit.dart';
import 'package:personaltskmng/mushaf/models/mushaf_page.dart';
import 'package:personaltskmng/shared/widgets/mushaf_metrics.dart';

/// What a page measures, and that it is measured once.
///
/// NOT RUN: written without being able to run Flutter.
MushafPage _page(List<List<String>> lines) {
  final buffer = StringBuffer('{"page": 300, "lines": {');
  for (var i = 0; i < lines.length; i++) {
    final words = lines[i].map((w) => '"$w"').join(',');
    buffer.write(
      '${i > 0 ? ',' : ''}"${i + 1}": {"type": "ayah", '
      '"alignment": "justified", "data": [$words]}',
    );
  }
  buffer.write('}}');
  return MushafPage.parse(buffer.toString());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('is measured once for a page and the fonts it is drawn with', () {
    final page = _page([
      ['aa', 'bbb', 'c'],
      ['dd', 'ee'],
    ]);
    final first = MushafMetrics.of(page, 'font-a', null);
    expect(identical(MushafMetrics.of(page, 'font-a', null), first), isTrue);
    // Other fonts, other letters: measured again.
    expect(identical(MushafMetrics.of(page, 'font-b', null), first), isFalse);
    expect(identical(MushafMetrics.of(page, 'font-a', 'text'), first), isFalse);
  });

  test('the widest line is the one with the most room taken, gaps included', () {
    final page = _page([
      ['aa', 'bbb', 'c'],
      ['dd', 'ee'],
    ]);
    final metrics = MushafMetrics.of(page, 'font-a', null);
    final none = metrics.widest(0);
    final gap = metrics.widest(MushafFit.wordGapEm);
    final tight = metrics.widest(MushafFit.tightGapEm);

    expect(none, greaterThan(0));
    // A bigger gap makes the line wider, in proportion to its words.
    expect(gap, greaterThan(tight));
    expect(tight, greaterThan(none));
    expect(
      gap - none,
      closeTo(2 * MushafMetrics.refSize * MushafFit.wordGapEm, 1e-6),
    );
  });

  test('a line of one word has no gap to count', () {
    final page = _page([
      ['aaaa'],
    ]);
    final metrics = MushafMetrics.of(page, 'font-a', null);
    expect(metrics.widest(0), greaterThan(0));
    expect(metrics.widest(MushafFit.wordGapEm), metrics.widest(0));
  });
}
