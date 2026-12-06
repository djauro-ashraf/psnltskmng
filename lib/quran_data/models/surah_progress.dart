import 'package:personaltskmng/domain/reference/quran_divisions.dart';

/// Where the reader stopped in each surah: one ayah per surah, so entering a
/// surah can offer to skip to it. Kept apart from "Continue reading" (the one
/// last place of all): this one remembers every surah the reader has moved in.
///
/// Immutable and pure Dart. At most 114 entries, kept as `2:142,3:5` (sorted by
/// surah), a few hundred characters at most.
final class SurahProgress {
  const SurahProgress([this._ayahs = const {}]);

  /// Surah number to the ayah number the reader stopped at.
  final Map<int, int> _ayahs;

  bool get isEmpty => _ayahs.isEmpty;

  int get length => _ayahs.length;

  /// Where the reader stopped in [surah]; null when they have not moved in it.
  AyahRef? lastIn(int surah) {
    final ayah = _ayahs[surah];
    return ayah == null ? null : AyahRef(surah, ayah);
  }

  /// The place to offer when the reader enters [surah]: where they stopped, if
  /// that is worth skipping to. Not the first ayah (nothing to skip), and not
  /// the last one (the surah was finished: reading it again starts at its
  /// beginning).
  AyahRef? suggestionFor(int surah) {
    final at = lastIn(surah);
    if (at == null) return null;
    if (at.ayah <= 1 || at.ayah >= QuranDivisions.ayahCountOf(surah)) {
      return null;
    }
    return at;
  }

  /// This progress with the surah of every ayah of [places] set to that ayah
  /// (the later one wins when two are in the same surah). Places that do not
  /// exist are left out. Returns `this` when nothing changed.
  SurahProgress withPlaces(Iterable<AyahRef> places) {
    Map<int, int>? next;
    for (final place in places) {
      if (!place.isValid) continue;
      if ((next ?? _ayahs)[place.surah] == place.ayah) continue;
      next ??= Map<int, int>.of(_ayahs);
      next[place.surah] = place.ayah;
    }
    return next == null ? this : SurahProgress(Map.unmodifiable(next));
  }

  /// This progress without [surah].
  SurahProgress without(int surah) {
    if (!_ayahs.containsKey(surah)) return this;
    return SurahProgress(Map.unmodifiable(Map<int, int>.of(_ayahs)..remove(surah)));
  }

  /// `2:142,3:5`; empty text for nothing.
  String encode() {
    final surahs = _ayahs.keys.toList()..sort();
    return [for (final s in surahs) '$s:${_ayahs[s]}'].join(',');
  }

  /// Reads what [encode] wrote. Anything that is not an ayah that exists is
  /// left out, so a damaged value costs only the damaged part.
  static SurahProgress decode(String? text) {
    if (text == null || text.trim().isEmpty) return const SurahProgress();
    final map = <int, int>{};
    for (final part in text.split(',')) {
      final ref = AyahRef.tryParse(part);
      if (ref != null) map[ref.surah] = ref.ayah;
    }
    return map.isEmpty
        ? const SurahProgress()
        : SurahProgress(Map.unmodifiable(map));
  }

  @override
  bool operator ==(Object other) =>
      other is SurahProgress &&
      other._ayahs.length == _ayahs.length &&
      _ayahs.entries.every((e) => other._ayahs[e.key] == e.value);

  @override
  int get hashCode => Object.hashAll(
    (_ayahs.entries.toList()..sort((a, b) => a.key.compareTo(b.key))).map(
      (e) => Object.hash(e.key, e.value),
    ),
  );
}
