import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personaltskmng/core/constants/app_spacing.dart';
import 'package:personaltskmng/domain/reference/quran_divisions.dart';
import 'package:personaltskmng/features/browse/presentation/widgets/ayah_copy_sheet.dart';
import 'package:personaltskmng/mushaf/controller/mushaf_providers.dart';
import 'package:personaltskmng/mushaf/data/mushaf_source.dart';
import 'package:personaltskmng/mushaf/models/mushaf_page.dart';
import 'package:personaltskmng/mushaf/models/page_ticks.dart';
import 'package:personaltskmng/quran_data/controller/auto_read_provider.dart';
import 'package:personaltskmng/quran_data/controller/quran_providers.dart';
import 'package:personaltskmng/quran_data/controller/tafsir_providers.dart';
import 'package:personaltskmng/quran_data/models/ayah_copy.dart';
import 'package:personaltskmng/shared/extensions/l10n_x.dart';
import 'package:personaltskmng/shared/widgets/app_snackbar.dart';
import 'package:personaltskmng/shared/widgets/mushaf_metrics.dart';
import 'package:personaltskmng/shared/widgets/mushaf_page_view.dart';
import 'package:personaltskmng/shared/widgets/text_flow.dart';

/// A request to put the Mushaf on a page, and to tint the line of an ayah on it
/// (the jump of the Go to sheet). A new object each time, so asking for the same
/// page twice works.
final class MushafJump {
  MushafJump(this.page, {this.ayah});

  final int page;

  /// The ayah (`2:255`) whose first line on the page is tinted for a moment.
  final String? ayah;
}

/// The Mushaf side of the reader: the pages as printed, swiped like a book (with
/// the text running right to left, page 1 is on the right).
///
/// - **Nothing stops the swiping.** A swipe goes to the next page or the one
///   before, wherever the reader came in (a surah, a juz, a range): there is no
///   wall and no card at the end of a unit. The first and the last page of the
///   Quran are the only ends.
/// - **Swiping is made cheap before it is made pretty.** The pages around the
///   one in front of the reader (two each side) are loaded and measured ahead,
///   so a turned page is there at once and never a spinner; the page next to it
///   is already built (`allowImplicitScrolling`), so no page is built in the
///   middle of a drag; and turning a page changes no state of the screen (only
///   the strips that show the page number are told), so nothing is laid out
///   again halfway through the animation. The pager settles with a quicker
///   spring than the default one.
/// - A tap on a word selects its ayah: its words are tinted and a small bar
///   offers Tafsir (only once a tafsir is downloaded), Words and Copy. A tap on
///   the empty room of the page (or its margin) still clears and brings back the
///   top bar ([onToggleBar]) and also closes the selection.
/// - A jump tints the line of the ayah for 1.5 s (still, with "reduce motion").
/// - Auto-read is driven by a slow timer (four times a second), not by a frame
///   callback: it only has to move a thin line and turn a page now and then.
class MushafReader extends ConsumerStatefulWidget {
  const MushafReader({
    super.key,
    required this.jump,
    required this.onPage,
    required this.onOpenWords,
    required this.onTafsir,
    this.onAskAi,
    required this.onToggleBar,
  });

  final MushafJump jump;

  /// The page in front of the reader changed (by a swipe or by auto-read; a
  /// jump asked for through [jump] is not reported back).
  final void Function(int page) onPage;

  /// "Words" in the selection bar: read this ayah in Words.
  final void Function(AyahRef ayah) onOpenWords;

  /// "Tafsir" in the selection bar.
  final void Function(AyahRef ayah) onTafsir;

  /// "Ask AI" in the selection bar.
  final void Function(AyahRef ayah)? onAskAi;

  final VoidCallback onToggleBar;

  /// How many pages each side of the one in view are kept loaded.
  static const int preloadReach = 2;

  @override
  ConsumerState<MushafReader> createState() => _MushafReaderState();
}

class _MushafReaderState extends ConsumerState<MushafReader> {
  late final PageController _controller;
  late int _page;
  String? _selected;
  String? _highlight;
  Timer? _highlightTimer;

