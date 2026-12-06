import 'package:flutter_test/flutter_test.dart';
import 'package:personaltskmng/domain/reference/quran_divisions.dart';
import 'package:personaltskmng/quran_data/models/surah_progress.dart';

void main() {
  group('SurahProgress', () {
    test('starts empty and has no place for any surah', () {
      const progress = SurahProgress();
      expect(progress.isEmpty, isTrue);
      expect(progress.lastIn(2), isNull);
      expect(progress.suggestionFor(2), isNull);
      expect(progress.encode(), '');
    });

    test('keeps one place per surah; the later one wins', () {
      final progress = const SurahProgress().withPlaces([
        const AyahRef(2, 142),
        const AyahRef(3, 5),
        const AyahRef(2, 200),
      ]);
      expect(progress.length, 2);
      expect(progress.lastIn(2), const AyahRef(2, 200));
      expect(progress.lastIn(3), const AyahRef(3, 5));
    });

    test('places that do not exist are left out', () {
      final progress = const SurahProgress().withPlaces([
        const AyahRef(2, 287),
        const AyahRef(115, 1),
        const AyahRef(1, 0),
      ]);
      expect(progress.isEmpty, isTrue);
    });

    test('nothing that changes nothing makes a new progress', () {
      final progress = const SurahProgress().withPlaces([const AyahRef(2, 142)]);
      expect(identical(progress.withPlaces([const AyahRef(2, 142)]), progress), isTrue);
      expect(identical(progress.without(5), progress), isTrue);
    });

    test('is written as 2:142,3:5 sorted by surah, and read back', () {
      final progress = const SurahProgress().withPlaces([
        const AyahRef(3, 5),
        const AyahRef(2, 142),
      ]);
      expect(progress.encode(), '2:142,3:5');
      expect(SurahProgress.decode('2:142,3:5'), progress);
    });

    test('a damaged value costs only the damaged part', () {
      final progress = SurahProgress.decode('2:142,oops,3:999,4:3, 5:6 ');
      expect(progress.lastIn(2), const AyahRef(2, 142));
      expect(progress.lastIn(4), const AyahRef(4, 3));
      expect(progress.lastIn(5), const AyahRef(5, 6));
      expect(progress.lastIn(3), isNull);
      expect(SurahProgress.decode(null).isEmpty, isTrue);
      expect(SurahProgress.decode('  ').isEmpty, isTrue);
      expect(SurahProgress.decode('nothing').isEmpty, isTrue);
    });

    test('without forgets one surah', () {
      final progress = SurahProgress.decode('2:142,3:5').without(2);
      expect(progress.lastIn(2), isNull);
      expect(progress.lastIn(3), const AyahRef(3, 5));
    });

    test('two progresses with the same places are equal', () {
      expect(SurahProgress.decode('2:142,3:5'), SurahProgress.decode('3:5,2:142'));
      expect(
        SurahProgress.decode('2:142').hashCode,
        SurahProgress.decode('2:142').hashCode,
      );
      expect(SurahProgress.decode('2:142'), isNot(SurahProgress.decode('2:143')));
    });

    group('what is worth offering when a surah is entered', () {
      test('a place in the middle is', () {
        expect(
          SurahProgress.decode('2:142').suggestionFor(2),
          const AyahRef(2, 142),
        );
      });

      test('the first ayah is not: there is nothing to skip', () {
        expect(SurahProgress.decode('2:1').suggestionFor(2), isNull);
      });

      test('the last ayah is not: the surah was finished', () {
        expect(SurahProgress.decode('2:286').suggestionFor(2), isNull);
        expect(SurahProgress.decode('2:285').suggestionFor(2), const AyahRef(2, 285));
      });

      test('a place in another surah is not', () {
        expect(SurahProgress.decode('3:50').suggestionFor(2), isNull);
      });
    });
  });
}
