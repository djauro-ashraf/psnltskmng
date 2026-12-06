import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'QRM Intelligent Planner'**
  String get appTitle;

  /// No description provided for @languageName.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dailyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dailyPlanTitle;

  /// No description provided for @dailyPlanEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'What should I do today?'**
  String get dailyPlanEmptyTitle;

  /// No description provided for @dailyPlanEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your daily plan will appear here once you create a Q.'**
  String get dailyPlanEmptyMessage;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsReadingDirectionSection.
  ///
  /// In en, this message translates to:
  /// **'Reading direction'**
  String get settingsReadingDirectionSection;

  /// No description provided for @settingsReadingDirectionHint.
  ///
  /// In en, this message translates to:
  /// **'How the text runs on screen. Right to left puts page 1 on the right, like the book. It applies to the page strips, the Overview cells and the paging in Browse; minutes and other bars are not affected.'**
  String get settingsReadingDirectionHint;

  /// No description provided for @settingsReadingRightToLeft.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get settingsReadingRightToLeft;

  /// No description provided for @settingsReadingLeftToRight.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get settingsReadingLeftToRight;

  /// No description provided for @failureStorage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while saving or loading your data. Please try again.'**
  String get failureStorage;

  /// No description provided for @failureNotFound.
  ///
  /// In en, this message translates to:
  /// **'This item could not be found.'**
  String get failureNotFound;

  /// No description provided for @routeNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get routeNotFoundTitle;

  /// No description provided for @routeNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'The page you are looking for does not exist.'**
  String get routeNotFoundMessage;

  /// No description provided for @routeNotFoundAction.
  ///
  /// In en, this message translates to:
  /// **'Back to Today'**
  String get routeNotFoundAction;

  /// No description provided for @valueNone.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get valueNone;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @minutesValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesValue(String minutes);

  /// No description provided for @pagesSingle.
  ///
  /// In en, this message translates to:
  /// **'p {page}'**
  String pagesSingle(int page);

  /// No description provided for @pagesRange.
  ///
  /// In en, this message translates to:
  /// **'p {from} - {to}'**
  String pagesRange(int from, int to);

  /// No description provided for @chLabelOne.
  ///
  /// In en, this message translates to:
  /// **'ch {ch}'**
  String chLabelOne(int ch);

  /// No description provided for @chLabelRun.
  ///
  /// In en, this message translates to:
  /// **'ch {first} - {last}'**
  String chLabelRun(int first, int last);

  /// No description provided for @chSegmentText.
  ///
  /// In en, this message translates to:
  /// **'{label}, {pages}'**
  String chSegmentText(String label, String pages);

  /// No description provided for @chFromBeginning.
  ///
  /// In en, this message translates to:
  /// **'ch {ch}, from its beginning (p {first})'**
  String chFromBeginning(int ch, int first);

  /// No description provided for @chFromBeginningTo.
  ///
  /// In en, this message translates to:
  /// **'ch {ch}, from its beginning (p {first}) to p {last}'**
  String chFromBeginningTo(int ch, int first, int last);

  /// No description provided for @todayStorageError.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get todayStorageError;

  /// No description provided for @todayNothingToPlan.
  ///
  /// In en, this message translates to:
  /// **'Nothing to plan yet. Tap Log session to record what you studied.'**
  String get todayNothingToPlan;

  /// No description provided for @summaryBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get summaryBudget;

  /// No description provided for @summaryPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get summaryPlan;

  /// No description provided for @summaryDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get summaryDone;

  /// No description provided for @summaryLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get summaryLeft;

  /// No description provided for @summaryBudgetSplit.
  ///
  /// In en, this message translates to:
  /// **'{base} min + {extra} min added'**
  String summaryBudgetSplit(String base, String extra);

  /// No description provided for @planMake.
  ///
  /// In en, this message translates to:
  /// **'Make a plan'**
  String get planMake;

  /// No description provided for @planAddTime.
  ///
  /// In en, this message translates to:
  /// **'Add time'**
  String get planAddTime;

  /// No description provided for @planAddTimeOption.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String planAddTimeOption(int minutes);

  /// No description provided for @proposalTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest plan'**
  String get proposalTitle;

  /// No description provided for @proposalSource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String proposalSource(String source);

  /// No description provided for @proposalSourceRuleBased.
  ///
  /// In en, this message translates to:
  /// **'Rule-based planner'**
  String get proposalSourceRuleBased;

  /// No description provided for @proposalEmpty.
  ///
  /// In en, this message translates to:
  /// **'This plan has no operations.'**
  String get proposalEmpty;

  /// No description provided for @proposalAtRisk.
  ///
  /// In en, this message translates to:
  /// **'At risk tonight if nothing more is done: {pages}'**
  String proposalAtRisk(String pages);

  /// No description provided for @proposalNotIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included ({count})'**
  String proposalNotIncluded(int count);

  /// No description provided for @rowDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get rowDone;

  /// No description provided for @rowMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get rowMarkDone;

  /// No description provided for @rowMarkNotSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Done, not successful'**
  String get rowMarkNotSuccessful;

  /// No description provided for @rowMarkPartial.
  ///
  /// In en, this message translates to:
  /// **'Done partly'**
  String get rowMarkPartial;

  /// No description provided for @rowMenuNotSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Not successful'**
  String get rowMenuNotSuccessful;

  /// No description provided for @rowMenuDonePartly.
  ///
  /// In en, this message translates to:
  /// **'Done partly'**
  String get rowMenuDonePartly;

  /// No description provided for @rowMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get rowMenuTooltip;

  /// No description provided for @partialTitle.
  ///
  /// In en, this message translates to:
  /// **'Done partly'**
  String get partialTitle;

  /// No description provided for @partialFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get partialFrom;

  /// No description provided for @partialTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get partialTo;

  /// No description provided for @partialChipLabel.
  ///
  /// In en, this message translates to:
  /// **'ch {ch} ({pages})'**
  String partialChipLabel(int ch, String pages);

  /// No description provided for @partialSharedNote.
  ///
  /// In en, this message translates to:
  /// **'p {page} belongs to ch {ch}.'**
  String partialSharedNote(int page, int ch);

  /// No description provided for @partialInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter pages from {first} to {last}.'**
  String partialInvalid(int first, int last);

  /// No description provided for @partialMergedNote.
  ///
  /// In en, this message translates to:
  /// **'This op includes a merged ch. R on a merged ch is all or nothing, so it cannot be done partly. Use Done to log the whole op.'**
  String get partialMergedNote;

  /// No description provided for @partialConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get partialConfirm;

  /// No description provided for @logSomethingElse.
  ///
  /// In en, this message translates to:
  /// **'Log session'**
  String get logSomethingElse;

  /// No description provided for @logDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get logDay;

  /// No description provided for @logDayToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get logDayToday;

  /// No description provided for @logDayYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get logDayYesterday;

  /// No description provided for @logDayDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago'**
  String logDayDaysAgo(int days);

  /// No description provided for @logLateNote.
  ///
  /// In en, this message translates to:
  /// **'Logged on {date}. The days since are worked out again with it, and today’s plan is cleared: ask for a new one.'**
  String logLateNote(String date);

  /// No description provided for @logLateDone.
  ///
  /// In en, this message translates to:
  /// **'Logged on {date}. Ask for a new plan for today.'**
  String logLateDone(String date);

  /// No description provided for @logOperation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get logOperation;

  /// No description provided for @logSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get logSuccessful;

  /// No description provided for @logRejected.
  ///
  /// In en, this message translates to:
  /// **'The rules refused this:'**
  String get logRejected;

  /// No description provided for @logConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logConfirm;

  /// No description provided for @logPagesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a page number, or ch or s with a number: 12, ch 3, s 5.'**
  String get logPagesInvalid;

  /// No description provided for @logRangeHint.
  ///
  /// In en, this message translates to:
  /// **'A page number, or ch or s with a number: 12, p 12, ch 3, s 5. Leave To empty to log just the From page, ch or s.'**
  String get logRangeHint;

  /// No description provided for @logResolved.
  ///
  /// In en, this message translates to:
  /// **'Logs {pages}'**
  String logResolved(String pages);

  /// No description provided for @logRangeBackwards.
  ///
  /// In en, this message translates to:
  /// **'From must not come after To.'**
  String get logRangeBackwards;

  /// No description provided for @logUnitUnknown.
  ///
  /// In en, this message translates to:
  /// **'“{text}” is not a unit. Use {units}, or just a number.'**
  String logUnitUnknown(String text, String units);

  /// No description provided for @logUnitOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'{unit} {number} does not exist: use {unit} 1 to {unit} {max}.'**
  String logUnitOutOfRange(String unit, int number, int max);

  /// No description provided for @logUnitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{unit} needs the {pages}-page Q. Use page numbers instead.'**
  String logUnitUnavailable(String unit, int pages);

  /// No description provided for @loggedTitle.
  ///
  /// In en, this message translates to:
  /// **'Logged today'**
  String get loggedTitle;

  /// No description provided for @loggedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get loggedEmpty;

  /// No description provided for @loggedKindPlanned.
  ///
  /// In en, this message translates to:
  /// **'planned'**
  String get loggedKindPlanned;

  /// No description provided for @loggedKindPartial.
  ///
  /// In en, this message translates to:
  /// **'partial'**
  String get loggedKindPartial;

  /// No description provided for @loggedKindCustom.
  ///
  /// In en, this message translates to:
  /// **'manual'**
  String get loggedKindCustom;

  /// No description provided for @loggedNotSuccessful.
  ///
  /// In en, this message translates to:
  /// **'not successful'**
  String get loggedNotSuccessful;

  /// No description provided for @failedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your saved data could not be loaded'**
  String get failedTitle;

  /// No description provided for @failedMessage.
  ///
  /// In en, this message translates to:
  /// **'{reason}'**
  String failedMessage(String reason);

  /// No description provided for @failedStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get failedStartFresh;

  /// No description provided for @failedConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Start fresh?'**
  String get failedConfirmTitle;

  /// No description provided for @failedConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The damaged file was kept: it was renamed and is still in the app data folder. Starting fresh creates a new, empty Q.'**
  String get failedConfirmBody;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your Q'**
  String get setupTitle;

  /// No description provided for @setupIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell the app which pages are in which state today. Pages you do not list are ND.'**
  String get setupIntro;

  /// No description provided for @setupMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes per day'**
  String get setupMinutes;

  /// No description provided for @setupRowsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pages already learned'**
  String get setupRowsTitle;

  /// No description provided for @setupAddRow.
  ///
  /// In en, this message translates to:
  /// **'Add a row'**
  String get setupAddRow;

  /// No description provided for @setupRowTitle.
  ///
  /// In en, this message translates to:
  /// **'Row {n}'**
  String setupRowTitle(int n);

  /// No description provided for @setupRemoveRow.
  ///
  /// In en, this message translates to:
  /// **'Remove row'**
  String get setupRemoveRow;

  /// No description provided for @setupFrom.
  ///
  /// In en, this message translates to:
  /// **'From page'**
  String get setupFrom;

  /// No description provided for @setupTo.
  ///
  /// In en, this message translates to:
  /// **'To page'**
  String get setupTo;

  /// No description provided for @setupState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get setupState;

  /// No description provided for @setupProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress units'**
  String get setupProgress;

  /// No description provided for @setupDays.
  ///
  /// In en, this message translates to:
  /// **'Days since last R'**
  String get setupDays;

  /// No description provided for @setupDaysHelp.
  ///
  /// In en, this message translates to:
  /// **'0 means reviewed today, so no R is offered for these pages today.'**
  String get setupDaysHelp;

  /// No description provided for @setupConsolidated.
  ///
  /// In en, this message translates to:
  /// **'Was in C before'**
  String get setupConsolidated;

  /// No description provided for @setupStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get setupStart;

  /// No description provided for @setupStartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Start with nothing learned'**
  String get setupStartEmpty;

  /// No description provided for @setupBudgetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Minutes per day must be a number above 0.'**
  String get setupBudgetInvalid;

  /// No description provided for @setupSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the setup. Please try again.'**
  String get setupSaveFailed;

  /// No description provided for @setupProblemNumbers.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: enter whole numbers in the fields.'**
  String setupProblemNumbers(int row);

  /// No description provided for @setupProblemState.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: this state is not allowed.'**
  String setupProblemState(int row);

  /// No description provided for @setupProblemFromAfterTo.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: the first page is after the last page.'**
  String setupProblemFromAfterTo(int row);

  /// No description provided for @setupProblemOutOfBounds.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: page {page} is outside 1 - 604.'**
  String setupProblemOutOfBounds(int row, int page);

  /// No description provided for @setupProblemProgressNegative.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: progress cannot be below 0.'**
  String setupProblemProgressNegative(int row);

  /// No description provided for @setupProblemProgressTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: progress {value} is too high (max {max}).'**
  String setupProblemProgressTooHigh(int row, int value, int max);

  /// No description provided for @setupProblemProgressNotForState.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: progress units are only for D rows.'**
  String setupProblemProgressNotForState(int row);

  /// No description provided for @setupProblemDaysNegative.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: days since the last R cannot be below 0.'**
  String setupProblemDaysNegative(int row);

  /// No description provided for @setupProblemOverlap.
  ///
  /// In en, this message translates to:
  /// **'Rows {row} and {other} overlap.'**
  String setupProblemOverlap(int row, int other);

  /// No description provided for @setupProblemInvalidQ.
  ///
  /// In en, this message translates to:
  /// **'The Q is not valid: {detail}'**
  String setupProblemInvalidQ(String detail);

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTitle;

  /// No description provided for @overviewNeedSetup.
  ///
  /// In en, this message translates to:
  /// **'Finish the setup on Today first to see your Q.'**
  String get overviewNeedSetup;

  /// No description provided for @overviewMain.
  ///
  /// In en, this message translates to:
  /// **'Main range: {text}'**
  String overviewMain(String text);

  /// No description provided for @overviewNoMain.
  ///
  /// In en, this message translates to:
  /// **'No main range yet.'**
  String get overviewNoMain;

  /// No description provided for @overviewNextForward.
  ///
  /// In en, this message translates to:
  /// **'Next forward M starts at p {page}.'**
  String overviewNextForward(int page);

  /// No description provided for @overviewNextBackward.
  ///
  /// In en, this message translates to:
  /// **'Next backward M starts at p {page} (s {s}, block {block}).'**
  String overviewNextBackward(int page, int s, String block);

  /// No description provided for @overviewDRanges.
  ///
  /// In en, this message translates to:
  /// **'D ranges: {count}'**
  String overviewDRanges(int count);

  /// No description provided for @overviewMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged ch: {count}'**
  String overviewMerged(int count);

  /// No description provided for @overviewBadgeMerged.
  ///
  /// In en, this message translates to:
  /// **'merged'**
  String get overviewBadgeMerged;

  /// No description provided for @sheetPageTitle.
  ///
  /// In en, this message translates to:
  /// **'p {page}: {label}'**
  String sheetPageTitle(int page, String label);

  /// No description provided for @sheetProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress {units} of {needed} units'**
  String sheetProgress(int units, int needed);

  /// No description provided for @sheetProgressNone.
  ///
  /// In en, this message translates to:
  /// **'No progress units in this state'**
  String get sheetProgressNone;

  /// No description provided for @sheetPrimeYes.
  ///
  /// In en, this message translates to:
  /// **'Prime: yes'**
  String get sheetPrimeYes;

  /// No description provided for @sheetPrimeNo.
  ///
  /// In en, this message translates to:
  /// **'Prime: no'**
  String get sheetPrimeNo;

  /// No description provided for @sheetLastR.
  ///
  /// In en, this message translates to:
  /// **'Last R: {date} ({days} days ago)'**
  String sheetLastR(String date, int days);

  /// No description provided for @sheetLastRNone.
  ///
  /// In en, this message translates to:
  /// **'No R yet'**
  String get sheetLastRNone;

  /// No description provided for @sheetLActive.
  ///
  /// In en, this message translates to:
  /// **'L active until {date}'**
  String sheetLActive(String date);

  /// No description provided for @sheetNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step down without an R: {date}'**
  String sheetNextStep(String date);

  /// No description provided for @proposalSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI planner ({name})'**
  String proposalSourceAi(String name);

  /// No description provided for @proposalSourceFallback.
  ///
  /// In en, this message translates to:
  /// **'Offline fallback (the AI planner did not answer)'**
  String get proposalSourceFallback;

  /// No description provided for @proposalSourceOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline planner (rules)'**
  String get proposalSourceOffline;

  /// No description provided for @settingsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get settingsSave;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSaved;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the settings.'**
  String get settingsSaveFailed;

  /// No description provided for @settingsFixProblems.
  ///
  /// In en, this message translates to:
  /// **'Fix the problems shown to save.'**
  String get settingsFixProblems;

  /// No description provided for @settingsPlanningNote.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to the next plan. Today’s budget stays; use Add time on Today.'**
  String get settingsPlanningNote;

  /// No description provided for @settingsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Settings are disabled because the stored data could not be loaded.'**
  String get settingsDisabled;

  /// No description provided for @settingsResetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset all'**
  String get settingsResetAll;

  /// No description provided for @settingsResetAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset all settings?'**
  String get settingsResetAllTitle;

  /// No description provided for @settingsResetAllBody.
  ///
  /// In en, this message translates to:
  /// **'All planning settings go back to their defaults. Nothing is saved until you press Save.'**
  String get settingsResetAllBody;

  /// No description provided for @settingsResetSection.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get settingsResetSection;

  /// No description provided for @settingsDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get settingsDiscardTitle;

  /// No description provided for @settingsDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes.'**
  String get settingsDiscardBody;

  /// No description provided for @settingsDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get settingsDiscard;

  /// No description provided for @settingsKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get settingsKeepEditing;

  /// No description provided for @settingsSectionBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get settingsSectionBudget;

  /// No description provided for @settingsSectionExpansion.
  ///
  /// In en, this message translates to:
  /// **'Expansion'**
  String get settingsSectionExpansion;

  /// No description provided for @settingsSectionTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get settingsSectionTime;

  /// No description provided for @settingsSectionShared.
  ///
  /// In en, this message translates to:
  /// **'Shared pages'**
  String get settingsSectionShared;

  /// No description provided for @settingsSectionL.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get settingsSectionL;

  /// No description provided for @settingsSectionPriorities.
  ///
  /// In en, this message translates to:
  /// **'Priorities'**
  String get settingsSectionPriorities;

  /// No description provided for @settingsSectionPlanning.
  ///
  /// In en, this message translates to:
  /// **'Planning and workload'**
  String get settingsSectionPlanning;

  /// No description provided for @settingsSectionAi.
  ///
  /// In en, this message translates to:
  /// **'AI planner'**
  String get settingsSectionAi;

  /// No description provided for @stepperLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get stepperLess;

  /// No description provided for @stepperMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get stepperMore;

  /// No description provided for @fieldBaseBudget.
  ///
  /// In en, this message translates to:
  /// **'Minutes per day'**
  String get fieldBaseBudget;

  /// No description provided for @fieldDirectionMode.
  ///
  /// In en, this message translates to:
  /// **'Expansion direction'**
  String get fieldDirectionMode;

  /// No description provided for @modeBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get modeBoth;

  /// No description provided for @modeForwardOnly.
  ///
  /// In en, this message translates to:
  /// **'Forward only'**
  String get modeForwardOnly;

  /// No description provided for @modeBackwardOnly.
  ///
  /// In en, this message translates to:
  /// **'Backward only'**
  String get modeBackwardOnly;

  /// No description provided for @fieldExpansionTarget.
  ///
  /// In en, this message translates to:
  /// **'Target pages per period'**
  String get fieldExpansionTarget;

  /// No description provided for @fieldExpansionPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period (days)'**
  String get fieldExpansionPeriod;

  /// No description provided for @fieldMaxInRow.
  ///
  /// In en, this message translates to:
  /// **'Max in a row in one direction'**
  String get fieldMaxInRow;

  /// No description provided for @fieldAllowSameDirection.
  ///
  /// In en, this message translates to:
  /// **'Allow the same direction when the opposite is blocked'**
  String get fieldAllowSameDirection;

  /// No description provided for @fieldMainTieBreak.
  ///
  /// In en, this message translates to:
  /// **'Main range tie-break'**
  String get fieldMainTieBreak;

  /// No description provided for @tieLowerPages.
  ///
  /// In en, this message translates to:
  /// **'Lower pages'**
  String get tieLowerPages;

  /// No description provided for @tieHigherPages.
  ///
  /// In en, this message translates to:
  /// **'Higher pages'**
  String get tieHigherPages;

  /// No description provided for @fieldTargetPerDirection.
  ///
  /// In en, this message translates to:
  /// **'Target per direction (empty = half of the target)'**
  String get fieldTargetPerDirection;

  /// No description provided for @fieldCapacityGate.
  ///
  /// In en, this message translates to:
  /// **'Capacity gate'**
  String get fieldCapacityGate;

  /// No description provided for @fieldAllowBeyondTarget.
  ///
  /// In en, this message translates to:
  /// **'Allow beyond the target'**
  String get fieldAllowBeyondTarget;

  /// No description provided for @fieldMMinutesNd.
  ///
  /// In en, this message translates to:
  /// **'M minutes per ND page'**
  String get fieldMMinutesNd;

  /// No description provided for @fieldMMinutesF3.
  ///
  /// In en, this message translates to:
  /// **'M minutes per F3 page'**
  String get fieldMMinutesF3;

  /// No description provided for @fieldRStart.
  ///
  /// In en, this message translates to:
  /// **'First R minutes (normal page)'**
  String get fieldRStart;

  /// No description provided for @fieldPrimeFactor.
  ///
  /// In en, this message translates to:
  /// **'First R factor for prime pages'**
  String get fieldPrimeFactor;

  /// No description provided for @fieldRD3Cap.
  ///
  /// In en, this message translates to:
  /// **'D3 floor (minutes)'**
  String get fieldRD3Cap;

  /// No description provided for @fieldRCCap.
  ///
  /// In en, this message translates to:
  /// **'C minutes'**
  String get fieldRCCap;

  /// No description provided for @fieldCurve.
  ///
  /// In en, this message translates to:
  /// **'Curve steepness'**
  String get fieldCurve;

  /// No description provided for @fieldD3Mode.
  ///
  /// In en, this message translates to:
  /// **'D3 mode'**
  String get fieldD3Mode;

  /// No description provided for @d3ModeCap.
  ///
  /// In en, this message translates to:
  /// **'Cap'**
  String get d3ModeCap;

  /// No description provided for @d3ModeCont.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get d3ModeCont;

  /// No description provided for @fieldD3Hold.
  ///
  /// In en, this message translates to:
  /// **'D3 hold units'**
  String get fieldD3Hold;

  /// No description provided for @sharedOpen.
  ///
  /// In en, this message translates to:
  /// **'Edit shared pages'**
  String get sharedOpen;

  /// No description provided for @sharedCustomCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pages with their own share'**
  String sharedCustomCount(int count);

  /// No description provided for @sharedProblems.
  ///
  /// In en, this message translates to:
  /// **'{count} shared pages have a problem.'**
  String sharedProblems(int count);

  /// No description provided for @sharedTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared pages'**
  String get sharedTitle;

  /// No description provided for @sharedChPair.
  ///
  /// In en, this message translates to:
  /// **'ch {a} / ch {b}'**
  String sharedChPair(int a, int b);

  /// No description provided for @sharedSplit.
  ///
  /// In en, this message translates to:
  /// **'ch {a} gets {aShare}, ch {b} gets {bShare}'**
  String sharedSplit(int a, String aShare, int b, String bShare);

  /// No description provided for @sharedReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to 0.5'**
  String get sharedReset;

  /// No description provided for @fieldLDays.
  ///
  /// In en, this message translates to:
  /// **'L days'**
  String get fieldLDays;

  /// No description provided for @priorityHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder. The first one gets minutes first.'**
  String get priorityHint;

  /// No description provided for @workClassRecoverF3.
  ///
  /// In en, this message translates to:
  /// **'F3 recovery or restart'**
  String get workClassRecoverF3;

  /// No description provided for @workClassExpand.
  ///
  /// In en, this message translates to:
  /// **'Expansion'**
  String get workClassExpand;

  /// No description provided for @workClassWorkingSetR.
  ///
  /// In en, this message translates to:
  /// **'Working-set R'**
  String get workClassWorkingSetR;

  /// No description provided for @workClassMaintainC.
  ///
  /// In en, this message translates to:
  /// **'C maintenance'**
  String get workClassMaintainC;

  /// No description provided for @fieldMaintainLead.
  ///
  /// In en, this message translates to:
  /// **'C maintenance lead (days)'**
  String get fieldMaintainLead;

  /// No description provided for @fieldMaxSnapshotGroups.
  ///
  /// In en, this message translates to:
  /// **'Max snapshot groups'**
  String get fieldMaxSnapshotGroups;

  /// No description provided for @fieldWeekStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get fieldWeekStartsOn;

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySun;

  /// No description provided for @fieldProtectMandatory.
  ///
  /// In en, this message translates to:
  /// **'Protect mandatory work'**
  String get fieldProtectMandatory;

  /// No description provided for @fieldCatchUpStretch.
  ///
  /// In en, this message translates to:
  /// **'Catch-up stretch'**
  String get fieldCatchUpStretch;

  /// No description provided for @fieldMaxDaily.
  ///
  /// In en, this message translates to:
  /// **'Max minutes per day (empty = no cap)'**
  String get fieldMaxDaily;

  /// No description provided for @fieldUtilization.
  ///
  /// In en, this message translates to:
  /// **'Utilization'**
  String get fieldUtilization;

  /// No description provided for @aiEnable.
  ///
  /// In en, this message translates to:
  /// **'Use the AI planner'**
  String get aiEnable;

  /// No description provided for @aiProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get aiProviderLabel;

  /// No description provided for @aiModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get aiModelLabel;

  /// No description provided for @aiModelDefault.
  ///
  /// In en, this message translates to:
  /// **'Empty = default ({model})'**
  String aiModelDefault(String model);

  /// No description provided for @aiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get aiKeyLabel;

  /// No description provided for @aiKeySave.
  ///
  /// In en, this message translates to:
  /// **'Save key'**
  String get aiKeySave;

  /// No description provided for @aiKeyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove key'**
  String get aiKeyRemove;

  /// No description provided for @aiKeySaved.
  ///
  /// In en, this message translates to:
  /// **'A key is saved. It is not shown again.'**
  String get aiKeySaved;

  /// No description provided for @aiKeyNone.
  ///
  /// In en, this message translates to:
  /// **'No key saved.'**
  String get aiKeyNone;

  /// No description provided for @aiKeySavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Key saved.'**
  String get aiKeySavedMessage;

  /// No description provided for @aiKeyRemovedMessage.
  ///
  /// In en, this message translates to:
  /// **'Key removed.'**
  String get aiKeyRemovedMessage;

  /// No description provided for @aiKeyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the key.'**
  String get aiKeyFailed;

  /// No description provided for @aiNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Save a key to use the AI planner.'**
  String get aiNeedsKey;

  /// No description provided for @aiOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Without a key, or if the provider fails, no plan is made. Everything else in the app works without it.'**
  String get aiOfflineNote;

  /// No description provided for @aiPrivacy.
  ///
  /// In en, this message translates to:
  /// **'A plan request sends the provider: your pieces with how many ayahs are in each status, the numbers behind the statuses, the last days of your log, and the wishes you wrote. Nothing else, and never the Quran text.'**
  String get aiPrivacy;

  /// No description provided for @aiModelPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a model'**
  String get aiModelPickerTitle;

  /// No description provided for @aiModelPickerHint.
  ///
  /// In en, this message translates to:
  /// **'Free-plan models. You can also type any model name.'**
  String get aiModelPickerHint;

  /// No description provided for @aiModelRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get aiModelRecommended;

  /// No description provided for @aiModelNoteNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest and smartest'**
  String get aiModelNoteNewest;

  /// No description provided for @aiModelNoteBalanced.
  ///
  /// In en, this message translates to:
  /// **'Previous generation, fast and balanced'**
  String get aiModelNoteBalanced;

  /// No description provided for @aiModelNoteLight.
  ///
  /// In en, this message translates to:
  /// **'Lightweight, for simple tasks'**
  String get aiModelNoteLight;

  /// No description provided for @aiModelNoteLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest open model, best reasoning'**
  String get aiModelNoteLargest;

  /// No description provided for @aiModelNoteSmall.
  ///
  /// In en, this message translates to:
  /// **'Smaller and faster'**
  String get aiModelNoteSmall;

  /// No description provided for @aiSavedKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved keys'**
  String get aiSavedKeysTitle;

  /// No description provided for @aiSavedKeysDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'Kept on this device only. Never in backups.'**
  String get aiSavedKeysDeviceOnly;

  /// No description provided for @aiSavedKeysEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved keys yet.'**
  String get aiSavedKeysEmpty;

  /// No description provided for @aiSavedKeyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a key'**
  String get aiSavedKeyAdd;

  /// No description provided for @aiSavedKeyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get aiSavedKeyNameLabel;

  /// No description provided for @aiSavedKeyReplaces.
  ///
  /// In en, this message translates to:
  /// **'Replaces the saved key with this name.'**
  String get aiSavedKeyReplaces;

  /// No description provided for @aiSavedKeyDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get aiSavedKeyDelete;

  /// No description provided for @aiSavedKeyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String aiSavedKeyDeleteTitle(String name);

  /// No description provided for @aiSavedKeyDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It is removed from this device. The key in use does not change.'**
  String get aiSavedKeyDeleteBody;

  /// No description provided for @aiSavedKeyUsing.
  ///
  /// In en, this message translates to:
  /// **'Using “{name}”.'**
  String aiSavedKeyUsing(String name);

  /// No description provided for @fieldAiLowFactor.
  ///
  /// In en, this message translates to:
  /// **'AI plan: low factor'**
  String get fieldAiLowFactor;

  /// No description provided for @fieldAiHighFactor.
  ///
  /// In en, this message translates to:
  /// **'AI plan: high factor'**
  String get fieldAiHighFactor;

  /// No description provided for @todayOverBudget.
  ///
  /// In en, this message translates to:
  /// **'This plan is {minutes} min over today’s budget'**
  String todayOverBudget(String minutes);

  /// No description provided for @navBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get navBrowse;

  /// No description provided for @browseTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browseTitle;

  /// No description provided for @browsePsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get browsePsTitle;

  /// No description provided for @browseSsTitle.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get browseSsTitle;

  /// No description provided for @browseChTitle.
  ///
  /// In en, this message translates to:
  /// **'ch'**
  String get browseChTitle;

  /// No description provided for @browseGroupBy.
  ///
  /// In en, this message translates to:
  /// **'Group by'**
  String get browseGroupBy;

  /// No description provided for @browseGroupNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get browseGroupNone;

  /// No description provided for @browseGroupCh.
  ///
  /// In en, this message translates to:
  /// **'ch'**
  String get browseGroupCh;

  /// No description provided for @browseGroupS.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get browseGroupS;

  /// No description provided for @sLabelOne.
  ///
  /// In en, this message translates to:
  /// **'s {s}'**
  String sLabelOne(int s);

  /// No description provided for @browsePageCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pages'**
  String browsePageCount(int count);

  /// No description provided for @browseTrail.
  ///
  /// In en, this message translates to:
  /// **'{first} · {second}'**
  String browseTrail(String first, String second);

  /// No description provided for @browseGroupState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get browseGroupState;

  /// No description provided for @browseGroupNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get browseGroupNotes;

  /// No description provided for @browseGroupHasNotes.
  ///
  /// In en, this message translates to:
  /// **'Has open notes'**
  String get browseGroupHasNotes;

  /// No description provided for @browseGroupNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No open notes'**
  String get browseGroupNoNotes;

  /// No description provided for @browseSCount.
  ///
  /// In en, this message translates to:
  /// **'{count} surahs'**
  String browseSCount(int count);

  /// No description provided for @browseChCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ch'**
  String browseChCount(int count);

  /// No description provided for @browseOpenNotes.
  ///
  /// In en, this message translates to:
  /// **'{count} open notes'**
  String browseOpenNotes(int count);

  /// No description provided for @infoState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get infoState;

  /// No description provided for @infoComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get infoComplete;

  /// No description provided for @infoWorstState.
  ///
  /// In en, this message translates to:
  /// **'Worst state'**
  String get infoWorstState;

  /// No description provided for @infoAllAtLeastD3.
  ///
  /// In en, this message translates to:
  /// **'All pages at least D3'**
  String get infoAllAtLeastD3;

  /// No description provided for @infoYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get infoYes;

  /// No description provided for @infoNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get infoNo;

  /// No description provided for @infoMergedShared.
  ///
  /// In en, this message translates to:
  /// **'Merged ch: shared state'**
  String get infoMergedShared;

  /// No description provided for @infoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The state is not available until your Q is loaded.'**
  String get infoUnavailable;

  /// No description provided for @notesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesTitle;

  /// No description provided for @notesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get notesAdd;

  /// No description provided for @notesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No open notes.'**
  String get notesEmpty;

  /// No description provided for @notesArchiveLink.
  ///
  /// In en, this message translates to:
  /// **'Archive ({count})'**
  String notesArchiveLink(int count);

  /// No description provided for @notesArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get notesArchiveTitle;

  /// No description provided for @notesArchiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing archived here.'**
  String get notesArchiveEmpty;

  /// No description provided for @notesTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes for what you reviewed'**
  String get notesTodayTitle;

  /// No description provided for @noteRemembered.
  ///
  /// In en, this message translates to:
  /// **'I remembered'**
  String get noteRemembered;

  /// No description provided for @noteRememberedToday.
  ///
  /// In en, this message translates to:
  /// **'Remembered today, counted when the day ends'**
  String get noteRememberedToday;

  /// No description provided for @noteRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get noteRestore;

  /// No description provided for @noteDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get noteDelete;

  /// No description provided for @noteDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get noteDeleteTitle;

  /// No description provided for @noteDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It is deleted for good.'**
  String get noteDeleteMessage;

  /// No description provided for @noteResolvedOn.
  ///
  /// In en, this message translates to:
  /// **'Remembered 5 days, resolved {date}'**
  String noteResolvedOn(String date);

  /// No description provided for @noteAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get noteAddTitle;

  /// No description provided for @noteAddText.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteAddText;

  /// No description provided for @noteAddPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get noteAddPage;

  /// No description provided for @noteAddPageOutside.
  ///
  /// In en, this message translates to:
  /// **'Pick a page from {first} to {last}'**
  String noteAddPageOutside(int first, int last);

  /// No description provided for @noteAddFiledUnder.
  ///
  /// In en, this message translates to:
  /// **'Filed under'**
  String get noteAddFiledUnder;

  /// No description provided for @noteAddSave.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get noteAddSave;

  /// No description provided for @mushafNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'The Quran pages are not installed yet. Download them in Quran data.'**
  String get mushafNotInstalled;

  /// No description provided for @mushafFontMissing.
  ///
  /// In en, this message translates to:
  /// **'The font of this page is missing. Download the fonts in Quran data.'**
  String get mushafFontMissing;

  /// No description provided for @mushafBroken.
  ///
  /// In en, this message translates to:
  /// **'The data of this page could not be read.'**
  String get mushafBroken;

  /// No description provided for @quranViewMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf'**
  String get quranViewMushaf;

  /// No description provided for @quranViewWords.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get quranViewWords;

  /// No description provided for @wordsNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'The words or the page lines are not downloaded yet.'**
  String get wordsNotInstalled;

  /// No description provided for @wordsNoTranslation.
  ///
  /// In en, this message translates to:
  /// **'No translation is downloaded yet. Download one in Quran data.'**
  String get wordsNoTranslation;

  /// No description provided for @wordsTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get wordsTranslation;

  /// No description provided for @wordsSectionArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get wordsSectionArabic;

  /// No description provided for @wordsSectionWords.
  ///
  /// In en, this message translates to:
  /// **'Word by word'**
  String get wordsSectionWords;

  /// No description provided for @quranDataOpen.
  ///
  /// In en, this message translates to:
  /// **'Download the Quran'**
  String get quranDataOpen;

  /// No description provided for @quranDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran data'**
  String get quranDataTitle;

  /// No description provided for @quranDataIntro.
  ///
  /// In en, this message translates to:
  /// **'Download the Quran once. After that it works without internet.'**
  String get quranDataIntro;

  /// No description provided for @quranDataAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Where the packs are'**
  String get quranDataAddressTitle;

  /// No description provided for @quranDataAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Address of manifest.json'**
  String get quranDataAddressHint;

  /// No description provided for @quranDataAddressSave.
  ///
  /// In en, this message translates to:
  /// **'Save and check'**
  String get quranDataAddressSave;

  /// No description provided for @quranDataNoAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter the address of the packs to download the page lines, the words and the translations. The fonts do not need it.'**
  String get quranDataNoAddress;

  /// No description provided for @quranDataManifestError.
  ///
  /// In en, this message translates to:
  /// **'The pack list could not be loaded. Check the address and your connection.'**
  String get quranDataManifestError;

  /// No description provided for @quranDataSectionPages.
  ///
  /// In en, this message translates to:
  /// **'Quran pages'**
  String get quranDataSectionPages;

  /// No description provided for @quranDataSectionText.
  ///
  /// In en, this message translates to:
  /// **'Words and translations'**
  String get quranDataSectionText;

  /// No description provided for @quranPackFontsTitle.
  ///
  /// In en, this message translates to:
  /// **'Page fonts'**
  String get quranPackFontsTitle;

  /// No description provided for @quranPackFontsDesc.
  ///
  /// In en, this message translates to:
  /// **'The letters of the 604 pages, as in the printed mushaf (604 files).'**
  String get quranPackFontsDesc;

  /// No description provided for @quranPackTextFontTitle.
  ///
  /// In en, this message translates to:
  /// **'Arabic text font'**
  String get quranPackTextFontTitle;

  /// No description provided for @quranPackTextFontDesc.
  ///
  /// In en, this message translates to:
  /// **'For the surah banners and the Words view (1 file).'**
  String get quranPackTextFontDesc;

  /// No description provided for @quranDataDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get quranDataDownload;

  /// No description provided for @quranDataCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get quranDataCancel;

  /// No description provided for @quranDataDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get quranDataDelete;

  /// No description provided for @quranDataDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get quranDataDownloaded;

  /// No description provided for @quranDataFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed:'**
  String get quranDataFailed;

  /// No description provided for @quranDataCredits.
  ///
  /// In en, this message translates to:
  /// **'Quran fonts: provided by Quran Foundation. Page lines, words and translations: Quranic Universal Library (Tarteel). Each translation belongs to its translator.'**
  String get quranDataCredits;

  /// No description provided for @settingsQuranData.
  ///
  /// In en, this message translates to:
  /// **'Quran data'**
  String get settingsQuranData;

  /// No description provided for @settingsQuranDataHint.
  ///
  /// In en, this message translates to:
  /// **'Download the Quran, its words and translations'**
  String get settingsQuranDataHint;

  /// No description provided for @settingsRestartMemory.
  ///
  /// In en, this message translates to:
  /// **'Restart memory manager'**
  String get settingsRestartMemory;

  /// No description provided for @settingsRestartMemoryHint.
  ///
  /// In en, this message translates to:
  /// **'Set up your Q again and start from there'**
  String get settingsRestartMemoryHint;

  /// No description provided for @settingsRestartMemoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart the memory manager?'**
  String get settingsRestartMemoryTitle;

  /// No description provided for @settingsRestartMemoryBody.
  ///
  /// In en, this message translates to:
  /// **'Your Q and today’s plan are replaced. You set up your Q again, as on the first run.\n\nYour notes and settings stay. Make a backup first if you may want the old Q back.'**
  String get settingsRestartMemoryBody;

  /// No description provided for @settingsRestartMemoryAction.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get settingsRestartMemoryAction;

  /// No description provided for @settingsRestartMemoryDone.
  ///
  /// In en, this message translates to:
  /// **'Memory manager restarted. Set up your Q.'**
  String get settingsRestartMemoryDone;

  /// No description provided for @settingsRestartMemoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restart. Nothing was changed.'**
  String get settingsRestartMemoryFailed;

  /// No description provided for @quranEditionTitle.
  ///
  /// In en, this message translates to:
  /// **'Mushaf print'**
  String get quranEditionTitle;

  /// No description provided for @quranEditionV1.
  ///
  /// In en, this message translates to:
  /// **'1405 print (V1)'**
  String get quranEditionV1;

  /// No description provided for @quranEditionV2.
  ///
  /// In en, this message translates to:
  /// **'1421 print (V2)'**
  String get quranEditionV2;

  /// No description provided for @quranEditionNoteV1.
  ///
  /// In en, this message translates to:
  /// **'The classic Madinah print, and the one the app\'s page tables are made for: every surah starts and ends on the page the planner expects.'**
  String get quranEditionNoteV1;

  /// No description provided for @quranEditionNoteV2.
  ///
  /// In en, this message translates to:
  /// **'The newer Madinah print. 36 pages hold different ayahs than in the classic print, so a page number can mean other ayahs than in the planner\'s tables.'**
  String get quranEditionNoteV2;

  /// No description provided for @quranEditionMissing.
  ///
  /// In en, this message translates to:
  /// **'The pack list has no page lines for this print yet.'**
  String get quranEditionMissing;

  /// No description provided for @wordsFootnote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get wordsFootnote;

  /// No description provided for @browseJuzTitle.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get browseJuzTitle;

  /// No description provided for @browsePageOne.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String browsePageOne(int page);

  /// No description provided for @browsePagesRange.
  ///
  /// In en, this message translates to:
  /// **'Pages {first}–{last}'**
  String browsePagesRange(int first, int last);

  /// No description provided for @browseSurahOne.
  ///
  /// In en, this message translates to:
  /// **'Surah {s}'**
  String browseSurahOne(int s);

  /// No description provided for @browseSurahRun.
  ///
  /// In en, this message translates to:
  /// **'Surahs {first}–{last}'**
  String browseSurahRun(int first, int last);

  /// No description provided for @browsePageWord.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get browsePageWord;

  /// No description provided for @browsePageCountOne.
  ///
  /// In en, this message translates to:
  /// **'1 page'**
  String get browsePageCountOne;

  /// No description provided for @browseSurahCountOne.
  ///
  /// In en, this message translates to:
  /// **'1 surah'**
  String get browseSurahCountOne;

  /// No description provided for @detailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsTitle;

  /// No description provided for @detailsAyahOf.
  ///
  /// In en, this message translates to:
  /// **'Ayah {ayah} of {count}'**
  String detailsAyahOf(int ayah, int count);

  /// No description provided for @detailsRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get detailsRead;

  /// No description provided for @detailsPartsCh.
  ///
  /// In en, this message translates to:
  /// **'Its ch'**
  String get detailsPartsCh;

  /// No description provided for @detailsPartsSurahs.
  ///
  /// In en, this message translates to:
  /// **'Its surahs'**
  String get detailsPartsSurahs;

  /// No description provided for @browseHintDetails.
  ///
  /// In en, this message translates to:
  /// **'Tap a row to open it in Details'**
  String get browseHintDetails;

  /// No description provided for @browseHintMushaf.
  ///
  /// In en, this message translates to:
  /// **'Tap a row to read it in the Mushaf'**
  String get browseHintMushaf;

  /// No description provided for @browseHintWords.
  ///
  /// In en, this message translates to:
  /// **'Tap a row to read it word by word'**
  String get browseHintWords;

  /// No description provided for @browseGroupJuz.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get browseGroupJuz;

  /// No description provided for @browseContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue: {place} · {view}'**
  String browseContinue(String place, String view);

  /// No description provided for @browseJuzNeedsLayout.
  ///
  /// In en, this message translates to:
  /// **'Download the page lines in Quran data to see the pages of each juz.'**
  String get browseJuzNeedsLayout;

  /// No description provided for @readerOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading options'**
  String get readerOptionsTitle;

  /// No description provided for @readerUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get readerUnit;

  /// No description provided for @readerUnitQuran.
  ///
  /// In en, this message translates to:
  /// **'Whole Quran'**
  String get readerUnitQuran;

  /// No description provided for @readerUnitChNotInV2.
  ///
  /// In en, this message translates to:
  /// **'ch is not offered in the 1421 print.'**
  String get readerUnitChNotInV2;

  /// No description provided for @readerTranslationOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get readerTranslationOff;

  /// No description provided for @readerSections.
  ///
  /// In en, this message translates to:
  /// **'Ayah sections'**
  String get readerSections;

  /// No description provided for @readerSectionsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the title of a section on any ayah to open or close it on every ayah.'**
  String get readerSectionsHint;

  /// No description provided for @readerTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get readerTextSize;

  /// No description provided for @readerMushafTextSize.
  ///
  /// In en, this message translates to:
  /// **'Mushaf text size'**
  String get readerMushafTextSize;

  /// No description provided for @readerMushafTextSizeHint.
  ///
  /// In en, this message translates to:
  /// **'Makes the letters of the Mushaf page smaller or bigger. The lines stay exactly where they are, so a page never moves or reflows. How big the letters can get depends on the width of the page: its widest line sets the limit.'**
  String get readerMushafTextSizeHint;

  /// No description provided for @readerMushafTextSizeReset.
  ///
  /// In en, this message translates to:
  /// **'Normal size'**
  String get readerMushafTextSizeReset;

  /// No description provided for @readerKeepAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen on while reading'**
  String get readerKeepAwake;

  /// No description provided for @readerRukuTicks.
  ///
  /// In en, this message translates to:
  /// **'Show ruku ticks'**
  String get readerRukuTicks;

  /// No description provided for @goToTitle.
  ///
  /// In en, this message translates to:
  /// **'Go to'**
  String get goToTitle;

  /// No description provided for @goToFieldHint.
  ///
  /// In en, this message translates to:
  /// **'2:255, p 42, j 15, hz 29'**
  String get goToFieldHint;

  /// No description provided for @goToProblemUnknown.
  ///
  /// In en, this message translates to:
  /// **'Try 2:255, p 42, j 15 or hz 29'**
  String get goToProblemUnknown;

  /// No description provided for @goToProblemRange.
  ///
  /// In en, this message translates to:
  /// **'That place does not exist'**
  String get goToProblemRange;

  /// No description provided for @goToThisS.
  ///
  /// In en, this message translates to:
  /// **'This surah'**
  String get goToThisS;

  /// No description provided for @goToThisCh.
  ///
  /// In en, this message translates to:
  /// **'This ch'**
  String get goToThisCh;

  /// No description provided for @goToThisJuz.
  ///
  /// In en, this message translates to:
  /// **'This juz'**
  String get goToThisJuz;

  /// No description provided for @goToThisPart.
  ///
  /// In en, this message translates to:
  /// **'This part'**
  String get goToThisPart;

  /// No description provided for @goToTabSurah.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get goToTabSurah;

  /// No description provided for @goToTabJuz.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get goToTabJuz;

  /// No description provided for @goToTabHizb.
  ///
  /// In en, this message translates to:
  /// **'Hizb'**
  String get goToTabHizb;

  /// No description provided for @goToTabRuku.
  ///
  /// In en, this message translates to:
  /// **'Ruku'**
  String get goToTabRuku;

  /// No description provided for @goToTabPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get goToTabPage;

  /// No description provided for @goToRukuHeaderOne.
  ///
  /// In en, this message translates to:
  /// **'{name}, 1 ruku'**
  String goToRukuHeaderOne(String name);

  /// No description provided for @goToRukuHeaderMany.
  ///
  /// In en, this message translates to:
  /// **'{name}, {count} rukus'**
  String goToRukuHeaderMany(String name, int count);

  /// No description provided for @goToChangeSurah.
  ///
  /// In en, this message translates to:
  /// **'Change surah'**
  String get goToChangeSurah;

  /// No description provided for @goToChooseSurah.
  ///
  /// In en, this message translates to:
  /// **'Choose a surah'**
  String get goToChooseSurah;

  /// No description provided for @goToNeedsLayout.
  ///
  /// In en, this message translates to:
  /// **'Download the page lines in Quran data to go to a page, a juz or a hizb.'**
  String get goToNeedsLayout;

  /// No description provided for @readerContinuesOn.
  ///
  /// In en, this message translates to:
  /// **'continues on p {page}'**
  String readerContinuesOn(int page);

  /// No description provided for @readerStartOfQuran.
  ///
  /// In en, this message translates to:
  /// **'Start of the Quran'**
  String get readerStartOfQuran;

  /// No description provided for @readerEndOfQuran.
  ///
  /// In en, this message translates to:
  /// **'End of the Quran'**
  String get readerEndOfQuran;

  /// No description provided for @readerBackToStart.
  ///
  /// In en, this message translates to:
  /// **'Back to the start'**
  String get readerBackToStart;

  /// No description provided for @readerKeepReading.
  ///
  /// In en, this message translates to:
  /// **'Keep reading'**
  String get readerKeepReading;

  /// No description provided for @readerAyahsOne.
  ///
  /// In en, this message translates to:
  /// **'1 ayah'**
  String get readerAyahsOne;

  /// No description provided for @readerAyahsMany.
  ///
  /// In en, this message translates to:
  /// **'{count} ayahs'**
  String readerAyahsMany(int count);

  /// No description provided for @readerMeccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get readerMeccan;

  /// No description provided for @readerMedinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get readerMedinan;

  /// No description provided for @readerSecondHalf.
  ///
  /// In en, this message translates to:
  /// **'second half of Juz {juz}'**
  String readerSecondHalf(int juz);

  /// No description provided for @readerTafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get readerTafsir;

  /// No description provided for @readerTafsirCovers.
  ///
  /// In en, this message translates to:
  /// **'Tafsir · {range}'**
  String readerTafsirCovers(String range);

  /// No description provided for @readerEndOfS.
  ///
  /// In en, this message translates to:
  /// **'End of s {s} · continue to s {next}'**
  String readerEndOfS(int s, int next);

  /// No description provided for @readerEndOfCh.
  ///
  /// In en, this message translates to:
  /// **'End of ch {ch} · continue to ch {next}'**
  String readerEndOfCh(int ch, int next);

  /// No description provided for @readerEndOfJuz.
  ///
  /// In en, this message translates to:
  /// **'End of Juz {juz} · continue to Juz {next}'**
  String readerEndOfJuz(int juz, int next);

  /// No description provided for @readerEndOfPart.
  ///
  /// In en, this message translates to:
  /// **'End of this part · keep reading'**
  String get readerEndOfPart;

  /// No description provided for @readerCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get readerCopy;

  /// No description provided for @readerCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get readerCopied;

  /// No description provided for @tafsirTitle.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsirTitle;

  /// No description provided for @tafsirCovers.
  ///
  /// In en, this message translates to:
  /// **'{source} · covers {range}'**
  String tafsirCovers(String source, String range);

  /// No description provided for @tafsirShowAyahs.
  ///
  /// In en, this message translates to:
  /// **'Show {count} ayahs'**
  String tafsirShowAyahs(int count);

  /// No description provided for @tafsirHideAyahs.
  ///
  /// In en, this message translates to:
  /// **'Hide the ayahs'**
  String get tafsirHideAyahs;

  /// No description provided for @tafsirPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get tafsirPrevious;

  /// No description provided for @tafsirNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tafsirNext;

  /// No description provided for @tafsirNothingSeparate.
  ///
  /// In en, this message translates to:
  /// **'Nothing separate for {ayah} in this tafsir. Showing {range}.'**
  String tafsirNothingSeparate(String ayah, String range);

  /// No description provided for @tafsirShowInReading.
  ///
  /// In en, this message translates to:
  /// **'Show in reading'**
  String get tafsirShowInReading;

  /// No description provided for @tafsirNone.
  ///
  /// In en, this message translates to:
  /// **'No tafsir is downloaded yet. Download one in Quran data.'**
  String get tafsirNone;

  /// No description provided for @tafsirYourAyah.
  ///
  /// In en, this message translates to:
  /// **'The ayah you opened'**
  String get tafsirYourAyah;

  /// No description provided for @pageRukuBeginsOne.
  ///
  /// In en, this message translates to:
  /// **'{ruku} begins here'**
  String pageRukuBeginsOne(String ruku);

  /// No description provided for @pageRukuBeginsMany.
  ///
  /// In en, this message translates to:
  /// **'{rukus} begin here'**
  String pageRukuBeginsMany(String rukus);

  /// No description provided for @todayReadRange.
  ///
  /// In en, this message translates to:
  /// **'Read this range'**
  String get todayReadRange;

  /// No description provided for @goToThisRange.
  ///
  /// In en, this message translates to:
  /// **'This range'**
  String get goToThisRange;

  /// No description provided for @browseJuzCount.
  ///
  /// In en, this message translates to:
  /// **'{count} juz'**
  String browseJuzCount(int count);

  /// No description provided for @copySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy {range}'**
  String copySheetTitle(String range);

  /// No description provided for @copyArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get copyArabic;

  /// No description provided for @copyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get copyTranslation;

  /// No description provided for @copyWords.
  ///
  /// In en, this message translates to:
  /// **'Word by word'**
  String get copyWords;

  /// No description provided for @copyTafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get copyTafsir;

  /// No description provided for @copyReference.
  ///
  /// In en, this message translates to:
  /// **'Reference ({ref})'**
  String copyReference(String ref);

  /// No description provided for @copyPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets:'**
  String get copyPresets;

  /// No description provided for @copyPresetArabicOnly.
  ///
  /// In en, this message translates to:
  /// **'Arabic only'**
  String get copyPresetArabicOnly;

  /// No description provided for @copyPresetArabicTranslation.
  ///
  /// In en, this message translates to:
  /// **'Arabic + translation'**
  String get copyPresetArabicTranslation;

  /// No description provided for @copyPresetEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get copyPresetEverything;

  /// No description provided for @copyExtendTo.
  ///
  /// In en, this message translates to:
  /// **'Extend to…'**
  String get copyExtendTo;

  /// No description provided for @copyExtendPlusOne.
  ///
  /// In en, this message translates to:
  /// **'+1 ayah'**
  String get copyExtendPlusOne;

  /// No description provided for @copyExtendPage.
  ///
  /// In en, this message translates to:
  /// **'To end of page'**
  String get copyExtendPage;

  /// No description provided for @copyExtendRuku.
  ///
  /// In en, this message translates to:
  /// **'To end of ruku'**
  String get copyExtendRuku;

  /// No description provided for @copyResetRange.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get copyResetRange;

  /// No description provided for @copyItemWithRef.
  ///
  /// In en, this message translates to:
  /// **'Copy with ref'**
  String get copyItemWithRef;

  /// No description provided for @copyItemAskAi.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get copyItemAskAi;

  /// No description provided for @copyForAi.
  ///
  /// In en, this message translates to:
  /// **'Copy for AI'**
  String get copyForAi;

  /// No description provided for @copyExplainSimply.
  ///
  /// In en, this message translates to:
  /// **'Explain simply'**
  String get copyExplainSimply;

  /// No description provided for @copySimplifyTafsir.
  ///
  /// In en, this message translates to:
  /// **'Simplify tafsir'**
  String get copySimplifyTafsir;

  /// No description provided for @copyCustomPrompt.
  ///
  /// In en, this message translates to:
  /// **'Custom prompt…'**
  String get copyCustomPrompt;

  /// No description provided for @copyCustomPromptDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom AI Prompt'**
  String get copyCustomPromptDialogTitle;

  /// No description provided for @copyTruncatedNotice.
  ///
  /// In en, this message translates to:
  /// **'Copied the first part (max size reached)'**
  String get copyTruncatedNotice;

  /// No description provided for @copyNoTafsir.
  ///
  /// In en, this message translates to:
  /// **'No tafsir downloaded'**
  String get copyNoTafsir;

  /// No description provided for @unitEdgesTitle.
  ///
  /// In en, this message translates to:
  /// **'At the end of a unit'**
  String get unitEdgesTitle;

  /// No description provided for @unitEdgeFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get unitEdgeFlow;

  /// No description provided for @unitEdgeGate.
  ///
  /// In en, this message translates to:
  /// **'Gate'**
  String get unitEdgeGate;

  /// No description provided for @unitEdgeLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get unitEdgeLocked;

  /// No description provided for @unitEdgeFlowHint.
  ///
  /// In en, this message translates to:
  /// **'Flow: smooth continuation, the next unit is more rows.'**
  String get unitEdgeFlowHint;

  /// No description provided for @unitEdgeGateHint.
  ///
  /// In en, this message translates to:
  /// **'Gate: stops at the end. Pull again to go on.'**
  String get unitEdgeGateHint;

  /// No description provided for @unitEdgeLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Locked: stops at the end. Use buttons or swipe to continue.'**
  String get unitEdgeLockedHint;

  /// No description provided for @unitEdgesShared.
  ///
  /// In en, this message translates to:
  /// **'Same for every unit'**
  String get unitEdgesShared;

  /// No description provided for @unitEdgeNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {unit}'**
  String unitEdgeNext(String unit);

  /// No description provided for @unitEdgePullAgain.
  ///
  /// In en, this message translates to:
  /// **'Pull again to continue'**
  String get unitEdgePullAgain;

  /// No description provided for @askAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get askAiTitle;

  /// No description provided for @askAiExplainAyah.
  ///
  /// In en, this message translates to:
  /// **'Explain this ayah in simple words for a beginner.'**
  String get askAiExplainAyah;

  /// No description provided for @askAiSimplifyTafsir.
  ///
  /// In en, this message translates to:
  /// **'Rewrite this tafsir in simple language, keeping all main points.'**
  String get askAiSimplifyTafsir;

  /// No description provided for @askAiDefaultCustom.
  ///
  /// In en, this message translates to:
  /// **'Explain the key lessons and context of this ayah.'**
  String get askAiDefaultCustom;

  /// No description provided for @askChatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get askChatsTitle;

  /// No description provided for @askNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get askNewChat;

  /// No description provided for @askSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search your chats…'**
  String get askSearchPlaceholder;

  /// No description provided for @askEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get askEmptyTitle;

  /// No description provided for @askEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Ask questions about any ayah, explore word meanings, and study classical tafsir.'**
  String get askEmptyMessage;

  /// No description provided for @askAboutAnAyah.
  ///
  /// In en, this message translates to:
  /// **'Ask about an ayah'**
  String get askAboutAnAyah;

  /// No description provided for @askInputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Ask something…'**
  String get askInputPlaceholder;

  /// No description provided for @askDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'AI can make mistakes. Verify important points with a qualified scholar or tafsir.'**
  String get askDisclaimer;

  /// No description provided for @askPinnedContext.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get askPinnedContext;

  /// No description provided for @askAttachAyah.
  ///
  /// In en, this message translates to:
  /// **'Attach an ayah'**
  String get askAttachAyah;

  /// No description provided for @askMaxAttachments.
  ///
  /// In en, this message translates to:
  /// **'Maximum 3 attachments per chat'**
  String get askMaxAttachments;

  /// No description provided for @askRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get askRename;

  /// No description provided for @askRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename chat'**
  String get askRenameTitle;

  /// No description provided for @askDeleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get askDeleteChat;

  /// No description provided for @askDeleteAllChats.
  ///
  /// In en, this message translates to:
  /// **'Delete all chats'**
  String get askDeleteAllChats;

  /// No description provided for @askDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this chat permanently?'**
  String get askDeleteConfirm;

  /// No description provided for @askDeleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all saved chats permanently?'**
  String get askDeleteAllConfirm;

  /// No description provided for @askCopyChat.
  ///
  /// In en, this message translates to:
  /// **'Copy chat'**
  String get askCopyChat;

  /// No description provided for @askCopiedChat.
  ///
  /// In en, this message translates to:
  /// **'Chat copied to clipboard'**
  String get askCopiedChat;

  /// No description provided for @askRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get askRegenerate;

  /// No description provided for @askCopyAyahAndAnswer.
  ///
  /// In en, this message translates to:
  /// **'Copy + ayah'**
  String get askCopyAyahAndAnswer;

  /// No description provided for @askPresetExplainSimply.
  ///
  /// In en, this message translates to:
  /// **'Explain simply'**
  String get askPresetExplainSimply;

  /// No description provided for @askPresetExplainDeeper.
  ///
  /// In en, this message translates to:
  /// **'Explain deeper'**
  String get askPresetExplainDeeper;

  /// No description provided for @askPresetSimplifyTafsir.
  ///
  /// In en, this message translates to:
  /// **'Simplify tafsir'**
  String get askPresetSimplifyTafsir;

  /// No description provided for @askPresetWordsGrammar.
  ///
  /// In en, this message translates to:
  /// **'Words & grammar'**
  String get askPresetWordsGrammar;

  /// No description provided for @askPresetLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get askPresetLessons;

  /// No description provided for @askPresetHelpRemember.
  ///
  /// In en, this message translates to:
  /// **'Help me remember'**
  String get askPresetHelpRemember;

  /// No description provided for @askFollowUpShorter.
  ///
  /// In en, this message translates to:
  /// **'Shorter'**
  String get askFollowUpShorter;

  /// No description provided for @askFollowUpMoreDetail.
  ///
  /// In en, this message translates to:
  /// **'More detail'**
  String get askFollowUpMoreDetail;

  /// No description provided for @askFollowUpExample.
  ///
  /// In en, this message translates to:
  /// **'Give an example'**
  String get askFollowUpExample;

  /// No description provided for @askFollowUpFrench.
  ///
  /// In en, this message translates to:
  /// **'Say it in French'**
  String get askFollowUpFrench;

  /// No description provided for @askFollowUpArabic.
  ///
  /// In en, this message translates to:
  /// **'Say it in Arabic'**
  String get askFollowUpArabic;

  /// No description provided for @askNoKeyMessage.
  ///
  /// In en, this message translates to:
  /// **'No API key configured for {provider}. Add a key in AI settings.'**
  String askNoKeyMessage(String provider);

  /// No description provided for @askSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'AI settings'**
  String get askSettingsAction;

  /// No description provided for @autoReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-read'**
  String get autoReadTitle;

  /// No description provided for @autoReadPlay.
  ///
  /// In en, this message translates to:
  /// **'Start auto-read'**
  String get autoReadPlay;

  /// No description provided for @autoReadPause.
  ///
  /// In en, this message translates to:
  /// **'Pause auto-read'**
  String get autoReadPause;

  /// No description provided for @autoReadSpeed.
  ///
  /// In en, this message translates to:
  /// **'Reading speed'**
  String get autoReadSpeed;

  /// No description provided for @autoReadPaceSummary.
  ///
  /// In en, this message translates to:
  /// **'{wpm} WPM · {pace}'**
  String autoReadPaceSummary(int wpm, String pace);

  /// No description provided for @unitEdgePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous: {unit}'**
  String unitEdgePrevious(String unit);

  /// No description provided for @unitEdgeGateTile.
  ///
  /// In en, this message translates to:
  /// **'Scroll again or tap twice to go on'**
  String get unitEdgeGateTile;

  /// No description provided for @unitEdgeLockedTile.
  ///
  /// In en, this message translates to:
  /// **'Use the button, the arrows or a swipe to go on'**
  String get unitEdgeLockedTile;

  /// No description provided for @askRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get askRetry;

  /// No description provided for @askStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get askStop;

  /// No description provided for @askInterrupted.
  ///
  /// In en, this message translates to:
  /// **'(Interrupted)'**
  String get askInterrupted;

  /// No description provided for @askRoleYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get askRoleYou;

  /// No description provided for @askRoleAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get askRoleAssistant;

  /// No description provided for @askReadAyah.
  ///
  /// In en, this message translates to:
  /// **'Open in the reader'**
  String get askReadAyah;

  /// No description provided for @askFocusLabel.
  ///
  /// In en, this message translates to:
  /// **'Focus: “{text}”'**
  String askFocusLabel(String text);

  /// No description provided for @askAyahTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah {ayah}'**
  String askAyahTitle(String ayah);

  /// No description provided for @askToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get askToday;

  /// No description provided for @askYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get askYesterday;

  /// No description provided for @askUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get askUndo;

  /// No description provided for @askContinueChat.
  ///
  /// In en, this message translates to:
  /// **'Continue chat ({count})'**
  String askContinueChat(int count);

  /// No description provided for @askStartNewChat.
  ///
  /// In en, this message translates to:
  /// **'Start a new chat'**
  String get askStartNewChat;

  /// No description provided for @askSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran assistant'**
  String get askSettingsTitle;

  /// No description provided for @askEnable.
  ///
  /// In en, this message translates to:
  /// **'Use the Quran assistant'**
  String get askEnable;

  /// No description provided for @askLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Answer language'**
  String get askLanguageLabel;

  /// No description provided for @askLanguageAuto.
  ///
  /// In en, this message translates to:
  /// **'Same as the question'**
  String get askLanguageAuto;

  /// No description provided for @askLengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Answer length'**
  String get askLengthLabel;

  /// No description provided for @askLengthNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get askLengthNormal;

  /// No description provided for @askLengthShort.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get askLengthShort;

  /// No description provided for @askStorageSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} chats · {size}'**
  String askStorageSummary(int count, String size);

  /// No description provided for @askNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Save a key for this provider to use the assistant.'**
  String get askNeedsKey;

  /// No description provided for @askPrivacy.
  ///
  /// In en, this message translates to:
  /// **'A question sends your message and what you attached (ayah text, translation, word glosses, tafsir) to the provider. Chats stay on this device and are not in backups.'**
  String get askPrivacy;

  /// No description provided for @autoReadSlower.
  ///
  /// In en, this message translates to:
  /// **'Slower'**
  String get autoReadSlower;

  /// No description provided for @autoReadFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get autoReadFaster;

  /// No description provided for @autoReadStop.
  ///
  /// In en, this message translates to:
  /// **'Close auto-read'**
  String get autoReadStop;

  /// No description provided for @askNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No chat matches your search'**
  String get askNoMatches;

  /// No description provided for @copyNoTafsirHere.
  ///
  /// In en, this message translates to:
  /// **'Copied, but the tafsir source has nothing on this ayah'**
  String get copyNoTafsirHere;

  /// No description provided for @copyAskOneAyah.
  ///
  /// In en, this message translates to:
  /// **'Ask AI works on one ayah at a time'**
  String get copyAskOneAyah;

  /// No description provided for @readerResumeTitle.
  ///
  /// In en, this message translates to:
  /// **'You stopped at {ayah}'**
  String readerResumeTitle(String ayah);

  /// No description provided for @readerResumeAction.
  ///
  /// In en, this message translates to:
  /// **'Skip to it'**
  String get readerResumeAction;

  /// No description provided for @readerResumeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get readerResumeDismiss;

  /// No description provided for @todayReadQuran.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran'**
  String get todayReadQuran;

  /// No description provided for @todayContinueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get todayContinueReading;

  /// No description provided for @todayContinueDetail.
  ///
  /// In en, this message translates to:
  /// **'{place} · {view}'**
  String todayContinueDetail(String place, String view);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
