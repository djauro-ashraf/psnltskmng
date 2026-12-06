import 'package:flutter/material.dart';
import 'package:personaltskmng/core/constants/app_spacing.dart';
import 'package:personaltskmng/domain/reference/quran_divisions.dart';
import 'package:personaltskmng/shared/extensions/l10n_x.dart';

/// The small suggestion that shows for a few seconds when a surah is entered
/// and the reader had stopped somewhere in it: "You stopped at 2:142 · Skip to
/// it". It is only a picture of [place] (null: nothing shows); the reader owns
/// the timer that takes it away, and what a tap does.
///
/// It fades in and out (with no motion at all when the system asks for less).
class ResumeChip extends StatelessWidget {
  const ResumeChip({
    super.key,
    required this.place,
    required this.onAccept,
    required this.onDismiss,
  });

  final AyahRef? place;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final at = place;
    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 180),
      child: at == null
          ? const SizedBox.shrink(key: ValueKey<String>('no-resume'))
          : Center(
              key: ValueKey<String>('resume-${at.key}'),
              heightFactor: 1,
              child: _Chip(place: at, onAccept: onAccept, onDismiss: onDismiss),
            ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.place,
    required this.onAccept,
    required this.onDismiss,
  });

  final AyahRef place;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Material(
        color: scheme.inverseSurface,
        elevation: 4,
        shape: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: AppSpacing.lg,
            end: AppSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  l10n.readerResumeTitle(place.key),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onInverseSurface,
                  ),
                ),
              ),
              TextButton(
                onPressed: onAccept,
                style: TextButton.styleFrom(
                  foregroundColor: scheme.inversePrimary,
                  minimumSize: const Size(48, 44),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                ),
                child: Text(l10n.readerResumeAction),
              ),
              IconButton(
                tooltip: l10n.readerResumeDismiss,
                onPressed: onDismiss,
                icon: Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: scheme.onInverseSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
