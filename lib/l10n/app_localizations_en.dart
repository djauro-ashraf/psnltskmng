// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'QRM Intelligent Planner';

  @override
  String get languageName => 'English';

  @override
  String get navToday => 'Today';

  @override
  String get navSettings => 'Settings';

  @override
  String get dailyPlanTitle => 'Today';

  @override
  String get dailyPlanEmptyTitle => 'What should I do today?';

  @override
  String get dailyPlanEmptyMessage =>
      'Your daily plan will appear here once you create a Q.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsReadingDirectionSection => 'Reading direction';

  @override
  String get settingsReadingDirectionHint =>
      'How the text runs on screen. Right to left puts page 1 on the right, like the book. It applies to the page strips, the Overview cells and the paging in Browse; minutes and other bars are not affected.';

  @override
  String get settingsReadingRightToLeft => 'Right to left';

  @override
  String get settingsReadingLeftToRight => 'Left to right';

  @override
  String get failureStorage =>
      'Something went wrong while saving or loading your data. Please try again.';

  @override
  String get failureNotFound => 'This item could not be found.';

  @override
  String get routeNotFoundTitle => 'Page not found';

  @override
  String get routeNotFoundMessage =>
      'The page you are looking for does not exist.';

  @override
  String get routeNotFoundAction => 'Back to Today';

  @override
  String get valueNone => '—';

  @override
  String get cancel => 'Cancel';

  @override
  String minutesValue(String minutes) {
    return '$minutes min';
  }

  @override
  String pagesSingle(int page) {
    return 'p $page';
  }

  @override
  String pagesRange(int from, int to) {
    return 'p $from - $to';
  }

  @override
  String chLabelOne(int ch) {
    return 'ch $ch';
  }

  @override
  String chLabelRun(int first, int last) {
    return 'ch $first - $last';
  }

  @override
  String chSegmentText(String label, String pages) {
    return '$label, $pages';
  }

  @override
  String chFromBeginning(int ch, int first) {
    return 'ch $ch, from its beginning (p $first)';
  }

  @override
  String chFromBeginningTo(int ch, int first, int last) {
    return 'ch $ch, from its beginning (p $first) to p $last';
  }

  @override
  String get todayStorageError => 'Could not save. Please try again.';

  @override
  String get todayNothingToPlan =>
      'Nothing to plan yet. Tap Log session to record what you studied.';

  @override
  String get summaryBudget => 'Budget';

  @override
  String get summaryPlan => 'Plan';

  @override
  String get summaryDone => 'Done';

  @override
  String get summaryLeft => 'Left';

  @override
  String summaryBudgetSplit(String base, String extra) {
    return '$base min + $extra min added';
  }

  @override
  String get planMake => 'Make a plan';

  @override
  String get planAddTime => 'Add time';

  @override
  String planAddTimeOption(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get proposalTitle => 'Latest plan';

  @override
  String proposalSource(String source) {
    return 'Source: $source';
  }

  @override
  String get proposalSourceRuleBased => 'Rule-based planner';

  @override
  String get proposalEmpty => 'This plan has no operations.';

  @override
  String proposalAtRisk(String pages) {
    return 'At risk tonight if nothing more is done: $pages';
  }

  @override
  String proposalNotIncluded(int count) {
    return 'Not included ($count)';
  }

  @override
  String get rowDone => 'Done';

  @override
  String get rowMarkDone => 'Done';

  @override
  String get rowMarkNotSuccessful => 'Done, not successful';

  @override
  String get rowMarkPartial => 'Done partly';

  @override
  String get rowMenuNotSuccessful => 'Not successful';

  @override
  String get rowMenuDonePartly => 'Done partly';

  @override
  String get rowMenuTooltip => 'More options';

  @override
  String get partialTitle => 'Done partly';

  @override
  String get partialFrom => 'From';

  @override
  String get partialTo => 'To';

  @override
  String partialChipLabel(int ch, String pages) {
    return 'ch $ch ($pages)';
  }

  @override
  String partialSharedNote(int page, int ch) {
    return 'p $page belongs to ch $ch.';
  }

  @override
  String partialInvalid(int first, int last) {
    return 'Enter pages from $first to $last.';
  }

  @override
  String get partialMergedNote =>
      'This op includes a merged ch. R on a merged ch is all or nothing, so it cannot be done partly. Use Done to log the whole op.';

  @override
  String get partialConfirm => 'Log';

  @override
  String get logSomethingElse => 'Log session';

  @override
  String get logDay => 'Day';

  @override
  String get logDayToday => 'Today';

  @override
  String get logDayYesterday => 'Yesterday';

  @override
  String logDayDaysAgo(int days) {
    return '$days days ago';
  }

  @override
  String logLateNote(String date) {
    return 'Logged on $date. The days since are worked out again with it, and today’s plan is cleared: ask for a new one.';
  }

  @override
  String logLateDone(String date) {
    return 'Logged on $date. Ask for a new plan for today.';
  }

  @override
  String get logOperation => 'Operation';

  @override
  String get logSuccessful => 'Successful';

  @override
  String get logRejected => 'The rules refused this:';

  @override
  String get logConfirm => 'Log';

  @override
  String get logPagesInvalid =>
      'Enter a page number, or ch or s with a number: 12, ch 3, s 5.';

  @override
  String get logRangeHint =>
      'A page number, or ch or s with a number: 12, p 12, ch 3, s 5. Leave To empty to log just the From page, ch or s.';

  @override
  String logResolved(String pages) {
    return 'Logs $pages';
  }

  @override
  String get logRangeBackwards => 'From must not come after To.';

  @override
  String logUnitUnknown(String text, String units) {
    return '“$text” is not a unit. Use $units, or just a number.';
  }

  @override
  String logUnitOutOfRange(String unit, int number, int max) {
    return '$unit $number does not exist: use $unit 1 to $unit $max.';
  }

  @override
  String logUnitUnavailable(String unit, int pages) {
    return '$unit needs the $pages-page Q. Use page numbers instead.';
  }

  @override
  String get loggedTitle => 'Logged today';

  @override
  String get loggedEmpty => 'Nothing logged yet.';

  @override
  String get loggedKindPlanned => 'planned';

  @override
  String get loggedKindPartial => 'partial';

  @override
  String get loggedKindCustom => 'manual';

  @override
  String get loggedNotSuccessful => 'not successful';

  @override
  String get failedTitle => 'Your saved data could not be loaded';

  @override
  String failedMessage(String reason) {
    return '$reason';
  }

  @override
  String get failedStartFresh => 'Start fresh';

  @override
  String get failedConfirmTitle => 'Start fresh?';

  @override
  String get failedConfirmBody =>
      'The damaged file was kept: it was renamed and is still in the app data folder. Starting fresh creates a new, empty Q.';

  @override
  String get setupTitle => 'Set up your Q';

  @override
  String get setupIntro =>
      'Tell the app which pages are in which state today. Pages you do not list are ND.';

  @override
  String get setupMinutes => 'Minutes per day';

  @override
  String get setupRowsTitle => 'Pages already learned';

  @override
  String get setupAddRow => 'Add a row';

  @override
  String setupRowTitle(int n) {
    return 'Row $n';
  }

  @override
  String get setupRemoveRow => 'Remove row';

  @override
  String get setupFrom => 'From page';

  @override
  String get setupTo => 'To page';

  @override
  String get setupState => 'State';

  @override
  String get setupProgress => 'Progress units';

  @override
  String get setupDays => 'Days since last R';

  @override
  String get setupDaysHelp =>
      '0 means reviewed today, so no R is offered for these pages today.';

  @override
  String get setupConsolidated => 'Was in C before';

  @override
  String get setupStart => 'Start';

  @override
  String get setupStartEmpty => 'Start with nothing learned';

  @override
  String get setupBudgetInvalid => 'Minutes per day must be a number above 0.';

  @override
  String get setupSaveFailed => 'Could not save the setup. Please try again.';

  @override
  String setupProblemNumbers(int row) {
    return 'Row $row: enter whole numbers in the fields.';
  }

  @override
  String setupProblemState(int row) {
    return 'Row $row: this state is not allowed.';
  }

  @override
  String setupProblemFromAfterTo(int row) {
    return 'Row $row: the first page is after the last page.';
  }

  @override
  String setupProblemOutOfBounds(int row, int page) {
    return 'Row $row: page $page is outside 1 - 604.';
  }

  @override
  String setupProblemProgressNegative(int row) {
    return 'Row $row: progress cannot be below 0.';
  }

  @override
  String setupProblemProgressTooHigh(int row, int value, int max) {
    return 'Row $row: progress $value is too high (max $max).';
  }

  @override
  String setupProblemProgressNotForState(int row) {
    return 'Row $row: progress units are only for D rows.';
  }

  @override
  String setupProblemDaysNegative(int row) {
    return 'Row $row: days since the last R cannot be below 0.';
  }

  @override
  String setupProblemOverlap(int row, int other) {
    return 'Rows $row and $other overlap.';
  }

  @override
  String setupProblemInvalidQ(String detail) {
    return 'The Q is not valid: $detail';
  }

  @override
  String get navOverview => 'Overview';

  @override
  String get overviewTitle => 'Overview';

  @override
  String get overviewNeedSetup =>
      'Finish the setup on Today first to see your Q.';

  @override
  String overviewMain(String text) {
    return 'Main range: $text';
  }

  @override
  String get overviewNoMain => 'No main range yet.';

  @override
  String overviewNextForward(int page) {
    return 'Next forward M starts at p $page.';
  }

  @override
  String overviewNextBackward(int page, int s, String block) {
    return 'Next backward M starts at p $page (s $s, block $block).';
  }

  @override
  String overviewDRanges(int count) {
    return 'D ranges: $count';
  }

  @override
  String overviewMerged(int count) {
    return 'Merged ch: $count';
  }

  @override
  String get overviewBadgeMerged => 'merged';

  @override
  String sheetPageTitle(int page, String label) {
    return 'p $page: $label';
  }

  @override
  String sheetProgress(int units, int needed) {
    return 'Progress $units of $needed units';
  }

  @override
  String get sheetProgressNone => 'No progress units in this state';

  @override
  String get sheetPrimeYes => 'Prime: yes';

  @override
  String get sheetPrimeNo => 'Prime: no';

  @override
  String sheetLastR(String date, int days) {
    return 'Last R: $date ($days days ago)';
  }

  @override
  String get sheetLastRNone => 'No R yet';

  @override
  String sheetLActive(String date) {
    return 'L active until $date';
  }

  @override
  String sheetNextStep(String date) {
    return 'Next step down without an R: $date';
  }

  @override
  String proposalSourceAi(String name) {
    return 'AI planner ($name)';
  }

  @override
  String get proposalSourceFallback =>
      'Offline fallback (the AI planner did not answer)';

  @override
  String get proposalSourceOffline => 'Offline planner (rules)';

  @override
  String get settingsSave => 'Save';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get settingsSaveFailed => 'Could not save the settings.';

  @override
  String get settingsFixProblems => 'Fix the problems shown to save.';

  @override
  String get settingsPlanningNote =>
      'Changes apply to the next plan. Today’s budget stays; use Add time on Today.';

  @override
  String get settingsDisabled =>
      'Settings are disabled because the stored data could not be loaded.';

  @override
  String get settingsResetAll => 'Reset all';

  @override
  String get settingsResetAllTitle => 'Reset all settings?';

  @override
  String get settingsResetAllBody =>
      'All planning settings go back to their defaults. Nothing is saved until you press Save.';

  @override
  String get settingsResetSection => 'Reset to defaults';

  @override
  String get settingsDiscardTitle => 'Discard changes?';

  @override
  String get settingsDiscardBody => 'You have unsaved changes.';

  @override
  String get settingsDiscard => 'Discard';

  @override
  String get settingsKeepEditing => 'Keep editing';

  @override
  String get settingsSectionBudget => 'Budget';

  @override
  String get settingsSectionExpansion => 'Expansion';

  @override
  String get settingsSectionTime => 'Time';

  @override
  String get settingsSectionShared => 'Shared pages';

  @override
  String get settingsSectionL => 'L';

  @override
  String get settingsSectionPriorities => 'Priorities';

  @override
  String get settingsSectionPlanning => 'Planning and workload';

  @override
  String get settingsSectionAi => 'AI planner';

  @override
  String get stepperLess => 'Less';

  @override
  String get stepperMore => 'More';

  @override
  String get fieldBaseBudget => 'Minutes per day';

  @override
  String get fieldDirectionMode => 'Expansion direction';

  @override
  String get modeBoth => 'Both';

  @override
  String get modeForwardOnly => 'Forward only';

  @override
  String get modeBackwardOnly => 'Backward only';

  @override
  String get fieldExpansionTarget => 'Target pages per period';

  @override
  String get fieldExpansionPeriod => 'Period (days)';

  @override
  String get fieldMaxInRow => 'Max in a row in one direction';

  @override
  String get fieldAllowSameDirection =>
      'Allow the same direction when the opposite is blocked';

  @override
  String get fieldMainTieBreak => 'Main range tie-break';

  @override
  String get tieLowerPages => 'Lower pages';

  @override
  String get tieHigherPages => 'Higher pages';

  @override
  String get fieldTargetPerDirection =>
      'Target per direction (empty = half of the target)';

  @override
  String get fieldCapacityGate => 'Capacity gate';

  @override
  String get fieldAllowBeyondTarget => 'Allow beyond the target';

  @override
  String get fieldMMinutesNd => 'M minutes per ND page';

  @override
  String get fieldMMinutesF3 => 'M minutes per F3 page';

  @override
  String get fieldRStart => 'First R minutes (normal page)';

  @override
  String get fieldPrimeFactor => 'First R factor for prime pages';

  @override
  String get fieldRD3Cap => 'D3 floor (minutes)';

  @override
  String get fieldRCCap => 'C minutes';

  @override
  String get fieldCurve => 'Curve steepness';

  @override
  String get fieldD3Mode => 'D3 mode';

  @override
  String get d3ModeCap => 'Cap';

  @override
  String get d3ModeCont => 'Continue';

  @override
  String get fieldD3Hold => 'D3 hold units';

  @override
  String get sharedOpen => 'Edit shared pages';

  @override
  String sharedCustomCount(int count) {
    return '$count pages with their own share';
  }

  @override
  String sharedProblems(int count) {
    return '$count shared pages have a problem.';
  }

  @override
  String get sharedTitle => 'Shared pages';

  @override
  String sharedChPair(int a, int b) {
    return 'ch $a / ch $b';
  }

  @override
  String sharedSplit(int a, String aShare, int b, String bShare) {
    return 'ch $a gets $aShare, ch $b gets $bShare';
  }

  @override
  String get sharedReset => 'Reset to 0.5';

  @override
  String get fieldLDays => 'L days';

  @override
  String get priorityHint =>
      'Drag to reorder. The first one gets minutes first.';

  @override
  String get workClassRecoverF3 => 'F3 recovery or restart';

  @override
  String get workClassExpand => 'Expansion';

  @override
  String get workClassWorkingSetR => 'Working-set R';

  @override
  String get workClassMaintainC => 'C maintenance';

  @override
  String get fieldMaintainLead => 'C maintenance lead (days)';

  @override
  String get fieldMaxSnapshotGroups => 'Max snapshot groups';

  @override
  String get fieldWeekStartsOn => 'Week starts on';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get fieldProtectMandatory => 'Protect mandatory work';

  @override
  String get fieldCatchUpStretch => 'Catch-up stretch';

  @override
  String get fieldMaxDaily => 'Max minutes per day (empty = no cap)';

  @override
  String get fieldUtilization => 'Utilization';

  @override
  String get aiEnable => 'Use the AI planner';

  @override
  String get aiProviderLabel => 'Provider';

  @override
  String get aiModelLabel => 'Model';

  @override
  String aiModelDefault(String model) {
    return 'Empty = default ($model)';
  }

  @override
  String get aiKeyLabel => 'API key';

  @override
  String get aiKeySave => 'Save key';

  @override
  String get aiKeyRemove => 'Remove key';

  @override
  String get aiKeySaved => 'A key is saved. It is not shown again.';

  @override
  String get aiKeyNone => 'No key saved.';

  @override
  String get aiKeySavedMessage => 'Key saved.';

  @override
  String get aiKeyRemovedMessage => 'Key removed.';

  @override
  String get aiKeyFailed => 'Could not change the key.';

  @override
  String get aiNeedsKey => 'Save a key to use the AI planner.';

  @override
  String get aiOfflineNote =>
      'Without a key, or if the provider fails, no plan is made. Everything else in the app works without it.';

  @override
  String get aiPrivacy =>
      'A plan request sends the provider: your pieces with how many ayahs are in each status, the numbers behind the statuses, the last days of your log, and the wishes you wrote. Nothing else, and never the Quran text.';

  @override
  String get aiModelPickerTitle => 'Choose a model';

  @override
  String get aiModelPickerHint =>
      'Free-plan models. You can also type any model name.';

  @override
  String get aiModelRecommended => 'Recommended';

  @override
  String get aiModelNoteNewest => 'Newest and smartest';

  @override
  String get aiModelNoteBalanced => 'Previous generation, fast and balanced';

  @override
  String get aiModelNoteLight => 'Lightweight, for simple tasks';

  @override
  String get aiModelNoteLargest => 'Largest open model, best reasoning';

  @override
  String get aiModelNoteSmall => 'Smaller and faster';

  @override
  String get aiSavedKeysTitle => 'Saved keys';

  @override
  String get aiSavedKeysDeviceOnly =>
      'Kept on this device only. Never in backups.';

  @override
  String get aiSavedKeysEmpty => 'No saved keys yet.';

  @override
  String get aiSavedKeyAdd => 'Add a key';

  @override
  String get aiSavedKeyNameLabel => 'Name';

  @override
  String get aiSavedKeyReplaces => 'Replaces the saved key with this name.';

  @override
  String get aiSavedKeyDelete => 'Delete';

  @override
  String aiSavedKeyDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get aiSavedKeyDeleteBody =>
      'It is removed from this device. The key in use does not change.';

  @override
  String aiSavedKeyUsing(String name) {
    return 'Using “$name”.';
  }

  @override
  String get fieldAiLowFactor => 'AI plan: low factor';

  @override
  String get fieldAiHighFactor => 'AI plan: high factor';

  @override
  String todayOverBudget(String minutes) {
    return 'This plan is $minutes min over today’s budget';
  }

  @override
  String get navBrowse => 'Browse';

  @override
  String get browseTitle => 'Browse';

  @override
  String get browsePsTitle => 'Pages';

  @override
  String get browseSsTitle => 'Surahs';

  @override
  String get browseChTitle => 'ch';

  @override
  String get browseGroupBy => 'Group by';

  @override
  String get browseGroupNone => 'None';

  @override
  String get browseGroupCh => 'ch';

  @override
  String get browseGroupS => 'Surah';

  @override
  String sLabelOne(int s) {
    return 's $s';
  }

  @override
  String browsePageCount(int count) {
    return '$count pages';
  }

  @override
  String browseTrail(String first, String second) {
    return '$first · $second';
  }

  @override
  String get browseGroupState => 'State';

  @override
  String get browseGroupNotes => 'Notes';

  @override
  String get browseGroupHasNotes => 'Has open notes';

  @override
  String get browseGroupNoNotes => 'No open notes';

  @override
  String browseSCount(int count) {
    return '$count surahs';
  }

  @override
  String browseChCount(int count) {
    return '$count ch';
  }

  @override
  String browseOpenNotes(int count) {
    return '$count open notes';
  }

  @override
  String get infoState => 'State';

  @override
  String get infoComplete => 'Complete';

  @override
  String get infoWorstState => 'Worst state';

  @override
  String get infoAllAtLeastD3 => 'All pages at least D3';

  @override
  String get infoYes => 'Yes';

  @override
  String get infoNo => 'No';

  @override
  String get infoMergedShared => 'Merged ch: shared state';

  @override
  String get infoUnavailable =>
      'The state is not available until your Q is loaded.';

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesAdd => 'Add a note';

  @override
  String get notesEmpty => 'No open notes.';

  @override
  String notesArchiveLink(int count) {
    return 'Archive ($count)';
  }

  @override
  String get notesArchiveTitle => 'Archive';

  @override
  String get notesArchiveEmpty => 'Nothing archived here.';

  @override
  String get notesTodayTitle => 'Notes for what you reviewed';

  @override
  String get noteRemembered => 'I remembered';

  @override
  String get noteRememberedToday =>
      'Remembered today, counted when the day ends';

  @override
  String get noteRestore => 'Restore';

  @override
  String get noteDelete => 'Delete';

  @override
  String get noteDeleteTitle => 'Delete this note?';

  @override
  String get noteDeleteMessage => 'It is deleted for good.';

  @override
  String noteResolvedOn(String date) {
    return 'Remembered 5 days, resolved $date';
  }

  @override
  String get noteAddTitle => 'New note';

  @override
  String get noteAddText => 'Note';

  @override
  String get noteAddPage => 'Page';

  @override
  String noteAddPageOutside(int first, int last) {
    return 'Pick a page from $first to $last';
  }

  @override
  String get noteAddFiledUnder => 'Filed under';

  @override
  String get noteAddSave => 'Add';

  @override
  String get mushafNotInstalled =>
      'The Quran pages are not installed yet. Download them in Quran data.';

  @override
  String get mushafFontMissing =>
      'The font of this page is missing. Download the fonts in Quran data.';

  @override
  String get mushafBroken => 'The data of this page could not be read.';

  @override
  String get quranViewMushaf => 'Mushaf';

  @override
  String get quranViewWords => 'Words';

  @override
  String get wordsNotInstalled =>
      'The words or the page lines are not downloaded yet.';

  @override
  String get wordsNoTranslation =>
      'No translation is downloaded yet. Download one in Quran data.';

  @override
  String get wordsTranslation => 'Translation';

  @override
  String get wordsSectionArabic => 'Arabic';

  @override
  String get wordsSectionWords => 'Word by word';

  @override
  String get quranDataOpen => 'Download the Quran';

  @override
  String get quranDataTitle => 'Quran data';

  @override
  String get quranDataIntro =>
      'Download the Quran once. After that it works without internet.';

  @override
  String get quranDataAddressTitle => 'Where the packs are';

  @override
  String get quranDataAddressHint => 'Address of manifest.json';

  @override
  String get quranDataAddressSave => 'Save and check';

  @override
  String get quranDataNoAddress =>
      'Enter the address of the packs to download the page lines, the words and the translations. The fonts do not need it.';

  @override
  String get quranDataManifestError =>
      'The pack list could not be loaded. Check the address and your connection.';

  @override
  String get quranDataSectionPages => 'Quran pages';

  @override
  String get quranDataSectionText => 'Words and translations';

  @override
  String get quranPackFontsTitle => 'Page fonts';

  @override
  String get quranPackFontsDesc =>
      'The letters of the 604 pages, as in the printed mushaf (604 files).';

  @override
  String get quranPackTextFontTitle => 'Arabic text font';

  @override
  String get quranPackTextFontDesc =>
      'For the surah banners and the Words view (1 file).';

  @override
  String get quranDataDownload => 'Download';

  @override
  String get quranDataCancel => 'Cancel';

  @override
  String get quranDataDelete => 'Delete';

  @override
  String get quranDataDownloaded => 'Downloaded';

  @override
  String get quranDataFailed => 'Download failed:';

  @override
  String get quranDataCredits =>
      'Quran fonts: provided by Quran Foundation. Page lines, words and translations: Quranic Universal Library (Tarteel). Each translation belongs to its translator.';

  @override
  String get settingsQuranData => 'Quran data';

  @override
  String get settingsQuranDataHint =>
      'Download the Quran, its words and translations';

  @override
  String get settingsRestartMemory => 'Restart memory manager';

  @override
  String get settingsRestartMemoryHint =>
      'Set up your Q again and start from there';

  @override
  String get settingsRestartMemoryTitle => 'Restart the memory manager?';

  @override
  String get settingsRestartMemoryBody =>
      'Your Q and today’s plan are replaced. You set up your Q again, as on the first run.\n\nYour notes and settings stay. Make a backup first if you may want the old Q back.';

  @override
  String get settingsRestartMemoryAction => 'Restart';

  @override
  String get settingsRestartMemoryDone =>
      'Memory manager restarted. Set up your Q.';

  @override
  String get settingsRestartMemoryFailed =>
      'Could not restart. Nothing was changed.';

  @override
  String get quranEditionTitle => 'Mushaf print';

  @override
  String get quranEditionV1 => '1405 print (V1)';

  @override
  String get quranEditionV2 => '1421 print (V2)';

  @override
  String get quranEditionNoteV1 =>
      'The classic Madinah print, and the one the app\'s page tables are made for: every surah starts and ends on the page the planner expects.';

  @override
  String get quranEditionNoteV2 =>
      'The newer Madinah print. 36 pages hold different ayahs than in the classic print, so a page number can mean other ayahs than in the planner\'s tables.';

  @override
  String get quranEditionMissing =>
      'The pack list has no page lines for this print yet.';

  @override
  String get wordsFootnote => 'Note';

  @override
  String get browseJuzTitle => 'Juz';

  @override
  String browsePageOne(int page) {
    return 'Page $page';
  }

  @override
  String browsePagesRange(int first, int last) {
    return 'Pages $first–$last';
  }

  @override
  String browseSurahOne(int s) {
    return 'Surah $s';
  }

  @override
  String browseSurahRun(int first, int last) {
    return 'Surahs $first–$last';
  }

  @override
  String get browsePageWord => 'Page';

  @override
  String get browsePageCountOne => '1 page';

  @override
  String get browseSurahCountOne => '1 surah';

  @override
  String get detailsTitle => 'Details';

  @override
  String detailsAyahOf(int ayah, int count) {
    return 'Ayah $ayah of $count';
  }

  @override
  String get detailsRead => 'Read';

  @override
  String get detailsPartsCh => 'Its ch';

  @override
  String get detailsPartsSurahs => 'Its surahs';

  @override
  String get browseHintDetails => 'Tap a row to open it in Details';

  @override
  String get browseHintMushaf => 'Tap a row to read it in the Mushaf';

  @override
  String get browseHintWords => 'Tap a row to read it word by word';

  @override
  String get browseGroupJuz => 'Juz';

  @override
  String browseContinue(String place, String view) {
    return 'Continue: $place · $view';
  }

  @override
  String get browseJuzNeedsLayout =>
      'Download the page lines in Quran data to see the pages of each juz.';

  @override
  String get readerOptionsTitle => 'Reading options';

  @override
  String get readerUnit => 'Unit';

  @override
  String get readerUnitQuran => 'Whole Quran';

  @override
  String get readerUnitChNotInV2 => 'ch is not offered in the 1421 print.';

  @override
  String get readerTranslationOff => 'Off';

  @override
  String get readerSections => 'Ayah sections';

  @override
  String get readerSectionsHint =>
      'Tap the title of a section on any ayah to open or close it on every ayah.';

  @override
  String get readerTextSize => 'Text size';

  @override
  String get readerMushafTextSize => 'Mushaf text size';

  @override
  String get readerMushafTextSizeHint =>
      'Makes the letters of the Mushaf page smaller or bigger. The lines stay exactly where they are, so a page never moves or reflows. How big the letters can get depends on the width of the page: its widest line sets the limit.';

  @override
  String get readerMushafTextSizeReset => 'Normal size';

  @override
  String get readerKeepAwake => 'Keep screen on while reading';

  @override
  String get readerRukuTicks => 'Show ruku ticks';

  @override
  String get goToTitle => 'Go to';

  @override
  String get goToFieldHint => '2:255, p 42, j 15, hz 29';

  @override
  String get goToProblemUnknown => 'Try 2:255, p 42, j 15 or hz 29';

  @override
  String get goToProblemRange => 'That place does not exist';

  @override
  String get goToThisS => 'This surah';

  @override
  String get goToThisCh => 'This ch';

  @override
  String get goToThisJuz => 'This juz';

  @override
  String get goToThisPart => 'This part';

  @override
  String get goToTabSurah => 'Surah';

  @override
  String get goToTabJuz => 'Juz';

  @override
  String get goToTabHizb => 'Hizb';

  @override
  String get goToTabRuku => 'Ruku';

  @override
  String get goToTabPage => 'Page';

  @override
  String goToRukuHeaderOne(String name) {
    return '$name, 1 ruku';
  }

  @override
  String goToRukuHeaderMany(String name, int count) {
    return '$name, $count rukus';
  }

  @override
  String get goToChangeSurah => 'Change surah';

  @override
  String get goToChooseSurah => 'Choose a surah';

  @override
  String get goToNeedsLayout =>
      'Download the page lines in Quran data to go to a page, a juz or a hizb.';

  @override
  String readerContinuesOn(int page) {
    return 'continues on p $page';
  }

  @override
  String get readerStartOfQuran => 'Start of the Quran';

  @override
  String get readerEndOfQuran => 'End of the Quran';

  @override
  String get readerBackToStart => 'Back to the start';

  @override
  String get readerKeepReading => 'Keep reading';

  @override
  String get readerAyahsOne => '1 ayah';

  @override
  String readerAyahsMany(int count) {
    return '$count ayahs';
  }

  @override
  String get readerMeccan => 'Meccan';

  @override
  String get readerMedinan => 'Medinan';

  @override
  String readerSecondHalf(int juz) {
    return 'second half of Juz $juz';
  }

  @override
  String get readerTafsir => 'Tafsir';

  @override
  String readerTafsirCovers(String range) {
    return 'Tafsir · $range';
  }

  @override
  String readerEndOfS(int s, int next) {
    return 'End of s $s · continue to s $next';
  }

  @override
  String readerEndOfCh(int ch, int next) {
    return 'End of ch $ch · continue to ch $next';
  }

  @override
  String readerEndOfJuz(int juz, int next) {
    return 'End of Juz $juz · continue to Juz $next';
  }

  @override
  String get readerEndOfPart => 'End of this part · keep reading';

  @override
  String get readerCopy => 'Copy';

  @override
  String get readerCopied => 'Copied';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String tafsirCovers(String source, String range) {
    return '$source · covers $range';
  }

  @override
  String tafsirShowAyahs(int count) {
    return 'Show $count ayahs';
  }

  @override
  String get tafsirHideAyahs => 'Hide the ayahs';

  @override
  String get tafsirPrevious => 'Previous';

  @override
  String get tafsirNext => 'Next';

  @override
  String tafsirNothingSeparate(String ayah, String range) {
    return 'Nothing separate for $ayah in this tafsir. Showing $range.';
  }

  @override
  String get tafsirShowInReading => 'Show in reading';

  @override
  String get tafsirNone =>
      'No tafsir is downloaded yet. Download one in Quran data.';

  @override
  String get tafsirYourAyah => 'The ayah you opened';

  @override
  String pageRukuBeginsOne(String ruku) {
    return '$ruku begins here';
  }

  @override
  String pageRukuBeginsMany(String rukus) {
    return '$rukus begin here';
  }

  @override
  String get todayReadRange => 'Read this range';

  @override
  String get goToThisRange => 'This range';

  @override
  String browseJuzCount(int count) {
    return '$count juz';
  }

  @override
  String copySheetTitle(String range) {
    return 'Copy $range';
  }

  @override
  String get copyArabic => 'Arabic';

  @override
  String get copyTranslation => 'Translation';

  @override
  String get copyWords => 'Word by word';

  @override
  String get copyTafsir => 'Tafsir';

  @override
  String copyReference(String ref) {
    return 'Reference ($ref)';
  }

  @override
  String get copyPresets => 'Presets:';

  @override
  String get copyPresetArabicOnly => 'Arabic only';

  @override
  String get copyPresetArabicTranslation => 'Arabic + translation';

  @override
  String get copyPresetEverything => 'Everything';

  @override
  String get copyExtendTo => 'Extend to…';

  @override
  String get copyExtendPlusOne => '+1 ayah';

  @override
  String get copyExtendPage => 'To end of page';

  @override
  String get copyExtendRuku => 'To end of ruku';

  @override
  String get copyResetRange => 'Reset';

  @override
  String get copyItemWithRef => 'Copy with ref';

  @override
  String get copyItemAskAi => 'Ask AI';

  @override
  String get copyForAi => 'Copy for AI';

  @override
  String get copyExplainSimply => 'Explain simply';

  @override
  String get copySimplifyTafsir => 'Simplify tafsir';

  @override
  String get copyCustomPrompt => 'Custom prompt…';

  @override
  String get copyCustomPromptDialogTitle => 'Custom AI Prompt';

  @override
  String get copyTruncatedNotice => 'Copied the first part (max size reached)';

  @override
  String get copyNoTafsir => 'No tafsir downloaded';

  @override
  String get unitEdgesTitle => 'At the end of a unit';

  @override
  String get unitEdgeFlow => 'Flow';

  @override
  String get unitEdgeGate => 'Gate';

  @override
  String get unitEdgeLocked => 'Locked';

  @override
  String get unitEdgeFlowHint =>
      'Flow: smooth continuation, the next unit is more rows.';

  @override
  String get unitEdgeGateHint => 'Gate: stops at the end. Pull again to go on.';

  @override
  String get unitEdgeLockedHint =>
      'Locked: stops at the end. Use buttons or swipe to continue.';

  @override
  String get unitEdgesShared => 'Same for every unit';

  @override
  String unitEdgeNext(String unit) {
    return 'Next: $unit';
  }

  @override
  String get unitEdgePullAgain => 'Pull again to continue';

  @override
  String get askAiTitle => 'Ask AI';

  @override
  String get askAiExplainAyah =>
      'Explain this ayah in simple words for a beginner.';

  @override
  String get askAiSimplifyTafsir =>
      'Rewrite this tafsir in simple language, keeping all main points.';

  @override
  String get askAiDefaultCustom =>
      'Explain the key lessons and context of this ayah.';

  @override
  String get askChatsTitle => 'Chats';

  @override
  String get askNewChat => 'New chat';

  @override
  String get askSearchPlaceholder => 'Search your chats…';

  @override
  String get askEmptyTitle => 'No chats yet';

  @override
  String get askEmptyMessage =>
      'Ask questions about any ayah, explore word meanings, and study classical tafsir.';

  @override
  String get askAboutAnAyah => 'Ask about an ayah';

  @override
  String get askInputPlaceholder => 'Ask something…';

  @override
  String get askDisclaimer =>
      'AI can make mistakes. Verify important points with a qualified scholar or tafsir.';

  @override
  String get askPinnedContext => 'Context';

  @override
  String get askAttachAyah => 'Attach an ayah';

  @override
  String get askMaxAttachments => 'Maximum 3 attachments per chat';

  @override
  String get askRename => 'Rename';

  @override
  String get askRenameTitle => 'Rename chat';

  @override
  String get askDeleteChat => 'Delete chat';

  @override
  String get askDeleteAllChats => 'Delete all chats';

  @override
  String get askDeleteConfirm => 'Delete this chat permanently?';

  @override
  String get askDeleteAllConfirm => 'Delete all saved chats permanently?';

  @override
  String get askCopyChat => 'Copy chat';

  @override
  String get askCopiedChat => 'Chat copied to clipboard';

  @override
  String get askRegenerate => 'Regenerate';

  @override
  String get askCopyAyahAndAnswer => 'Copy + ayah';

  @override
  String get askPresetExplainSimply => 'Explain simply';

  @override
  String get askPresetExplainDeeper => 'Explain deeper';

  @override
  String get askPresetSimplifyTafsir => 'Simplify tafsir';

  @override
  String get askPresetWordsGrammar => 'Words & grammar';

  @override
  String get askPresetLessons => 'Lessons';

  @override
  String get askPresetHelpRemember => 'Help me remember';

  @override
  String get askFollowUpShorter => 'Shorter';

  @override
  String get askFollowUpMoreDetail => 'More detail';

  @override
  String get askFollowUpExample => 'Give an example';

  @override
  String get askFollowUpFrench => 'Say it in French';

  @override
  String get askFollowUpArabic => 'Say it in Arabic';

  @override
  String askNoKeyMessage(String provider) {
    return 'No API key configured for $provider. Add a key in AI settings.';
  }

  @override
  String get askSettingsAction => 'AI settings';

  @override
  String get autoReadTitle => 'Auto-read';

  @override
  String get autoReadPlay => 'Start auto-read';

  @override
  String get autoReadPause => 'Pause auto-read';

  @override
  String get autoReadSpeed => 'Reading speed';

  @override
  String autoReadPaceSummary(int wpm, String pace) {
    return '$wpm WPM · $pace';
  }

  @override
  String unitEdgePrevious(String unit) {
    return 'Previous: $unit';
  }

  @override
  String get unitEdgeGateTile => 'Scroll again or tap twice to go on';

  @override
  String get unitEdgeLockedTile =>
      'Use the button, the arrows or a swipe to go on';

  @override
  String get askRetry => 'Retry';

  @override
  String get askStop => 'Stop';

  @override
  String get askInterrupted => '(Interrupted)';

  @override
  String get askRoleYou => 'You';

  @override
  String get askRoleAssistant => 'Assistant';

  @override
  String get askReadAyah => 'Open in the reader';

  @override
  String askFocusLabel(String text) {
    return 'Focus: “$text”';
  }

  @override
  String askAyahTitle(String ayah) {
    return 'Ayah $ayah';
  }

  @override
  String get askToday => 'Today';

  @override
  String get askYesterday => 'Yesterday';

  @override
  String get askUndo => 'Undo';

  @override
  String askContinueChat(int count) {
    return 'Continue chat ($count)';
  }

  @override
  String get askStartNewChat => 'Start a new chat';

  @override
  String get askSettingsTitle => 'Quran assistant';

  @override
  String get askEnable => 'Use the Quran assistant';

  @override
  String get askLanguageLabel => 'Answer language';

  @override
  String get askLanguageAuto => 'Same as the question';

  @override
  String get askLengthLabel => 'Answer length';

  @override
  String get askLengthNormal => 'Normal';

  @override
  String get askLengthShort => 'Short';

  @override
  String askStorageSummary(int count, String size) {
    return '$count chats · $size';
  }

  @override
  String get askNeedsKey =>
      'Save a key for this provider to use the assistant.';

  @override
  String get askPrivacy =>
      'A question sends your message and what you attached (ayah text, translation, word glosses, tafsir) to the provider. Chats stay on this device and are not in backups.';

  @override
  String get autoReadSlower => 'Slower';

  @override
  String get autoReadFaster => 'Faster';

  @override
  String get autoReadStop => 'Close auto-read';

  @override
  String get askNoMatches => 'No chat matches your search';

  @override
  String get copyNoTafsirHere =>
      'Copied, but the tafsir source has nothing on this ayah';

  @override
  String get copyAskOneAyah => 'Ask AI works on one ayah at a time';

  @override
  String readerResumeTitle(String ayah) {
    return 'You stopped at $ayah';
  }

  @override
  String get readerResumeAction => 'Skip to it';

  @override
  String get readerResumeDismiss => 'Dismiss';

  @override
  String get todayReadQuran => 'Read the Quran';

  @override
  String get todayContinueReading => 'Continue reading';

  @override
  String todayContinueDetail(String place, String view) {
    return '$place · $view';
  }
}
