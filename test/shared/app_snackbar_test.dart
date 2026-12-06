import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personaltskmng/shared/widgets/app_snackbar.dart';

/// The Undo message of a log must go away on its own: Flutter keeps a snack bar
/// that has an action on screen until it is tapped, unless it is told not to.
///
/// NOT RUN: written without being able to run Flutter.
Future<ScaffoldMessengerState> _open(WidgetTester tester) async {
  await tester.pumpWidget(
    const MaterialApp(home: Scaffold(body: SizedBox.expand())),
  );
  return ScaffoldMessenger.of(tester.element(find.byType(Scaffold)));
}

/// The message is on screen and its timer has started (the timer starts once
/// the message has finished sliding in, on the frame after that).
Future<void> _shown(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump();
}

void main() {
  testWidgets('a message with an Undo goes away by itself', (tester) async {
    final messenger = await _open(tester);
    var undone = 0;
    showUndoSnackBar(
      messenger,
      message: 'Logged 12 ayahs',
      actionLabel: 'Undo',
      onAction: () => undone++,
    );
    await _shown(tester);
    expect(find.text('Logged 12 ayahs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Still there while the time is not up ...
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Logged 12 ayahs'), findsOneWidget);

    // ... and gone after it, without anybody touching it.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Logged 12 ayahs'), findsNothing);
    expect(undone, 0);
  });

  testWidgets('the Undo still works while the message is there', (tester) async {
    final messenger = await _open(tester);
    var undone = 0;
    showUndoSnackBar(
      messenger,
      message: 'Logged',
      actionLabel: 'Undo',
      onAction: () => undone++,
    );
    await _shown(tester);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(undone, 1);
    expect(find.text('Logged'), findsNothing);
  });

  testWidgets('a new message takes the place of the one on screen', (
    tester,
  ) async {
    final messenger = await _open(tester);
    showUndoSnackBar(
      messenger,
      message: 'First',
      actionLabel: 'Undo',
      onAction: () {},
    );
    await tester.pump();
    showUndoSnackBar(
      messenger,
      message: 'Second',
      actionLabel: 'Undo',
      onAction: () {},
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);

    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Second'), findsNothing);
  });

  testWidgets('a plain message goes away too', (tester) async {
    final messenger = await _open(tester);
    showTimedSnackBar(messenger, const SnackBar(content: Text('Saved')));
    await _shown(tester);
    expect(find.text('Saved'), findsOneWidget);

    await tester.pump(kSnackBarShort + const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });
}
