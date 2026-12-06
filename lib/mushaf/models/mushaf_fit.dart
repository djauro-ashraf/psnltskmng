/// How a page is fitted to the room it has: the font size, the distance
/// between lines and the space above the first line. Pure arithmetic, so it is
/// tested without any font.
///
/// The page fonts carry their own letter shapes, so the size is found by
/// measuring: the widest line of the page, drawn at a reference size, must just
/// fill the width.
///
/// **The grid never moves.** The distance between lines and the space above
/// the first one are worked out from the page as it is fitted at the normal
/// size; the reader's text size only changes the size of the letters inside
/// that grid. So making the text smaller or bigger never moves a line.
final class MushafFit {
  const MushafFit({
    required this.fontSize,
    required this.pitch,
    required this.top,
    this.baseFontSize = 0,
    this.maxScale = 1,
  });

  /// Nothing fits (no room, or nothing to draw).
  static const MushafFit none = MushafFit(fontSize: 0, pitch: 0, top: 0);

  /// The size of the glyphs, with the reader's text size applied.
  final double fontSize;

  /// The distance from one line to the next.
  final double pitch;

  /// The space above the first line, so a page shorter than the room is
  /// centered.
  final double top;

  /// The size of the glyphs at the normal text size (100%).
  final double baseFontSize;

  /// How many times bigger than [baseFontSize] the glyphs of this page can get:
  /// 1 when there is no room to grow (a short room, where the lines would
  /// crowd), a little more where the widest line still has a gap to give up.
  final double maxScale;

  /// A line is never closer to the next than this many font sizes ...
  static const double minPitchFactor = 1.5;

  /// ... nor farther than this many (on a tall screen the page is centered
  /// instead of stretched). Was 2.6, which on a tall phone pulled the lines
  /// well apart; the printed Madinah page sits near 2.
  static const double maxPitchFactor = 2.0;

  /// The gap kept between two words of a line, in font sizes. Stretched lines
  /// spread the room that is left evenly between their words. The widest line
  /// of a page has exactly this gap at the normal size and it sets the glyph
  /// size of the whole page.
  static const double wordGapEm = 0.06;

  /// The least gap the widest line is left with when the reader asks for the
  /// biggest letters: its words almost touch, never quite.
  static const double tightGapEm = 0.015;

  /// A hair of room on the width, so rounding never overflows a line.
  static const double widthSlack = 0.99;

  /// The smallest factor the arithmetic accepts (the reader's range is
  /// narrower, see `MushafTextSize`).
  static const double floorScale = 0.1;

  /// [widestAtRef] is the width of the widest line (its words and the gaps
  /// between them, [wordGapEm] each) drawn at [refSize]; [tightestAtRef] the
  /// same with only [tightGapEm] between the words (it says how far the glyphs
  /// can grow). [lines] is the number of lines the page has: a page with fewer
  /// than 15 (the first two) is spread over the same height as a full one.
  ///
  /// [scale] is the reader's text size (1 is the normal size). It is kept
  /// between [floorScale] and what the page can take ([maxScale]).
  static MushafFit compute({
    required double refSize,
    required double widestAtRef,
    double? tightestAtRef,
    required double width,
    required double height,
    required int lines,
    double scale = 1.0,
  }) {
    if (refSize <= 0 || widestAtRef <= 0 || width <= 0 || height <= 0) {
      return none;
    }
    if (lines <= 0) return none;

    var base = refSize * (width * widthSlack) / widestAtRef;
    var pitch = height / lines;
    // A short room: shrink the glyphs rather than crowd the lines.
    if (pitch < base * minPitchFactor) base = pitch / minPitchFactor;
    // A page with fewer lines may be spread wider than a full one.
    final spread = lines < 15 ? 15 / lines : 1.0;
    final maxPitch = base * maxPitchFactor * spread;
    if (pitch > maxPitch) pitch = maxPitch;
    final top = (height - pitch * lines) / 2;

    // The room the glyphs have to grow in: the widest line may give up its
    // gaps down to [tightGapEm], and the lines may not get closer than
    // [minPitchFactor] (the grid above is not touched by the size).
    final tight = tightestAtRef;
    final byWidth = tight == null || tight <= 0
        ? base
        : refSize * (width * widthSlack) / tight;
    final byPitch = pitch / minPitchFactor;
    final ceiling = byWidth < byPitch ? byWidth : byPitch;
    final maxScale = ceiling > base ? ceiling / base : 1.0;

    final wanted = scale.isNaN ? 1.0 : scale;
    final applied = wanted < floorScale
        ? floorScale
        : (wanted > maxScale ? maxScale : wanted);
    return MushafFit(
      fontSize: base * applied,
      pitch: pitch,
      top: top < 0 ? 0 : top,
      baseFontSize: base,
      maxScale: maxScale,
    );
  }
}
