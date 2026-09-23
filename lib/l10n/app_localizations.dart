import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navDeadlines.
  ///
  /// In en, this message translates to:
  /// **'Deadlines'**
  String get navDeadlines;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @btnSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get btnSave;

  /// No description provided for @btnCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btnCancel;

  /// No description provided for @btnDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get btnDelete;

  /// No description provided for @btnEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get btnEdit;

  /// No description provided for @btnAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get btnAdd;

  /// No description provided for @btnDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get btnDone;

  /// No description provided for @btnConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get btnConfirm;

  /// No description provided for @btnClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get btnClose;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonError;

  /// No description provided for @commonNoData.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get commonNoData;

  /// No description provided for @addGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Deadline'**
  String get addGoalTitle;

  /// No description provided for @editGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Deadline'**
  String get editGoalTitle;

  /// No description provided for @addGoalSubjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get addGoalSubjectLabel;

  /// No description provided for @addGoalSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mathematics'**
  String get addGoalSubjectHint;

  /// No description provided for @addGoalTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get addGoalTitleLabel;

  /// No description provided for @addGoalTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chapter 5 Exam'**
  String get addGoalTitleHint;

  /// No description provided for @addGoalDeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get addGoalDeadlineLabel;

  /// No description provided for @addGoalDeadlineTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get addGoalDeadlineTimeLabel;

  /// No description provided for @addGoalTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline Type'**
  String get addGoalTypeLabel;

  /// No description provided for @addGoalStudyTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Study Time'**
  String get addGoalStudyTimeLabel;

  /// No description provided for @addGoalStudyTimePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Set study time'**
  String get addGoalStudyTimePlaceholder;

  /// No description provided for @addGoalSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Planned Sessions'**
  String get addGoalSessionsLabel;

  /// No description provided for @addGoalSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Deadline'**
  String get addGoalSaveButton;

  /// No description provided for @addGoalValidateSubject.
  ///
  /// In en, this message translates to:
  /// **'Please enter a subject'**
  String get addGoalValidateSubject;

  /// No description provided for @addGoalValidateTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get addGoalValidateTitle;

  /// No description provided for @addGoalValidateDeadline.
  ///
  /// In en, this message translates to:
  /// **'Please select a deadline'**
  String get addGoalValidateDeadline;

  /// No description provided for @addGoalValidateType.
  ///
  /// In en, this message translates to:
  /// **'Please select a deadline type'**
  String get addGoalValidateType;

  /// No description provided for @addGoalValidateStudyTime.
  ///
  /// In en, this message translates to:
  /// **'Please set a target study time'**
  String get addGoalValidateStudyTime;

  /// No description provided for @addGoalSessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No sessions} =1{1 session} other{{count} sessions}}'**
  String addGoalSessionCount(int count);

  /// No description provided for @addGoalAutoPlanButton.
  ///
  /// In en, this message translates to:
  /// **'Plan for me'**
  String get addGoalAutoPlanButton;

  /// No description provided for @addGoalAddSessionButton.
  ///
  /// In en, this message translates to:
  /// **'Add study session'**
  String get addGoalAddSessionButton;

  /// No description provided for @addGoalAddSessionShort.
  ///
  /// In en, this message translates to:
  /// **'Add session'**
  String get addGoalAddSessionShort;

  /// No description provided for @addGoalSaveButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Add Deadline'**
  String get addGoalSaveButtonLabel;

  /// No description provided for @sessionPickerTitleAdd.
  ///
  /// In en, this message translates to:
  /// **'Plan Study Session'**
  String get sessionPickerTitleAdd;

  /// No description provided for @sessionPickerTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Session'**
  String get sessionPickerTitleEdit;

  /// No description provided for @sessionPickerDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sessionPickerDateLabel;

  /// No description provided for @sessionPickerStartTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get sessionPickerStartTimeLabel;

  /// No description provided for @sessionPickerDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sessionPickerDurationLabel;

  /// No description provided for @sessionPickerNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get sessionPickerNotesLabel;

  /// No description provided for @sessionPickerNotesHint.
  ///
  /// In en, this message translates to:
  /// **'What will you study?'**
  String get sessionPickerNotesHint;

  /// No description provided for @sessionPickerSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Add Session'**
  String get sessionPickerSaveButton;

  /// No description provided for @sessionPickerSaveEditButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get sessionPickerSaveEditButton;

  /// No description provided for @sessionPickerOverlapError.
  ///
  /// In en, this message translates to:
  /// **'This session overlaps with an existing session.'**
  String get sessionPickerOverlapError;

  /// No description provided for @sessionPickerDurationError.
  ///
  /// In en, this message translates to:
  /// **'Set a duration longer than 0 minutes.'**
  String get sessionPickerDurationError;

  /// No description provided for @sessionPickerHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get sessionPickerHours;

  /// No description provided for @sessionPickerMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get sessionPickerMinutes;

  /// No description provided for @autoPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Session Planner'**
  String get autoPlanTitle;

  /// No description provided for @autoPlanTotalStudyTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Study Time'**
  String get autoPlanTotalStudyTimeLabel;

  /// No description provided for @autoPlanStudyDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Study Days'**
  String get autoPlanStudyDaysLabel;

  /// No description provided for @autoPlanStudyWindowLabel.
  ///
  /// In en, this message translates to:
  /// **'Study Window'**
  String get autoPlanStudyWindowLabel;

  /// No description provided for @autoPlanSessionDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Session Duration'**
  String get autoPlanSessionDurationLabel;

  /// No description provided for @autoPlanBreakDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Break Between Sessions'**
  String get autoPlanBreakDurationLabel;

  /// No description provided for @autoPlanBreakNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get autoPlanBreakNone;

  /// No description provided for @autoPlanBreak15.
  ///
  /// In en, this message translates to:
  /// **'15 min'**
  String get autoPlanBreak15;

  /// No description provided for @autoPlanBreak30.
  ///
  /// In en, this message translates to:
  /// **'30 min'**
  String get autoPlanBreak30;

  /// No description provided for @autoPlanBreak45.
  ///
  /// In en, this message translates to:
  /// **'45 min'**
  String get autoPlanBreak45;

  /// No description provided for @autoPlanBreak60.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get autoPlanBreak60;

  /// No description provided for @autoPlanConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Plan Sessions'**
  String get autoPlanConfirmButton;

  /// No description provided for @autoPlanErrorNoDays.
  ///
  /// In en, this message translates to:
  /// **'Select at least one study day.'**
  String get autoPlanErrorNoDays;

  /// No description provided for @autoPlanErrorNoTime.
  ///
  /// In en, this message translates to:
  /// **'Set a total study time.'**
  String get autoPlanErrorNoTime;

  /// No description provided for @autoPlanErrorNoSessionDuration.
  ///
  /// In en, this message translates to:
  /// **'Set a session duration.'**
  String get autoPlanErrorNoSessionDuration;

  /// No description provided for @autoPlanErrorWindowNegative.
  ///
  /// In en, this message translates to:
  /// **'End time must be after start time.'**
  String get autoPlanErrorWindowNegative;

  /// No description provided for @autoPlanErrorSessionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Session duration does not fit within the study window.'**
  String get autoPlanErrorSessionTooLong;

  /// No description provided for @timerDialogLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Timer?'**
  String get timerDialogLeaveTitle;

  /// No description provided for @timerDialogLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress will be saved. You can continue later.'**
  String get timerDialogLeaveBody;

  /// No description provided for @timerDialogLeaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get timerDialogLeaveConfirm;

  /// No description provided for @timerDialogLeaveCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get timerDialogLeaveCancel;

  /// No description provided for @timerDialogCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete Session?'**
  String get timerDialogCompleteTitle;

  /// No description provided for @timerDialogCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You studied for {time}. Save this session?'**
  String timerDialogCompleteBody(String time);

  /// No description provided for @timerDialogCompleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get timerDialogCompleteConfirm;

  /// No description provided for @timerDialogCompleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get timerDialogCompleteCancel;

  /// No description provided for @timerDialogMarkCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as Complete?'**
  String get timerDialogMarkCompleteTitle;

  /// No description provided for @timerDialogMarkCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Mark this session as fully completed? The full session duration will be logged.'**
  String get timerDialogMarkCompleteBody;

  /// No description provided for @timerDialogMarkCompleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get timerDialogMarkCompleteConfirm;

  /// No description provided for @timerSnackSessionSaved.
  ///
  /// In en, this message translates to:
  /// **'Session saved! {time} logged.'**
  String timerSnackSessionSaved(String time);

  /// No description provided for @timerSnackSessionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Session completed!'**
  String get timerSnackSessionCompleted;

  /// No description provided for @timerProgressPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% completed'**
  String timerProgressPercent(int percent);

  /// No description provided for @timerHeaderCurrentlyStudying.
  ///
  /// In en, this message translates to:
  /// **'CURRENTLY STUDYING'**
  String get timerHeaderCurrentlyStudying;

  /// No description provided for @timerPhaseReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to Focus'**
  String get timerPhaseReady;

  /// No description provided for @timerPhaseCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get timerPhaseCompleted;

  /// No description provided for @timerPhasePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get timerPhasePaused;

  /// No description provided for @timerPhaseGettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get timerPhaseGettingStarted;

  /// No description provided for @timerPhaseDeepFocus.
  ///
  /// In en, this message translates to:
  /// **'Deep Focus Phase'**
  String get timerPhaseDeepFocus;

  /// No description provided for @timerPhaseFinalPush.
  ///
  /// In en, this message translates to:
  /// **'Final Push'**
  String get timerPhaseFinalPush;

  /// No description provided for @goalDetailsSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Deadline Info'**
  String get goalDetailsSectionInfo;

  /// No description provided for @goalDetailsSectionStudySessions.
  ///
  /// In en, this message translates to:
  /// **'Study Sessions'**
  String get goalDetailsSectionStudySessions;

  /// No description provided for @goalDetailsSectionProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get goalDetailsSectionProgress;

  /// No description provided for @goalDetailsNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions planned yet'**
  String get goalDetailsNoSessions;

  /// No description provided for @goalDetailsAddSession.
  ///
  /// In en, this message translates to:
  /// **'Add study session'**
  String get goalDetailsAddSession;

  /// No description provided for @goalDetailsAddSessionShort.
  ///
  /// In en, this message translates to:
  /// **'Add session'**
  String get goalDetailsAddSessionShort;

  /// No description provided for @goalDetailsMarkComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get goalDetailsMarkComplete;

  /// No description provided for @goalDetailsMarkIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as Incomplete'**
  String get goalDetailsMarkIncomplete;

  /// No description provided for @goalDetailsDeleteGoal.
  ///
  /// In en, this message translates to:
  /// **'Delete Deadline'**
  String get goalDetailsDeleteGoal;

  /// No description provided for @goalDetailsDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Deadline'**
  String get goalDetailsDeleteConfirmTitle;

  /// No description provided for @goalDetailsDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this deadline?'**
  String get goalDetailsDeleteConfirmBody;

  /// No description provided for @goalDetailsProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get goalDetailsProgressLabel;

  /// No description provided for @goalDetailsEditProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Progress'**
  String get goalDetailsEditProgressTitle;

  /// No description provided for @goalDetailsTargetTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Time'**
  String get goalDetailsTargetTimeLabel;

  /// No description provided for @goalDetailsTimeSpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Time Spent'**
  String get goalDetailsTimeSpentLabel;

  /// No description provided for @goalDetailsHideCompleted.
  ///
  /// In en, this message translates to:
  /// **'Hide completed'**
  String get goalDetailsHideCompleted;

  /// No description provided for @goalDetailsShowCompleted.
  ///
  /// In en, this message translates to:
  /// **'Show completed'**
  String get goalDetailsShowCompleted;

  /// No description provided for @goalDetailsAllSessionsCompleted.
  ///
  /// In en, this message translates to:
  /// **'All sessions are completed'**
  String get goalDetailsAllSessionsCompleted;

  /// No description provided for @goalDetailsShowCompletedHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Show completed\" above to view them'**
  String get goalDetailsShowCompletedHint;

  /// No description provided for @goalDetailsSessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No sessions} =1{1 session} other{{count} sessions}}'**
  String goalDetailsSessionCount(int count);

  /// No description provided for @goalInfoCardLabel.
  ///
  /// In en, this message translates to:
  /// **'DEADLINE INFO'**
  String get goalInfoCardLabel;

  /// No description provided for @goalInfoDeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'DEADLINE'**
  String get goalInfoDeadlineLabel;

  /// No description provided for @goalInfoProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS'**
  String get goalInfoProgressLabel;

  /// No description provided for @goalInfoSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'STUDY SESSIONS'**
  String get goalInfoSessionsLabel;

  /// No description provided for @goalInfoEditModalTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Deadline Info'**
  String get goalInfoEditModalTitle;

  /// No description provided for @goalInfoEditTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get goalInfoEditTitleLabel;

  /// No description provided for @goalInfoEditTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Deadline title'**
  String get goalInfoEditTitleHint;

  /// No description provided for @goalInfoEditTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline Type'**
  String get goalInfoEditTypeLabel;

  /// No description provided for @goalInfoEditSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get goalInfoEditSaveButton;

  /// No description provided for @goalInfoEditValidateTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get goalInfoEditValidateTitle;

  /// No description provided for @goalInfoEditValidateSubject.
  ///
  /// In en, this message translates to:
  /// **'Please select a subject'**
  String get goalInfoEditValidateSubject;

  /// No description provided for @deadlineStatusDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left} other{{days} days left}}'**
  String deadlineStatusDaysLeft(int days);

  /// No description provided for @deadlineStatusDaysOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day overdue} other{{days} days overdue}}'**
  String deadlineStatusDaysOverdue(int days);

  /// No description provided for @deadlineStatusToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get deadlineStatusToday;

  /// No description provided for @deadlineStatusTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get deadlineStatusTomorrow;

  /// No description provided for @deadlineStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get deadlineStatusCompleted;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Deadlines'**
  String get dashboardTitle;

  /// No description provided for @dashboardSectionOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardSectionOverdue;

  /// No description provided for @dashboardSectionUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get dashboardSectionUpcoming;

  /// No description provided for @dashboardSectionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get dashboardSectionCompleted;

  /// No description provided for @dashboardHideCompleted.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get dashboardHideCompleted;

  /// No description provided for @dashboardShowCompleted.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get dashboardShowCompleted;

  /// No description provided for @dashboardEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No deadlines yet'**
  String get dashboardEmptyTitle;

  /// No description provided for @dashboardEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap + to create your first deadline'**
  String get dashboardEmptySubtitle;

  /// No description provided for @dashboardSeeAll.
  ///
  /// In en, this message translates to:
  /// **'SEE ALL'**
  String get dashboardSeeAll;

  /// No description provided for @consistencyTitle.
  ///
  /// In en, this message translates to:
  /// **'STUDY CONSISTENCY'**
  String get consistencyTitle;

  /// No description provided for @consistencyNoSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Your Week Strong'**
  String get consistencyNoSessionsTitle;

  /// No description provided for @consistencyNoSessionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan some study sessions to track your week.'**
  String get consistencyNoSessionsSubtitle;

  /// No description provided for @consistencyMissedTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Session Missed} other{{count} Sessions Missed}}'**
  String consistencyMissedTitle(int count);

  /// No description provided for @consistencyMissedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t give up! You can still crush this week.'**
  String get consistencyMissedSubtitle;

  /// No description provided for @consistencyDaysNoMissed.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Completed all Sessions Today} other{Completed all Sessions for {days} Days}}'**
  String consistencyDaysNoMissed(int days);

  /// No description provided for @consistencyDaysNoMissedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Great job! Keep up the consistency.'**
  String get consistencyDaysNoMissedSubtitle;

  /// No description provided for @profileSectionSubjects.
  ///
  /// In en, this message translates to:
  /// **'SUBJECTS'**
  String get profileSectionSubjects;

  /// No description provided for @profileSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS'**
  String get profileSectionNotifications;

  /// No description provided for @profileNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get profileNotificationsLabel;

  /// No description provided for @notificationsEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on reminders'**
  String get notificationsEnableTitle;

  /// No description provided for @notificationsEnableMessage.
  ///
  /// In en, this message translates to:
  /// **'Deadly will remind you before a study session starts and before a deadline arrives.'**
  String get notificationsEnableMessage;

  /// No description provided for @notificationsEnableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get notificationsEnableConfirm;

  /// No description provided for @notificationsDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsDeniedTitle;

  /// No description provided for @notificationsDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications for Deadly in your device settings to get reminders.'**
  String get notificationsDeniedMessage;

  /// No description provided for @notificationsDeniedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get notificationsDeniedConfirm;

  /// No description provided for @notificationsDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off reminders?'**
  String get notificationsDisableTitle;

  /// No description provided for @notificationsDisableMessage.
  ///
  /// In en, this message translates to:
  /// **'You will stop getting reminders, and any that are already scheduled are cancelled.'**
  String get notificationsDisableMessage;

  /// No description provided for @notificationsDisableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get notificationsDisableConfirm;

  /// No description provided for @notificationsPreviewSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Study session coming up'**
  String get notificationsPreviewSessionTitle;

  /// No description provided for @notificationsPreviewSessionDetail.
  ///
  /// In en, this message translates to:
  /// **'Time to study \"Chapter 7\" - 1h 30m'**
  String get notificationsPreviewSessionDetail;

  /// No description provided for @notificationsPreviewDeadlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Deadline tomorrow'**
  String get notificationsPreviewDeadlineTitle;

  /// No description provided for @notificationsPreviewDeadlineDetail.
  ///
  /// In en, this message translates to:
  /// **'\"Biology report\" is due tomorrow!'**
  String get notificationsPreviewDeadlineDetail;

  /// No description provided for @profileSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get profileSectionAppearance;

  /// No description provided for @profileSectionData.
  ///
  /// In en, this message translates to:
  /// **'DATA'**
  String get profileSectionData;

  /// No description provided for @profileSectionCalendar.
  ///
  /// In en, this message translates to:
  /// **'CALENDAR'**
  String get profileSectionCalendar;

  /// No description provided for @profileCalendarSyncLabel.
  ///
  /// In en, this message translates to:
  /// **'Sync to calendar'**
  String get profileCalendarSyncLabel;

  /// No description provided for @profilePlanAroundCalendarLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan around appointments'**
  String get profilePlanAroundCalendarLabel;

  /// No description provided for @calendarSyncEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync to your calendar'**
  String get calendarSyncEnableTitle;

  /// No description provided for @calendarSyncEnableMessage.
  ///
  /// In en, this message translates to:
  /// **'Deadly adds your deadlines and study sessions to a calendar named Deadly, so they show up next to your other plans. You can hide or remove it at any time.'**
  String get calendarSyncEnableMessage;

  /// No description provided for @calendarSyncEnableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get calendarSyncEnableConfirm;

  /// No description provided for @calendarSyncDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop syncing?'**
  String get calendarSyncDisableTitle;

  /// No description provided for @calendarSyncDisableMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes the Deadly calendar and everything in it from your device. Your deadlines and sessions stay in the app.'**
  String get calendarSyncDisableMessage;

  /// No description provided for @calendarSyncDisableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get calendarSyncDisableConfirm;

  /// No description provided for @calendarSyncDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar access needed'**
  String get calendarSyncDeniedTitle;

  /// No description provided for @calendarSyncDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Deadly needs permission to add events to your calendar. You can grant it in your device settings.'**
  String get calendarSyncDeniedMessage;

  /// No description provided for @calendarSyncDeniedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get calendarSyncDeniedConfirm;

  /// No description provided for @profileSectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY'**
  String get profileSectionPrivacy;

  /// No description provided for @profilePrivacyOptionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy settings'**
  String get profilePrivacyOptionsLabel;

  /// No description provided for @profileNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get profileNamePlaceholder;

  /// No description provided for @profileSchoolNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Tap to set school name'**
  String get profileSchoolNamePlaceholder;

  /// No description provided for @profileSessionReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'Session reminder'**
  String get profileSessionReminderLabel;

  /// No description provided for @profileDeadlineReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline reminder'**
  String get profileDeadlineReminderLabel;

  /// No description provided for @profileThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileThemeLabel;

  /// No description provided for @profileThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get profileThemeSystem;

  /// No description provided for @profileThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profileThemeLight;

  /// No description provided for @profileThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profileThemeDark;

  /// No description provided for @profileAccentLabel.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get profileAccentLabel;

  /// No description provided for @profileAccentTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get profileAccentTeal;

  /// No description provided for @profileAccentBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get profileAccentBlue;

  /// No description provided for @profileAccentGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get profileAccentGreen;

  /// No description provided for @profileAccentPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get profileAccentPurple;

  /// No description provided for @profileAccentOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get profileAccentOrange;

  /// No description provided for @profileAccentPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get profileAccentPink;

  /// No description provided for @profilePickerAccentTitle.
  ///
  /// In en, this message translates to:
  /// **'Accent colour'**
  String get profilePickerAccentTitle;

  /// No description provided for @profileDeleteSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete all study sessions'**
  String get profileDeleteSessionsLabel;

  /// No description provided for @profileDeleteEverythingLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get profileDeleteEverythingLabel;

  /// No description provided for @profileVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadly {version}'**
  String profileVersionLabel(String version);

  /// No description provided for @profileSessionReminderFormat.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =0{Disabled} =1{1 minute} other{{minutes} minutes}}'**
  String profileSessionReminderFormat(int minutes);

  /// No description provided for @profileDeadlineReminderFormat.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String profileDeadlineReminderFormat(int days);

  /// No description provided for @profilePickerSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Session reminder'**
  String get profilePickerSessionTitle;

  /// No description provided for @profilePickerSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How long before a session should we remind you?'**
  String get profilePickerSessionSubtitle;

  /// No description provided for @profilePickerDeadlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Deadline reminder'**
  String get profilePickerDeadlineTitle;

  /// No description provided for @profilePickerDeadlineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many days before a deadline should we remind you?'**
  String get profilePickerDeadlineSubtitle;

  /// No description provided for @profilePickerThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profilePickerThemeTitle;

  /// No description provided for @profilePickerSessionOptionFormat.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, other{{minutes} minutes}}'**
  String profilePickerSessionOptionFormat(int minutes);

  /// No description provided for @profilePickerDeadlineOptionFormat.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String profilePickerDeadlineOptionFormat(int days);

  /// No description provided for @profileDeleteSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all study sessions?'**
  String get profileDeleteSessionsTitle;

  /// No description provided for @profileDeleteSessionsBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all your study sessions. Your deadlines will remain intact.'**
  String get profileDeleteSessionsBody;

  /// No description provided for @profileDeleteSessionsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete sessions'**
  String get profileDeleteSessionsConfirm;

  /// No description provided for @profileDeleteEverythingTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get profileDeleteEverythingTitle;

  /// No description provided for @profileDeleteEverythingBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all your deadlines and study sessions. This action cannot be undone.'**
  String get profileDeleteEverythingBody;

  /// No description provided for @profileDeleteEverythingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get profileDeleteEverythingConfirm;

  /// No description provided for @profileDeleteSessionsSnack.
  ///
  /// In en, this message translates to:
  /// **'All study sessions deleted.'**
  String get profileDeleteSessionsSnack;

  /// No description provided for @profileDeleteEverythingSnack.
  ///
  /// In en, this message translates to:
  /// **'All data deleted.'**
  String get profileDeleteEverythingSnack;

  /// No description provided for @profileRemoveSubjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove subject?'**
  String get profileRemoveSubjectTitle;

  /// No description provided for @profileRemoveSubjectBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from your subjects list. Deadlines using this subject are not affected.'**
  String profileRemoveSubjectBody(String name);

  /// No description provided for @profileRemoveSubjectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get profileRemoveSubjectConfirm;

  /// No description provided for @addSubjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Subject'**
  String get addSubjectTitle;

  /// No description provided for @addSubjectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a name and color'**
  String get addSubjectSubtitle;

  /// No description provided for @addSubjectNameLabel.
  ///
  /// In en, this message translates to:
  /// **'SUBJECT NAME'**
  String get addSubjectNameLabel;

  /// No description provided for @addSubjectColorLabel.
  ///
  /// In en, this message translates to:
  /// **'THEME COLOR'**
  String get addSubjectColorLabel;

  /// No description provided for @addSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Physics'**
  String get addSubjectHint;

  /// No description provided for @addSubjectSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get addSubjectSaveButton;

  /// No description provided for @addSubjectErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a subject name'**
  String get addSubjectErrorEmpty;

  /// No description provided for @editNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get editNameTitle;

  /// No description provided for @editNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This is how you\'ll appear to your study group.'**
  String get editNameSubtitle;

  /// No description provided for @editNameDisplayLabel.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY NAME'**
  String get editNameDisplayLabel;

  /// No description provided for @editNameSchoolLabel.
  ///
  /// In en, this message translates to:
  /// **'SCHOOL NAME'**
  String get editNameSchoolLabel;

  /// No description provided for @editNameDisplayHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get editNameDisplayHint;

  /// No description provided for @editNameSchoolHint.
  ///
  /// In en, this message translates to:
  /// **'Enter school name'**
  String get editNameSchoolHint;

  /// No description provided for @editNameSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get editNameSaveButton;

  /// No description provided for @goalDialogDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Deadline'**
  String get goalDialogDeleteTitle;

  /// No description provided for @goalDialogDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this deadline?'**
  String get goalDialogDeleteBody;

  /// No description provided for @homeNoTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'No tasks for this day'**
  String get homeNoTasksTitle;

  /// No description provided for @homeNoTasksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select another day or add a new deadline'**
  String get homeNoTasksSubtitle;

  /// No description provided for @homeDeadlinesToday.
  ///
  /// In en, this message translates to:
  /// **'Deadlines Today'**
  String get homeDeadlinesToday;

  /// No description provided for @homeStudySessions.
  ///
  /// In en, this message translates to:
  /// **'Study Sessions'**
  String get homeStudySessions;

  /// No description provided for @calendarSectionGoals.
  ///
  /// In en, this message translates to:
  /// **'Deadlines'**
  String get calendarSectionGoals;

  /// No description provided for @calendarSectionSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get calendarSectionSessions;

  /// No description provided for @calendarNoGoals.
  ///
  /// In en, this message translates to:
  /// **'No deadlines on this day'**
  String get calendarNoGoals;

  /// No description provided for @calendarNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions on this day'**
  String get calendarNoSessions;

  /// No description provided for @calendarTodayButton.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarTodayButton;

  /// No description provided for @goalTypeExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get goalTypeExam;

  /// No description provided for @goalTypeTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get goalTypeTest;

  /// No description provided for @goalTypeAssignment.
  ///
  /// In en, this message translates to:
  /// **'Assignment'**
  String get goalTypeAssignment;

  /// No description provided for @goalTypePresentation.
  ///
  /// In en, this message translates to:
  /// **'Presentation'**
  String get goalTypePresentation;

  /// No description provided for @goalTypeProject.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get goalTypeProject;

  /// No description provided for @goalTypePaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get goalTypePaper;

  /// No description provided for @goalTypeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get goalTypeQuiz;

  /// No description provided for @goalTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get goalTypeOther;

  /// No description provided for @plannedSessionDuration.
  ///
  /// In en, this message translates to:
  /// **'{duration} min'**
  String plannedSessionDuration(int duration);

  /// No description provided for @plannedSessionNoTime.
  ///
  /// In en, this message translates to:
  /// **'No time set'**
  String get plannedSessionNoTime;

  /// No description provided for @progressEditTargetTime.
  ///
  /// In en, this message translates to:
  /// **'Target Time'**
  String get progressEditTargetTime;

  /// No description provided for @progressEditTimeSpent.
  ///
  /// In en, this message translates to:
  /// **'Time Spent'**
  String get progressEditTimeSpent;

  /// No description provided for @progressEditHours.
  ///
  /// In en, this message translates to:
  /// **'HOURS'**
  String get progressEditHours;

  /// No description provided for @progressEditMinutes.
  ///
  /// In en, this message translates to:
  /// **'MINUTES'**
  String get progressEditMinutes;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingLetsGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go!'**
  String get onboardingLetsGo;

  /// No description provided for @onboardingLandingTagline.
  ///
  /// In en, this message translates to:
  /// **'Stay on top of your deadlines'**
  String get onboardingLandingTagline;

  /// No description provided for @onboardingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onboardingStepOf(int step, int total);

  /// No description provided for @onboardingStep1Title.
  ///
  /// In en, this message translates to:
  /// **'What\'s your name?'**
  String get onboardingStep1Title;

  /// No description provided for @onboardingStep1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll use this to personalize your experience'**
  String get onboardingStep1Subtitle;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name...'**
  String get onboardingNameHint;

  /// No description provided for @onboardingNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get onboardingNameError;

  /// No description provided for @onboardingSchoolHint.
  ///
  /// In en, this message translates to:
  /// **'School or university (optional)'**
  String get onboardingSchoolHint;

  /// No description provided for @onboardingStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Add your subjects'**
  String get onboardingStep2Title;

  /// No description provided for @onboardingStep2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Add the subjects you\'re studying so you can organize your deadlines'**
  String get onboardingStep2Subtitle;

  /// No description provided for @onboardingStep2Note.
  ///
  /// In en, this message translates to:
  /// **'You can always add more subjects later in your profile.'**
  String get onboardingStep2Note;

  /// No description provided for @onboardingAddSubject.
  ///
  /// In en, this message translates to:
  /// **'Add a subject'**
  String get onboardingAddSubject;

  /// No description provided for @onboardingStep4Title.
  ///
  /// In en, this message translates to:
  /// **'Set up reminders'**
  String get onboardingStep4Title;

  /// No description provided for @onboardingStep4Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Get notified before your study sessions and deadlines'**
  String get onboardingStep4Subtitle;

  /// No description provided for @onboardingStep4Note.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in your Profile.'**
  String get onboardingStep4Note;

  /// No description provided for @onboardingStep3TitleLine1.
  ///
  /// In en, this message translates to:
  /// **'Never miss a'**
  String get onboardingStep3TitleLine1;

  /// No description provided for @onboardingStep3TitleLine2.
  ///
  /// In en, this message translates to:
  /// **'deadline'**
  String get onboardingStep3TitleLine2;

  /// No description provided for @onboardingStep3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Get a nudge before your study sessions and before a deadline arrives'**
  String get onboardingStep3Subtitle;

  /// No description provided for @onboardingNotificationsEnableButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingNotificationsEnableButton;

  /// No description provided for @onboardingNotificationsEnabling.
  ///
  /// In en, this message translates to:
  /// **'Enabling...'**
  String get onboardingNotificationsEnabling;

  /// No description provided for @onboardingNotificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'No notifications. You can turn these on in your Profile later.'**
  String get onboardingNotificationsDenied;

  /// No description provided for @onboardingNotificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get onboardingNotificationsEnabled;

  /// No description provided for @onboardingStep3Note.
  ///
  /// In en, this message translates to:
  /// **'Only reminders for what you planned yourself. You can change this later in your Profile.'**
  String get onboardingStep3Note;

  /// No description provided for @onboardingStep5TitleLine1.
  ///
  /// In en, this message translates to:
  /// **'Add to your'**
  String get onboardingStep5TitleLine1;

  /// No description provided for @onboardingStep5TitleLine2.
  ///
  /// In en, this message translates to:
  /// **'calendar'**
  String get onboardingStep5TitleLine2;

  /// No description provided for @onboardingStep5Subtitle.
  ///
  /// In en, this message translates to:
  /// **'See your plans in your own calendar, and let Deadly work around the times you are busy'**
  String get onboardingStep5Subtitle;

  /// No description provided for @onboardingCalendarConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingCalendarConnectButton;

  /// No description provided for @onboardingCalendarConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get onboardingCalendarConnecting;

  /// No description provided for @onboardingCalendarDenied.
  ///
  /// In en, this message translates to:
  /// **'No calendar access. You can turn this on in your Profile later.'**
  String get onboardingCalendarDenied;

  /// No description provided for @onboardingCalendarConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get onboardingCalendarConnected;

  /// No description provided for @onboardingStep5Note.
  ///
  /// In en, this message translates to:
  /// **'Deadly writes to its own calendar, never to yours. You can change this later in your Profile.'**
  String get onboardingStep5Note;

  /// No description provided for @calendarPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Deadly to your calendar'**
  String get calendarPromptTitle;

  /// No description provided for @calendarPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'See your deadlines and study sessions next to everything else you have planned, and let Deadly avoid the times you are already busy. It writes to its own calendar, never to yours.'**
  String get calendarPromptMessage;

  /// No description provided for @calendarPromptConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get calendarPromptConfirm;

  /// No description provided for @calendarPromptDismiss.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get calendarPromptDismiss;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready in the App Store.'**
  String updateAvailableMessage(String version);

  /// No description provided for @updateAvailableMessagePlay.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready on Google Play.'**
  String updateAvailableMessagePlay(String version);

  /// No description provided for @updateAvailableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateAvailableConfirm;

  /// No description provided for @updateAvailableDismiss.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateAvailableDismiss;

  /// No description provided for @onboardingSessionReminder.
  ///
  /// In en, this message translates to:
  /// **'Session reminder'**
  String get onboardingSessionReminder;

  /// No description provided for @onboardingDeadlineReminder.
  ///
  /// In en, this message translates to:
  /// **'Deadline reminder'**
  String get onboardingDeadlineReminder;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock Deadly Premium'**
  String get paywallTitle;

  /// No description provided for @paywallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accelerate your learning with smart planning'**
  String get paywallSubtitle;

  /// No description provided for @paywallFeature1.
  ///
  /// In en, this message translates to:
  /// **'Unlimited deadlines & subjects'**
  String get paywallFeature1;

  /// No description provided for @paywallFeature2.
  ///
  /// In en, this message translates to:
  /// **'Smart auto-planning for your study sessions'**
  String get paywallFeature2;

  /// No description provided for @paywallFeature3.
  ///
  /// In en, this message translates to:
  /// **'Distributes sessions evenly before your deadline'**
  String get paywallFeature3;

  /// No description provided for @paywallYearlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get paywallYearlyLabel;

  /// No description provided for @paywallYearlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{pricePerMonth} / month, billed annually'**
  String paywallYearlySubtitle(String pricePerMonth);

  /// No description provided for @paywallYearlySubtitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Billed annually'**
  String get paywallYearlySubtitleFallback;

  /// No description provided for @paywallYearlySaveBadge.
  ///
  /// In en, this message translates to:
  /// **'SAVE {percent}%'**
  String paywallYearlySaveBadge(int percent);

  /// No description provided for @paywallYearlyValueBadge.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get paywallYearlyValueBadge;

  /// No description provided for @paywallMonthlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get paywallMonthlyLabel;

  /// No description provided for @paywallMonthlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get paywallMonthlySubtitle;

  /// No description provided for @paywallPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get paywallPeriodMonth;

  /// No description provided for @paywallPeriodYear.
  ///
  /// In en, this message translates to:
  /// **'per year'**
  String get paywallPeriodYear;

  /// No description provided for @paywallNoOfferings.
  ///
  /// In en, this message translates to:
  /// **'No offerings available. Please check back later.'**
  String get paywallNoOfferings;

  /// No description provided for @paywallCtaButton.
  ///
  /// In en, this message translates to:
  /// **'UPGRADE TO PREMIUM'**
  String get paywallCtaButton;

  /// No description provided for @paywallRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get paywallRestorePurchases;

  /// No description provided for @paywallDisclaimerText.
  ///
  /// In en, this message translates to:
  /// **'Auto-renews until cancelled. Manage in your Apple ID settings.'**
  String get paywallDisclaimerText;

  /// No description provided for @paywallDisclaimerTextPlay.
  ///
  /// In en, this message translates to:
  /// **'Auto-renews until cancelled. Manage in your Google Play settings.'**
  String get paywallDisclaimerTextPlay;

  /// No description provided for @paywallTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get paywallTermsOfUse;

  /// No description provided for @paywallPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get paywallPrivacyPolicy;

  /// No description provided for @paywallLegalSeparator.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get paywallLegalSeparator;

  /// No description provided for @paywallErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get paywallErrorGeneric;

  /// No description provided for @paywallErrorNoPurchases.
  ///
  /// In en, this message translates to:
  /// **'No previous purchases found.'**
  String get paywallErrorNoPurchases;

  /// No description provided for @paywallErrorRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed. Please try again.'**
  String get paywallErrorRestoreFailed;

  /// No description provided for @profilePremiumBadge.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get profilePremiumBadge;

  /// No description provided for @profilePremiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Deadly Premium'**
  String get profilePremiumTitle;

  /// No description provided for @profileUpgradeTitle.
  ///
  /// In en, this message translates to:
  /// **'DEADLY PREMIUM'**
  String get profileUpgradeTitle;

  /// No description provided for @profilePremiumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription'**
  String get profilePremiumSubtitle;

  /// No description provided for @profileUpgradeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features'**
  String get profileUpgradeSubtitle;

  /// No description provided for @profileUpgradeButton.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get profileUpgradeButton;

  /// No description provided for @profileManageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription via the App Store settings.'**
  String get profileManageSubscription;

  /// No description provided for @profileManageSubscriptionPlay.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription via the Google Play settings.'**
  String get profileManageSubscriptionPlay;

  /// No description provided for @autoPlanErrorNoAvailableDays.
  ///
  /// In en, this message translates to:
  /// **'No available days found before the deadline.'**
  String get autoPlanErrorNoAvailableDays;

  /// No description provided for @autoPlanSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session planned!} other{{count} sessions planned!}}'**
  String autoPlanSuccessSnack(int count);

  /// No description provided for @addGoalSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Deadline added successfully!} =1{Deadline and 1 session added!} other{Deadline and {count} sessions added!}}'**
  String addGoalSuccessSnack(int count);

  /// No description provided for @addGoalScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Deadline'**
  String get addGoalScreenTitle;

  /// No description provided for @premiumAutoPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium Feature'**
  String get premiumAutoPlanTitle;

  /// No description provided for @premiumAutoPlanMessage.
  ///
  /// In en, this message translates to:
  /// **'Auto-planning is a Deadly Premium feature. Upgrade to automatically schedule your study sessions.'**
  String get premiumAutoPlanMessage;

  /// No description provided for @premiumGoalLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Deadline Limit Reached'**
  String get premiumGoalLimitTitle;

  /// No description provided for @premiumGoalLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached your deadline limit. Upgrade to Deadly Premium for unlimited deadlines.'**
  String get premiumGoalLimitMessage;

  /// No description provided for @premiumDialogUpgradeButton.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get premiumDialogUpgradeButton;

  /// No description provided for @premiumDialogNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get premiumDialogNotNow;

  /// No description provided for @premiumDialogWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad to try once'**
  String get premiumDialogWatchAd;

  /// No description provided for @premiumDialogWatchAdForDeadline.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad for one more'**
  String get premiumDialogWatchAdForDeadline;

  /// No description provided for @premiumDialogAdLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading ad...'**
  String get premiumDialogAdLoading;

  /// Shown once after a freeze automatically rescued the streak
  ///
  /// In en, this message translates to:
  /// **'A streak freeze covered your missed day. {count} left.'**
  String streakFreezeUsed(int count);

  /// Same, when more than one day was covered at once
  ///
  /// In en, this message translates to:
  /// **'Streak freezes covered {days} missed days. {count} left.'**
  String streakFreezeUsedPlural(int days, int count);

  /// Headline of the dialog shown when the study streak grows
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Day one} other{{days} days in a row}}'**
  String streakCelebrationTitle(int days);

  /// Supporting line under the streak celebration headline
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{You studied today. Come back tomorrow to start a streak.} other{Every session counts. Keep it going tomorrow.}}'**
  String streakCelebrationBody(int days);

  /// Dismiss button on the streak celebration dialog
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get streakCelebrationButton;

  /// Headline of the dialog shown when a freeze covered a missed day
  ///
  /// In en, this message translates to:
  /// **'Streak saved'**
  String get streakFreezeTitle;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
