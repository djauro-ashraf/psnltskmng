import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:personaltskmng/core/constants/app_routes.dart';
import 'package:personaltskmng/core/constants/app_spacing.dart';
import 'package:personaltskmng/features/browse/browse.dart';
import 'package:personaltskmng/quran_data/controller/quran_prefs.dart';
import 'package:personaltskmng/quran_data/models/reader_entry.dart';
import 'package:personaltskmng/shared/extensions/l10n_x.dart';
import 'package:personaltskmng/shared/widgets/division_labels.dart';

/// The way into the Quran from Today, at the top of the screen: **Read the
/// Quran** opens Browse (the surahs, the juz, the pages), and **Continue
/// reading** goes back to the last place read, in the view it was read in (the
/// same place the Continue row of Browse goes to). Continue is there once
/// something has been read.
///
/// It reads only [lastReadProvider], so it is rebuilt only when the place
/// changes, never when the log does.
class ReadQuranCard extends ConsumerWidget {
  const ReadQuranCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final last = ref.watch(lastReadProvider);

    final browse = FilledButton.tonalIcon(
      onPressed: () => context.go(AppRoutes.browse),
      icon: const Icon(Icons.menu_book_rounded),
      label: Text(l10n.todayReadQuran),
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Card(
        color: scheme.primaryContainer.withValues(alpha: 0.5),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: last == null
              ? browse
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ContinueButton(last: last),
                    const SizedBox(height: AppSpacing.sm),
                    browse,
                  ],
                ),
        ),
      ),
    );
  }
}

/// "Continue reading" with the place under it (`2:142 · Words`).
class _ContinueButton extends StatelessWidget {
  const _ContinueButton({required this.last});

  final LastRead last;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return FilledButton(
      onPressed: () =>
          context.go(BrowsePaths.readAyah(last.ayah, view: last.view)),
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(64),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.play_arrow_rounded, size: 28),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.todayContinueReading,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
                Text(
                  l10n.todayContinueDetail(
                    last.ayah.key,
                    quranViewLabel(l10n, last.view),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: scheme.onPrimary.withValues(alpha: 0.8),
          ),
        ],
      ),
    );
  }
}
