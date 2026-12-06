import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:personaltskmng/domain/reference/quran_divisions.dart';
import 'package:personaltskmng/features/browse/browse.dart';
import 'package:personaltskmng/features/today/presentation/widgets/read_quran_card.dart';
import 'package:personaltskmng/quran_data/controller/quran_prefs.dart';

import '../../support/reader_harness.dart';

/// The way into the Quran at the top of Today: Read the Quran (to Browse) and
/// Continue reading (to the last place, in the view it was read in).
///
/// The card is the real one; the router around it has one route (the card) and
/// an error page that says where a tap went (`AT /browse`).
///
/// NOT RUN: written without being able to run Flutter.
Future<void> _open(WidgetTester tester, {MemoryQuranPrefsStore? prefs}) async {
  useWindow(tester, const Size(500, 900));
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(
          body: SingleChildScrollView(child: ReadQuranCard()),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: Center(child: Text('AT ${state.uri}')),
    ),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(testApp(router: router, prefs: prefs));
  await tester.pumpAndSettle();
}

void main() {
  testReader('before anything was read there is only the way to Browse', (
    tester,
  ) async {
    await _open(tester);

    expect(find.text('Read the Quran'), findsOneWidget);
    expect(find.text('Continue reading'), findsNothing);
  });

  testReader('Read the Quran goes to Browse', (tester) async {
    await _open(tester);

    await tester.tap(find.text('Read the Quran'));
    await tester.pumpAndSettle();

    expect(find.text('AT /browse'), findsOneWidget);
  });

  testReader('once something was read, Continue says where and in which view', (
    tester,
  ) async {
    await _open(
      tester,
      prefs: MemoryQuranPrefsStore({QuranPrefKeys.lastRead: '2:142|words'}),
    );

    expect(find.text('Continue reading'), findsOneWidget);
    expect(find.text('2:142 · Words'), findsOneWidget);
    // Both ways in are there.
    expect(find.text('Read the Quran'), findsOneWidget);
  });

  testReader('Continue goes to the last place, in the view it was read in', (
    tester,
  ) async {
    await _open(
      tester,
      prefs: MemoryQuranPrefsStore({QuranPrefKeys.lastRead: '114:1|mushaf'}),
    );

    await tester.tap(find.text('Continue reading'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'AT ${BrowsePaths.readAyah(const AyahRef(114, 1), view: QuranView.mushaf)}',
      ),
      findsOneWidget,
    );
  });

  testReader('a place that is not a place is as if nothing was read', (
    tester,
  ) async {
    await _open(
      tester,
      prefs: MemoryQuranPrefsStore({QuranPrefKeys.lastRead: '2:287|words'}),
    );

    expect(find.text('Continue reading'), findsNothing);
    expect(find.text('Read the Quran'), findsOneWidget);
  });
}