  // Auto-read: a timer, not a ticker. It wakes the app four times a second
  // while it plays and not at all otherwise.
  static const Duration _autoReadStep = Duration(milliseconds: 250);
  Timer? _autoReadTimer;
  final Stopwatch _autoReadClock = Stopwatch();
  int _lastTickMs = 0;
  Duration _dwellElapsed = Duration.zero;

  // How much of the page's time has passed (the thin line at the bottom). A
  // notifier, so a tick of the clock repaints the line, not the pager.
  final ValueNotifier<double> _dwellProgress = ValueNotifier<double>(0);
  bool _nextPagePreloaded = false;

  // A finger is on the pager: the page is being turned by hand, the clock waits.
  bool _touching = false;

  // The pages kept loaded around the one in view: what keeps their providers
  // alive (they are dropped as soon as nothing listens).
  final Map<int, List<ProviderSubscription<Object?>>> _kept = {};

  // The widgets of the pages that are not the one in view. A page that is not
  // in view has nothing to show of a selection or a tint, so it is the same
  // object each time the pager asks: a tap on a word rebuilds the page in view
  // and leaves the others alone.
  final Map<int, Widget> _idlePages = {};

  @override
  void initState() {
    super.initState();
    _page = widget.jump.page.clamp(1, MushafPage.pageCount);
    _controller = PageController(initialPage: _page - 1);
    _startHighlight(widget.jump.ayah);
    _keepAround(_page);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ref.read(autoReadProvider).playing) {
        _updateAutoReadTimer(true);
      }
    });
  }

  @override
  void didUpdateWidget(covariant MushafReader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.jump == oldWidget.jump) return;
    // A jump (the Go to sheet, the arrows of the reading line): the pager opens
    // on the page without a page change of its own being reported.
    _page = widget.jump.page.clamp(1, MushafPage.pageCount);
    _selected = null;
    _resetDwell();
    _startHighlight(widget.jump.ayah);
    _keepAround(_page);
    final index = _page - 1;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _controller.hasClients) _controller.jumpToPage(index);
    });
  }

  @override
  void dispose() {
    _autoReadTimer?.cancel();
    _highlightTimer?.cancel();
    _dwellProgress.dispose();
    _controller.dispose();
    _kept.clear();
    _idlePages.clear();
    super.dispose();
  }

  // -- pages kept ready ---------------------------------------------------------

  /// Keeps the pages around [center] loaded (and their lines measured), and lets
  /// the ones that are out of reach go. A page turned to is then already there,
  /// and a page turned back to is still there.
  void _keepAround(int center) {
    final first = math.max(1, center - MushafReader.preloadReach);
    final last = math.min(
      MushafPage.pageCount,
      center + MushafReader.preloadReach,
    );
    _idlePages.removeWhere((page, _) => page < first || page > last);
    _kept.removeWhere((page, subscriptions) {
      final outside = page < first || page > last;
      if (outside) {
        for (final subscription in subscriptions) {
          subscription.close();
        }
      }
      return outside;
    });
    for (var page = first; page <= last; page++) {
      if (_kept.containsKey(page)) continue;
      _kept[page] = [
        ref.listenManual<AsyncValue<MushafPageResult>>(
          mushafPageProvider(page),
          (previous, next) => _measureAhead(next),
          fireImmediately: true,
        ),
        ref.listenManual<AsyncValue<List<PageTick>>>(
          pageTicksProvider(page),
          (previous, next) {},
        ),
      ];
    }
  }

  Widget _pageWidget(int page) {
    if (page == _page) return _buildPage(page, current: true);
    return _idlePages[page] ??= _buildPage(page, current: false);
  }

  Widget _buildPage(int page, {required bool current}) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: _onEmptyTap,
    child: MushafPageView(
      page: page,
      selectedAyah: current ? _selected : null,
      highlightAyah: current ? _highlight : null,
      onAyahTap: (ayah) {
        ref.read(autoReadProvider.notifier).pause();
        setState(() => _selected = ayah);
      },
    ),
  );

  /// A page has loaded: its glyphs are measured now (once, and kept), so the
  /// frame that draws it has nothing left to measure.
  void _measureAhead(AsyncValue<MushafPageResult> loaded) {
    final result = loaded.value;
    if (result is! MushafReady) return;
    MushafMetrics.of(
      result.page,
      result.fontFamily,
      ref.read(mushafTextFontProvider).value,
    );
  }

  // -- auto-read ------------------------------------------------------------------

  // The clock starts again. It does not touch the line at the bottom: this is
  // also called while the widget is being updated (a jump), where a listener
  // must not be told; the next tick draws the line again.
  void _resetDwell() {
    _dwellElapsed = Duration.zero;
    _nextPagePreloaded = false;
  }

  int _wordCountForPage(int page) {
    final pageData = ref.read(mushafPageProvider(page)).value;
    if (pageData is MushafReady) {
      var count = 0;
      for (final line in pageData.page.lines) {
        count += line.words.length;
      }
      return count > 0 ? count : 128;
    }
    return 128;
  }

  void _updateAutoReadTimer(bool playing) {
    if (playing) {
      if (_autoReadTimer?.isActive ?? false) return;
      _autoReadClock
        ..reset()
        ..start();
      _lastTickMs = 0;
      _autoReadTimer = Timer.periodic(_autoReadStep, (_) => _onAutoReadTick());
    } else {
      _autoReadTimer?.cancel();
      _autoReadTimer = null;
      _autoReadClock.stop();
      _lastTickMs = 0;
      _dwellProgress.value = 0;
    }
  }

  void _onAutoReadTick() {
    if (!mounted) return;
    final now = _autoReadClock.elapsedMilliseconds;
    // A tick that came late (the app was busy) counts for at most this much.
    final dtMs = math.min(now - _lastTickMs, 600);
    _lastTickMs = now;
    if (dtMs <= 0) return;

    final autoRead = ref.read(autoReadProvider);
    if (!autoRead.playing) {
      _updateAutoReadTimer(false);
      return;
    }
    if (_touching) return;

    final words = _wordCountForPage(_page);
    final totalDwellMs = math.max(
      1,
      autoRead.pacer.pageDwell(words).inMilliseconds,
    );

    _dwellElapsed += Duration(milliseconds: dtMs);
    final progress = (_dwellElapsed.inMilliseconds / totalDwellMs).clamp(
      0.0,
      1.0,
    );

    if (progress >= 0.8 && !_nextPagePreloaded) {
      _nextPagePreloaded = true;
      if (_page < MushafPage.pageCount) {
        unawaited(ref.read(mushafPageProvider(_page + 1).future));
      }
    }

    if (progress >= 1.0) {
      _dwellElapsed = Duration.zero;
      _nextPagePreloaded = false;
      if (_page >= MushafPage.pageCount) {
        ref.read(autoReadProvider.notifier).pause();
      } else if (_controller.hasClients) {
        unawaited(
          _controller.nextPage(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
          ),
        );
      }
      _dwellProgress.value = 0;
    } else {
      _dwellProgress.value = progress;
    }
  }

  // -- the page in view -------------------------------------------------------------

  void _startHighlight(String? ayah) {
    _highlightTimer?.cancel();
    _highlight = ayah;
    if (ayah == null) return;
    _highlightTimer = Timer(const Duration(milliseconds: 1700), () {
      if (mounted) setState(() => _highlight = null);
    });
  }

  /// The pager settled past the middle of a page. Nothing here may be heavy or
  /// rebuild the pager: it runs while the pages are still moving.
  void _onPageChanged(int index) {
    _resetDwell();
    _dwellProgress.value = 0;
    final page = index + 1;
    if (page == _page) return;
    _page = page;
    // Only a selection (it belongs to the page it was made on) needs the
    // screen to be built again.
    if (_selected != null) setState(() => _selected = null);
    _keepAround(page);
    widget.onPage(page);
  }

  void _onEmptyTap() {
    if (_selected != null) setState(() => _selected = null);
    widget.onToggleBar();
  }

  Future<void> _copy(AyahRef ayah) async {
    final l10n = context.l10n;
    try {
      final words = await ref.read(surahWordsProvider(ayah.surah).future);
      final text = words == null || ayah.ayah > words.length
          ? ayah.key
          : AyahCopy.build([
              AyahCopyInput(ayah: words[ayah.ayah - 1]),
            ], CopyRecipe.arabicOnly).text;
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) showAppSnackBar(context, l10n.readerCopied);
    } catch (_) {
      if (mounted) showAppSnackBar(context, l10n.mushafBroken, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<bool>(
      autoReadProvider.select((s) => s.playing),
      (prev, next) => _updateAutoReadTimer(next),
    );

    final tafsirOn = ref.watch(
      tafsirSourcesProvider.select((v) => v.value?.isNotEmpty ?? false),
    );
    final selected = _selected == null ? null : AyahRef.tryParse(_selected!);
    return Stack(
      children: [
        Listener(
          onPointerDown: (_) => _touching = true,
          onPointerUp: (_) => _touching = false,
          onPointerCancel: (_) => _touching = false,
          child: PageView.builder(
            reverse: context.textRunsRightToLeft,
            controller: _controller,
            // The whole Quran: a swipe always has a next page and a previous
            // one, wherever the reader came in.
            itemCount: MushafPage.pageCount,
            // The page next to the one in view is built before it is needed.
            allowImplicitScrolling: true,
            physics: _SnappyPagePhysics(
              parent: ScrollConfiguration.of(context).getScrollPhysics(context),
            ),
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) => _pageWidget(index + 1),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ValueListenableBuilder<double>(
            valueListenable: _dwellProgress,
            builder: (context, progress, _) => progress <= 0
                ? const SizedBox.shrink()
                : SizedBox(
                    height: 3,
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
          ),
        ),
        if (selected != null)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: _SelectionBar(
                ayah: selected,
                tafsir: tafsirOn ? () => widget.onTafsir(selected) : null,
                onWords: () => widget.onOpenWords(selected),
                onCopy: () => unawaited(_copy(selected)),
                onCopySheet: () => showAyahCopySheet(
                  context,
                  ayah: selected,
                  onAskAi: widget.onAskAi,
                ),
                onAskAi: widget.onAskAi != null
                    ? () => widget.onAskAi!(selected)
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}

/// The pager's physics: the platform's (bouncing or glowing at the two ends of
/// the Quran) with a quicker spring. The default one takes about a third of a
/// second to land a page, which feels like dragging through water when pages are
/// turned one after another; this one lands in about a fifth, without any
/// overshoot.
class _SnappyPagePhysics extends ScrollPhysics {
  const _SnappyPagePhysics({super.parent});

  @override
  _SnappyPagePhysics applyTo(ScrollPhysics? ancestor) =>
      _SnappyPagePhysics(parent: buildParent(ancestor));

  static final SpringDescription _spring = SpringDescription.withDampingRatio(
    mass: 0.5,
    stiffness: 190,
    ratio: 1.0,
  );

  @override
  SpringDescription get spring => _spring;
}

/// The small bar of a selected ayah: Tafsir · Words · Copy. Tafsir is there only
/// once at least one tafsir is downloaded ([tafsir] is null before).
class _SelectionBar extends StatelessWidget {
  const _SelectionBar({
    required this.ayah,
    required this.tafsir,
    required this.onWords,
    required this.onCopy,
    this.onCopySheet,
    this.onAskAi,
  });

  final AyahRef ayah;
  final VoidCallback? tafsir;
  final VoidCallback onWords;
  final VoidCallback onCopy;
  final VoidCallback? onCopySheet;
  final VoidCallback? onAskAi;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final style = TextButton.styleFrom(
      minimumSize: const Size(56, 44),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
    );
    return Material(
      color: scheme.surfaceContainerHigh,
      elevation: 3,
      shape: const StadiumBorder(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Text(
                ayah.key,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (tafsir != null)
              TextButton(
                style: style,
                onPressed: tafsir,
                child: Text(l10n.readerTafsir),
              ),
            TextButton(
              style: style,
              onPressed: onWords,
              child: Text(l10n.quranViewWords),
            ),
            TextButton(
              style: style,
              onPressed: onCopy,
              onLongPress: onCopySheet,
              child: Text(l10n.readerCopy),
            ),
            if (onAskAi != null)
              TextButton(
                style: style,
                onPressed: onAskAi,
                child: Text(l10n.copyItemAskAi),
              ),
          ],
        ),
      ),
    );
  }
}
