import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:personaltskmng/mushaf/models/mushaf_page.dart';

/// What the glyphs of one page measure, kept so a page is measured once and not
/// every time it is drawn (a tap, a tint, the top bar coming and going, a page
/// turned back to).
///
/// Measuring means laying out every word of every line with a text painter,
/// about a hundred and twenty of them for a full page. The result is two small
/// lists, kept on the side of the page object itself (an [Expando]): it lives as
/// long as the loaded page does and goes with it, so there is nothing to
/// empty and nothing that can be stale (a page loaded again is a new object and
/// is measured again; so is the same page drawn with other fonts).
///
/// The widths are taken at [refSize] and are the width of the words alone; the
/// gap between words is added by [widest], so the same measure serves any gap.
final class MushafMetrics {
  MushafMetrics._(this._fontFamily, this._textFontFamily, this._glyphs, this._words);

  /// The size the words are measured at.
  static const double refSize = 100;

  final String _fontFamily;
  final String? _textFontFamily;

  /// Per ayah line of the page: the width of its words at [refSize] with no gap
  /// between them, and how many words it has.
  final List<double> _glyphs;
  final List<int> _words;

  static final Expando<MushafMetrics> _kept = Expando<MushafMetrics>(
    'MushafMetrics',
  );

  /// The measure of [page] drawn with [fontFamily] (and [textFontFamily] for
  /// the end-of-ayah marks, null where it is not downloaded).
  static MushafMetrics of(
    MushafPage page,
    String fontFamily,
    String? textFontFamily,
  ) {
    final cached = _kept[page];
    if (cached != null &&
        cached._fontFamily == fontFamily &&
        cached._textFontFamily == textFontFamily) {
      return cached;
    }
    final made = _measure(page, fontFamily, textFontFamily);
    _kept[page] = made;
    return made;
  }

  /// The width of the widest line with [gapEm] (in font sizes) between its
  /// words, at [refSize]. 0 when the page has no line of words.
  double widest(double gapEm) {
    var best = 0.0;
    for (var i = 0; i < _glyphs.length; i++) {
      final width = _glyphs[i] + (_words[i] - 1) * refSize * gapEm;
      best = math.max(best, width);
    }
    return best;
  }

  /// What is drawn for a word of [line]: the end-of-ayah mark in the text font
  /// when that font is there, else the glyph with the page font.
  static List<DrawnWord> wordsOf(
    MushafLine line,
    String fontFamily,
    String? textFontFamily,
  ) => [
    for (var i = 0; i < line.words.length; i++)
      if (textFontFamily != null && line.endMarks.containsKey(i))
        DrawnWord(line.endMarks[i]!, textFontFamily)
      else
        DrawnWord(line.words[i], fontFamily),
  ];

  static MushafMetrics _measure(
    MushafPage page,
    String fontFamily,
    String? textFontFamily,
  ) {
    final glyphs = <double>[];
    final words = <int>[];
    // One painter for the whole page: laid out again for each word.
    final painter = TextPainter(
      textDirection: TextDirection.rtl,
      textScaler: TextScaler.noScaling,
    );
    for (final line in page.lines) {
      if (line.type != MushafLineType.ayah || line.words.isEmpty) continue;
      var total = 0.0;
      for (final word in wordsOf(line, fontFamily, textFontFamily)) {
        painter
          ..text = TextSpan(
            text: word.text,
            style: TextStyle(fontFamily: word.family, fontSize: refSize),
          )
          ..layout();
        total += painter.width;
      }
      glyphs.add(total);
      words.add(line.words.length);
    }
    painter.dispose();
    return MushafMetrics._(fontFamily, textFontFamily, glyphs, words);
  }
}

/// A word as it is drawn: its text and the font family that draws it.
final class DrawnWord {
  const DrawnWord(this.text, this.family);

  final String text;

  /// Null: the platform's font.
  final String? family;
}
