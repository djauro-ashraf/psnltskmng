import 'package:flutter/material.dart';
import 'package:personaltskmng/core/errors/failure.dart';
import 'package:personaltskmng/shared/extensions/failure_x.dart';
import 'package:personaltskmng/shared/extensions/l10n_x.dart';

/// How long a plain message stays.
const Duration kSnackBarShort = Duration(seconds: 4);

/// How long a message with an action (an Undo) stays. Long enough to read it
/// and reach the button, short enough not to sit over the screen.
const Duration kSnackBarWithAction = Duration(seconds: 6);

void showAppSnackBar(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  final messenger = ScaffoldMessenger.of(context);
  final scheme = Theme.of(context).colorScheme;
  showTimedSnackBar(
    messenger,
    SnackBar(
      backgroundColor: isError ? scheme.errorContainer : null,
      content: Text(
        message,
        style: isError ? TextStyle(color: scheme.onErrorContainer) : null,
      ),
    ),
  );
}

void showFailureSnackBar(BuildContext context, Failure failure) {
  showAppSnackBar(context, failure.localized(context.l10n), isError: true);
}

/// A message with an action (Undo...) that goes away on its own.
///
/// Flutter keeps a snack bar that has an action on screen until the action or
/// the close icon is tapped (`SnackBar.persist` is true by default then), which
/// is why an Undo used to stay for ever. This one leaves after [duration].
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showUndoSnackBar(
  ScaffoldMessengerState messenger, {
  required String message,
  required String actionLabel,
  required VoidCallback onAction,
  Duration duration = kSnackBarWithAction,
}) => showTimedSnackBar(
  messenger,
  SnackBar(
    content: Text(message, maxLines: 2, overflow: TextOverflow.ellipsis),
    action: SnackBarAction(label: actionLabel, onPressed: onAction),
  ),
  duration: duration,
);

/// Shows [snackBar] in place of the one on screen, and takes it away after
/// [duration]: the snack bar is made with `persist: false`, which is what lets
/// one that has an action time out (Flutter 3.29 and later keep such a snack
/// bar on screen until the action or the close icon is tapped, unless told
/// otherwise). With a screen reader's navigation on, Flutter still keeps an
/// action snack bar up on purpose, so the button stays reachable.
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTimedSnackBar(
  ScaffoldMessengerState messenger,
  SnackBar snackBar, {
  Duration duration = kSnackBarShort,
}) {
  messenger.hideCurrentSnackBar();
  return messenger.showSnackBar(
    SnackBar(
      content: snackBar.content,
      backgroundColor: snackBar.backgroundColor,
      action: snackBar.action,
      behavior: snackBar.behavior,
      duration: duration,
      persist: false,
    ),
  );
}
