// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get aboutDescription =>
      'Bileklik shows the measurements of your JCV8 ECG wristband on your phone.';

  @override
  String get aboutLicenses => 'Open source licenses';

  @override
  String get aboutMedical =>
      'This app is not a medical device; consult your doctor for diagnosis and treatment. Blood pressure values are estimates.';

  @override
  String get aboutPrivacy =>
      'Your measurements stay on this phone. When sharing arrives, you will decide who sees what.';

  @override
  String aboutVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get accountCodeCopied => 'Recovery code copied';

  @override
  String get accountCopy => 'Copy';

  @override
  String get accountEraseButton => 'Delete';

  @override
  String get accountEraseConfirmTitle => 'Delete portal data?';

  @override
  String get accountEraseInfo =>
      'All measurements uploaded to the portal are deleted and all your sharing ends. Data on your phone stays. Access logs are kept because of legal duties.';

  @override
  String get accountEraseTitle => 'Delete my portal data';

  @override
  String accountErased(int count) {
    return '$count measurements deleted from the portal.';
  }

  @override
  String get accountMenuSubtitle => 'Recovery code, restore account';

  @override
  String get accountRecoveryInfo =>
      'If you change phones or delete the app, this code brings back your doctor and institution connections. Write it down somewhere safe and don\'t share it.';

  @override
  String get accountRecoveryTitle => 'Recovery code';

  @override
  String get accountRenew => 'Create new code';

  @override
  String get accountRenewConfirmBody => 'The old code will stop working.';

  @override
  String get accountRenewConfirmTitle => 'Create a new code?';

  @override
  String get accountRestoreButton => 'Restore';

  @override
  String get accountRestoreConfirm => 'Restore account?';

  @override
  String get accountRestoreField => 'Recovery code';

  @override
  String get accountRestoreInfo =>
      'Enter the recovery code from your old phone. Your old account replaces the portal account on this phone.';

  @override
  String get accountRestoreInvalid =>
      'The code is invalid or has already been used.';

  @override
  String get accountRestoreTitle => 'Restore my account';

  @override
  String get accountRestored => 'Your account has been restored.';

  @override
  String get accountTitle => 'Portal account';

  @override
  String get achFirstEcg => 'First ECG';

  @override
  String get achFirstEcgText => 'You recorded your first ECG.';

  @override
  String get achFirstSync => 'First step';

  @override
  String get achFirstSyncText =>
      'Your first readings arrived from the wristband.';

  @override
  String get achGoalStreak7 => 'A week without a break';

  @override
  String get achGoalStreak7Text => 'Step goal 7 days in a row.';

  @override
  String get achMarathonWeek => 'Marathon week';

  @override
  String get achMarathonWeekText => '42.2 km in one week.';

  @override
  String get achSleepStreak7 => 'Regular sleep';

  @override
  String get achSleepStreak7Text =>
      'At least 7 hours of sleep 7 nights in a row.';

  @override
  String get achSteps10k => '10,000 steps';

  @override
  String get achSteps10kText => '10,000 steps in one day.';

  @override
  String get achSteps20k => '20,000 steps';

  @override
  String get achSteps20kText => '20,000 steps in one day.';

  @override
  String get achWear30 => 'Faithful wearer';

  @override
  String get achWear30Text => 'You wore the wristband on 30 different days.';

  @override
  String get achWorkouts10 => '10 workouts';

  @override
  String get achWorkouts10Text => '10 workouts recorded in total.';

  @override
  String achievementEarned(Object date) {
    return 'Earned on $date';
  }

  @override
  String get achievementProgress => 'Progress';

  @override
  String get achievementsTitle => 'Badges';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionClose => 'Close';

  @override
  String get allDayHeartRateFailed =>
      'The setting couldn\'t be saved to the wristband. Please try again.';

  @override
  String get allDayHeartRateSubtitle =>
      'When off, the wristband doesn\'t record your heart rate during the day.';

  @override
  String get allDayHeartRateTitle => 'All-day heart rate';

  @override
  String get appTitle => 'Bileklik';

  @override
  String get autoMeasureAllDay => 'All day';

  @override
  String get autoMeasureConnect => 'Connect';

  @override
  String get autoMeasureDays => 'Days';

  @override
  String get autoMeasureEnd => 'End';

  @override
  String get autoMeasureEveryDay => 'Every day';

  @override
  String autoMeasureEveryHours(int hours) {
    return 'Every $hours h';
  }

  @override
  String autoMeasureEveryMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String get autoMeasureHours => 'Hours';

  @override
  String get autoMeasureInterval => 'Interval';

  @override
  String get autoMeasureIntro =>
      'The band measures on its own during the hours you choose. Each measurement takes 1 minute; shorter intervals drain the battery faster.';

  @override
  String get autoMeasureLoadFailed => 'Couldn\'t read the band\'s settings.';

  @override
  String autoMeasureNextDay(String time) {
    return '$time (next day)';
  }

  @override
  String get autoMeasureNoDays => 'Keep at least one day selected.';

  @override
  String get autoMeasureNotConnected =>
      'Connect the band to see and change its settings.';

  @override
  String get autoMeasureOff => 'Off';

  @override
  String get autoMeasureRetry => 'Try again';

  @override
  String get autoMeasureSameTime => 'Start and end can\'t be the same.';

  @override
  String get autoMeasureSaveFailed =>
      'Couldn\'t save the setting to the band. Try again.';

  @override
  String get autoMeasureSleepNote =>
      'While you sleep, the band measures heart rate every 5 minutes.';

  @override
  String get autoMeasureStart => 'Start';

  @override
  String get autoMeasureTitle => 'Automatic measurement';

  @override
  String autoMeasureTurnOn(String name) {
    return 'Automatic $name measurement';
  }

  @override
  String get bandAnxious => 'Anxious';

  @override
  String get bandCalm => 'Calm';

  @override
  String get bandGood => 'Good';

  @override
  String get bandGreat => 'Great';

  @override
  String get bandLow => 'Low';

  @override
  String get bandMild => 'Mild';

  @override
  String get bandNormal => 'Normal';

  @override
  String get bandTense => 'Tense';

  @override
  String get bmiNormal => 'Healthy weight';

  @override
  String get bmiObese => 'Obesity';

  @override
  String get bmiOver => 'Overweight';

  @override
  String get bmiUnder => 'Underweight';

  @override
  String get bodyAdd => 'Add entry';

  @override
  String get bodyBmiNeedsHeight => 'Enter your height to see your BMI.';

  @override
  String get bodyBmiNote =>
      'BMI is a general guide for adults; it can be misleading for very muscular people, during pregnancy and for children.';

  @override
  String bodyChange(String change) {
    return '$change since last entry';
  }

  @override
  String get bodyChartEmpty => 'No entries in this period.';

  @override
  String get bodyDate => 'Date';

  @override
  String get bodyDelete => 'Delete';

  @override
  String bodyDeleteBody(String date) {
    return 'The entry from $date will be removed from this phone.';
  }

  @override
  String get bodyDeleteTitle => 'Delete entry?';

  @override
  String get bodyEmpty =>
      'Enter your weight whenever you weigh yourself and follow the trend on the chart.';

  @override
  String get bodyHeight => 'Height';

  @override
  String get bodyHistory => 'History';

  @override
  String get bodyMuscleTooHigh => 'Muscle mass can\'t exceed weight';

  @override
  String get bodyNoChange => 'Same as last entry';

  @override
  String get bodyNote =>
      'Entries are stored only on this phone. If the wristband is connected, your weight is also sent to it for calorie estimates.';

  @override
  String bodyOptional(String name) {
    return '$name (optional)';
  }

  @override
  String get bodyRange3Months => '3 months';

  @override
  String bodyRangeError(String min, String max) {
    return 'Must be between $min and $max';
  }

  @override
  String get bodyRangeMonth => '1 month';

  @override
  String get bodyRangeYear => '1 year';

  @override
  String get bodySave => 'Save';

  @override
  String get bodySheetTitle => 'New entry';

  @override
  String get bodyTitle => 'Weight and body';

  @override
  String get bodyToday => 'Today';

  @override
  String get clock12 => '12-hour (AM/PM)';

  @override
  String get clock24 => '24-hour';

  @override
  String get clockSystem => 'Follow language';

  @override
  String get clockTitle => 'Time format';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get communityAccept => 'Join';

  @override
  String get communityAlertsBody =>
      'If the heart rate, SpO2, blood pressure or body temperature you share drops or rises for a sustained time, group members see an alert in the app. An alert is not a diagnosis.';

  @override
  String get communityAlertsNeedScope =>
      'First share heart rate, SpO2, blood pressure or body temperature.';

  @override
  String get communityAlertsTitle => 'Alert the group in an emergency';

  @override
  String get communityAnswered => 'Answered';

  @override
  String get communityCodeCopied => 'Code copied';

  @override
  String get communityCodeInvalid => 'No group found with this code.';

  @override
  String get communityCodeLabel => 'Group code';

  @override
  String communityConsentSince(Object date) {
    return 'Permission given: $date';
  }

  @override
  String get communityCopyCode => 'Copy code';

  @override
  String get communityDisplayName => 'Your display name';

  @override
  String get communityDisplayNameEmpty => 'Not set yet';

  @override
  String get communityDisplayNameHint => 'e.g. Alex';

  @override
  String get communityDisplayNameLabel => 'Your name';

  @override
  String get communityDisplayNameNote =>
      'Only people in your groups see it. You can change it at any time.';

  @override
  String get communityOffline =>
      'Can\'t reach the server. Groups and invites will update when you\'re back online.';

  @override
  String get communityShareCode => 'Share';

  @override
  String communityShareCodeText(Object code) {
    return 'Join my Bileklik health group: in the app, go to Profile > Health community > Join with a code and enter $code.';
  }

  @override
  String get communityCreate => 'Create';

  @override
  String get communityCreateGroup => 'Create a new group';

  @override
  String get communityDecline => 'Decline';

  @override
  String get communityDelete => 'Delete group';

  @override
  String communityDeleteConfirm(Object group) {
    return '\"$group\" will be deleted and all sharing in it ends.';
  }

  @override
  String get communityGroupName => 'Group name';

  @override
  String get communityGroupNameHint => 'e.g. My family';

  @override
  String get communityInvite => 'Invite a member';

  @override
  String communityInviteCodeBody(Object name) {
    return 'Share this code with $name. They can join from Health community > Join with a code.';
  }

  @override
  String get communityInviteCodeTitle => 'Invitation code';

  @override
  String get communityInviteName => 'Name of the person to invite';

  @override
  String get communityInviteSend => 'Invite';

  @override
  String get communityJoinWithCode => 'Join with a code';

  @override
  String get communityJoinedEmpty =>
      'You can join with an invitation or a group code.';

  @override
  String get communityJoinedGroups => 'Groups I\'ve joined';

  @override
  String communityJoinedMessage(Object group) {
    return 'You joined \"$group\".';
  }

  @override
  String get communityLeave => 'Leave group';

  @override
  String communityLeaveConfirm(Object group) {
    return 'When you leave \"$group\", its members can no longer see the data you share.';
  }

  @override
  String communityMemberCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get communityMembers => 'Members';

  @override
  String get communityMessages => 'Messages';

  @override
  String get communityMessagesEmpty => 'No messages yet.';

  @override
  String communityMsgInvite(Object name, Object group) {
    return '$name invited you to the group \"$group\".';
  }

  @override
  String communityMsgJoined(Object name, Object group) {
    return '$name joined \"$group\".';
  }

  @override
  String get communityMyGroups => 'My groups';

  @override
  String get communityMyGroupsEmpty =>
      'You don\'t have a group yet. Create one and invite your family.';

  @override
  String get communityMyShareNote =>
      'Only members of this group can see it. Nothing is shared until you turn it on.';

  @override
  String get communityMyShareTitle => 'What you share with this group';

  @override
  String get communityOwner => 'Owner';

  @override
  String communityOwnerName(Object name) {
    return 'Owner: $name';
  }

  @override
  String get communityPending => 'Invitation pending';

  @override
  String get communityPrivacyNote =>
      'Your health data is shared only with the groups you choose, and only the types you choose. You can withdraw permission at any time.';

  @override
  String get communityRemoveMember => 'Remove from group';

  @override
  String communityShares(Object types) {
    return 'Shares: $types';
  }

  @override
  String get communitySharesNothing => 'Not sharing anything yet';

  @override
  String get communityUnnamedMember => 'A member';

  @override
  String get communityYou => 'You';

  @override
  String get connActive => 'My connections';

  @override
  String connAgree(Object name) {
    return 'I have read this information and explicitly consent to sharing the data I selected with $name for the purpose above.';
  }

  @override
  String get connCodeInvalid =>
      'This code is invalid, already used or expired. Ask your doctor for a new code.';

  @override
  String get connTooManyTries =>
      'Too many wrong codes. Wait a minute and try again.';

  @override
  String get connDemoServer =>
      'This app version isn\'t connected to the portal (demo). Codes from the doctor portal don\'t work here; only the sample code DRK482 does.';

  @override
  String get connDemoCode =>
      'Demo version: this code isn\'t recognised. A doctor portal code needs the app version connected to the portal.';

  @override
  String connServer(String server) {
    return 'Server: $server';
  }

  @override
  String connServerRestarted(int minutes) {
    return 'Code not found. The test server restarted $minutes minutes ago; a code created before that was deleted. Create a new code in the portal.';
  }

  @override
  String get connUploadTitle => 'Sending to the portal';

  @override
  String get connUploadNever =>
      'Nothing sent yet. If the phone has no measurements to share there is nothing to send; once the wristband connects and syncs, data goes automatically.';

  @override
  String connUploadDone(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count measurements',
      one: '1 measurement',
      zero: 'no new measurements',
    );
    return 'Last sent $time: $_temp0';
  }

  @override
  String get connUploadFailed =>
      'The last send failed. Check your internet connection and try again.';

  @override
  String get connUploadBusy => 'Sending…';

  @override
  String get connUploadNow => 'Send now';

  @override
  String get connConfirm => 'Agree and connect';

  @override
  String connConnected(Object name) {
    return 'Connected with $name.';
  }

  @override
  String get connConsentTitle => 'Explicit consent';

  @override
  String get connDisconnect => 'Remove connection';

  @override
  String connDisconnectConfirm(Object name) {
    return '$name will no longer see your new data. You can ask them to delete data that was already shared.';
  }

  @override
  String get connDuration => 'Duration';

  @override
  String connDurationText(Object date, Object days) {
    return 'Until $date ($days days). Sharing stops by itself when this ends, and you can remove it earlier.';
  }

  @override
  String get connEmpty => 'You have no connections yet.';

  @override
  String get connEnterCode => 'Enter invitation code';

  @override
  String get connIntro =>
      'Your doctor or a study you take part in gives you an invitation code. When you enter it, you see who is asking, for which data and for how long, and you decide.';

  @override
  String get connKindClinician => 'Doctor';

  @override
  String get connKindResearch => 'Research institution';

  @override
  String get connPurpose => 'Purpose';

  @override
  String get connQrInvalid => 'This QR code doesn\'t contain an invite code.';

  @override
  String get connRequested => 'Requested data';

  @override
  String get connRequestedNote =>
      'Choose what you want to share. Anything you don\'t choose stays private.';

  @override
  String get connRights =>
      'Your data is processed under data protection law (KVKK). You have the right to access your data and to ask for it to be corrected or deleted.';

  @override
  String get connScan => 'Scan QR code';

  @override
  String get connScanHint =>
      'Hold the QR code from your doctor or research institution inside the frame.';

  @override
  String get connSelectAll => 'Select all';

  @override
  String get connServerError =>
      'Couldn\'t reach the server. Check your internet connection and try again.';

  @override
  String get connShared => 'Shared data';

  @override
  String connSharedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count data types',
      one: '1 data type',
    );
    return '$_temp0';
  }

  @override
  String connSince(Object date) {
    return 'Since $date';
  }

  @override
  String connUntil(Object date) {
    return 'Until $date';
  }

  @override
  String get continueButton => 'Continue';

  @override
  String get deviceAddress => 'Address';

  @override
  String get deviceBattery => 'Battery';

  @override
  String deviceBatteryValue(Object value) {
    return '$value%';
  }

  @override
  String get deviceConnected => 'Connected';

  @override
  String get deviceDisconnect => 'Disconnect';

  @override
  String get deviceDisconnected => 'Not connected';

  @override
  String get deviceFirmware => 'Firmware';

  @override
  String get deviceLastSync => 'Last sync';

  @override
  String get devicePairNew => 'Pair another wristband';

  @override
  String get deviceSectionSettings => 'Band settings';

  @override
  String get deviceStatus => 'Status';

  @override
  String durationHours(Object h) {
    return '$h h';
  }

  @override
  String durationHoursMinutes(Object h, Object m) {
    return '$h h $m min';
  }

  @override
  String durationMinutes(Object m) {
    return '$m min';
  }

  @override
  String ecgAverageBpm(Object bpm) {
    return '$bpm bpm average';
  }

  @override
  String get ecgAverageHeartRate => 'Average heart rate';

  @override
  String get ecgBeats => 'Beats';

  @override
  String get ecgBpm => 'bpm';

  @override
  String get ecgCancel => 'Cancel reading';

  @override
  String get ecgConnectFirst => 'Connect your wristband on the Home tab first.';

  @override
  String ecgDetailTitle(Object date, Object time) {
    return 'ECG · $date $time';
  }

  @override
  String get ecgDisclaimer =>
      'This reading does not replace a medical diagnosis. If you have chest pain, shortness of breath or feel faint, call your local emergency number right away.';

  @override
  String get ecgHowToSteps =>
      '1. Wear the wristband snugly on your wrist.\n2. Sit down and rest your arm on a table.\n3. Lightly touch the electrode on top of the wristband with a finger of your other hand.\n4. Stay still and don\'t talk for 30 seconds.';

  @override
  String get ecgHowToTitle => 'How to measure';

  @override
  String get ecgKeepStill =>
      'Keep your finger on the electrode and stay still.';

  @override
  String get ecgMeasuringTitle => 'Recording ECG';

  @override
  String get ecgMs => 'ms';

  @override
  String get ecgNoHeartRate => 'Couldn\'t calculate heart rate';

  @override
  String get ecgNoRecords => 'No ECG recordings yet.';

  @override
  String get ecgRange => 'Range';

  @override
  String ecgRangeValue(Object min, Object max) {
    return '$min-$max';
  }

  @override
  String ecgRecordHeader(Object seconds, Object perRow) {
    return 'Recording ($seconds s, $perRow s per row)';
  }

  @override
  String ecgRecordSubtitle(Object when, Object seconds) {
    return '$when · $seconds s';
  }

  @override
  String get ecgRecordsTitle => 'Recordings';

  @override
  String get ecgSdnn => 'Variability (SDNN)';

  @override
  String ecgSecondsLeft(Object seconds) {
    return '$seconds s';
  }

  @override
  String get ecgStartButton => 'Start 30-second reading';

  @override
  String get ecgTitle => 'ECG';

  @override
  String energyDayTitle(Object date) {
    return 'Energy on $date';
  }

  @override
  String get energyDrain => 'Used during the day';

  @override
  String get energyEmpty =>
      'Energy needs last night\'s sleep or an HRV reading.';

  @override
  String get energyHigh => 'Your energy is high';

  @override
  String get energyLow => 'Your energy is low; make time to rest';

  @override
  String get energyMedium => 'Your energy is moderate';

  @override
  String get energyNote =>
      'Sleep duration and depth, and HRV compared with the past two weeks, fill your energy; steps and stress use it up during the day. This is the app\'s own estimate, not a medical measurement.';

  @override
  String get energyRecovery => 'Recovery';

  @override
  String energySemantics(Object score, Object level) {
    return 'Energy $score/100, $level';
  }

  @override
  String get energySleep => 'Sleep';

  @override
  String get energyTitle => 'Energy';

  @override
  String get exerciseConnectFirst =>
      'Connect your wristband on the Home tab first.';

  @override
  String get exerciseConnectHint =>
      'Connect your wristband to see past workouts.';

  @override
  String exerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workouts',
      one: '1 workout',
    );
    return '$_temp0';
  }

  @override
  String get exerciseEmpty => 'No workouts yet.';

  @override
  String exerciseInProgress(Object sport) {
    return '$sport in progress';
  }

  @override
  String get exerciseLast30Days => 'Last 30 days';

  @override
  String exercisePausedAt(Object time) {
    return 'Paused · $time';
  }

  @override
  String get exerciseStart => 'Start a workout';

  @override
  String get exerciseThisWeek => 'This week';

  @override
  String get exportEmpty => 'No records to export in this period.';

  @override
  String get exportFailed =>
      'The file couldn\'t be prepared. Please try again.';

  @override
  String get exportIncludeEcg => 'Include ECG recordings';

  @override
  String get exportIncludeEcgNote => 'Raw ECG data makes the file larger.';

  @override
  String get exportIntro =>
      'Your measurements are prepared as a FHIR R4 file, the common format of health systems. You can send it to your doctor or open it in an app that reads this format.';

  @override
  String get exportPeriod => 'Period';

  @override
  String get exportPrivacy =>
      'The file contains health data. Share it only with people and institutions you trust. It doesn\'t contain your name, only a pseudonymous ID specific to this phone.';

  @override
  String exportRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get exportShare => 'Share file';

  @override
  String get exportTitle => 'Export my data';

  @override
  String familyAlertBloodPressure(
    String name,
    String systolic,
    String diastolic,
  ) {
    return '$name: very high blood pressure ($systolic/$diastolic, estimated)';
  }

  @override
  String familyAlertFever(String name, String value) {
    return '$name: fever ($value)';
  }

  @override
  String familyAlertHeartRateHigh(String name, String value) {
    return '$name: high heart rate (highest $value bpm)';
  }

  @override
  String familyAlertHeartRateLow(String name, String value) {
    return '$name: low heart rate (lowest $value bpm)';
  }

  @override
  String get familyAlertNote =>
      'This is an automatic alert, not a diagnosis. If you cannot reach them and it is urgent, call your local emergency number.';

  @override
  String familyAlertSpo2Low(String name, String value) {
    return '$name: low SpO2 (lowest $value%)';
  }

  @override
  String familyAlertTime(String start, String end) {
    return '$start – $end';
  }

  @override
  String get familyAlertTitle => 'Family alert';

  @override
  String feedbackDetailsValue(String version, String platform) {
    return 'Version $version · $platform';
  }

  @override
  String get feedbackIncludeDetails => 'Include version and device info';

  @override
  String get feedbackIntro =>
      'Found a bug or have an idea? Tell us and we\'ll pass it to the team.';

  @override
  String get feedbackMessageHint => 'What happened, and what did you expect?';

  @override
  String get feedbackMessageLabel => 'Your message';

  @override
  String get feedbackPrivacy =>
      'Your name, ID and health data are not sent. Please don\'t include personal details.';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackThanks => 'Thanks, we got your feedback.';

  @override
  String get feedbackTopicBug => 'Bug';

  @override
  String get feedbackTopicIdea => 'Idea';

  @override
  String get feedbackTopicOther => 'Other';

  @override
  String get healthBloodPressure => 'Blood pressure';

  @override
  String healthBloodPressureSubtitle(Object details) {
    return 'Estimated · $details';
  }

  @override
  String get healthConnectHint =>
      'Connect your wristband on the Home tab to see your data.';

  @override
  String get healthEcg => 'ECG';

  @override
  String healthEcgLast(Object time) {
    return 'Last reading · $time';
  }

  @override
  String get healthEcgPrompt => 'Take a 30-second reading';

  @override
  String healthLastSync(Object time) {
    return 'Last updated $time';
  }

  @override
  String get healthNoMeasurement => 'No readings';

  @override
  String get healthNoRecord => 'No data';

  @override
  String get healthSleep => 'Sleep';

  @override
  String healthSleepLastNight(Object start, Object end) {
    return 'Last night · $start - $end';
  }

  @override
  String healthStepsToday(Object goal) {
    return 'Today · goal $goal';
  }

  @override
  String get healthSyncTooltip => 'Update from wristband';

  @override
  String get healthSyncing => 'Getting data from your wristband…';

  @override
  String healthWeightBmi(String bmi, String when) {
    return 'BMI $bmi · $when';
  }

  @override
  String get healthWeightPrompt => 'Enter your weight';

  @override
  String homeActiveGoal(Object minutes) {
    return 'Goal $minutes min';
  }

  @override
  String get homeActiveTime => 'Active time';

  @override
  String get homeAverageStress => 'Average stress';

  @override
  String homeAverageStressBand(Object band) {
    return 'Average stress · $band';
  }

  @override
  String homeAverageValue(Object value) {
    return 'Avg. $value';
  }

  @override
  String get homeBalance => 'Balance';

  @override
  String get homeBloodOxygen => 'Blood oxygen';

  @override
  String homeBpm(Object value) {
    return '$value bpm';
  }

  @override
  String get homeCalories => 'Calories';

  @override
  String homeChartNoData(Object title) {
    return '$title: no measurements';
  }

  @override
  String homeChartSemantics(Object title, Object min, Object max, Object unit) {
    return '$title: lowest $min, highest $max $unit';
  }

  @override
  String get homeConnectTooltip => 'Connect to wristband';

  @override
  String get homeConnected => 'Connected';

  @override
  String homeConnectedBattery(Object percent) {
    return 'Connected · $percent%';
  }

  @override
  String get homeConnecting => 'Connecting…';

  @override
  String get homeDaySummary => 'Day summary';

  @override
  String homeDeepSleep(Object duration) {
    return 'Deep sleep $duration';
  }

  @override
  String get homeDisconnectTooltip => 'Disconnect';

  @override
  String get homeEcg => 'ECG';

  @override
  String homeEcgSubtitle(Object bpm, Object seconds) {
    return '$bpm bpm · $seconds s';
  }

  @override
  String homeEcgSubtitleNoHr(Object seconds) {
    return '$seconds s';
  }

  @override
  String get homeGoodAfternoon => 'Good afternoon';

  @override
  String get homeGoodEvening => 'Good evening';

  @override
  String get homeGoodMorning => 'Good morning';

  @override
  String get homeHeartRateHint =>
      'Wear the wristband all day to see your heart rate.';

  @override
  String get homeHeartRateLabel => 'Heart rate';

  @override
  String get homeHeroEmpty => 'Connect your wristband to see your heart rate.';

  @override
  String homeHeroSemantics(Object value) {
    return 'Heart rate $value bpm';
  }

  @override
  String get homeHourlyStressSemantics => 'Hourly stress bars';

  @override
  String get homeHrvLabel => 'Heart rate variability';

  @override
  String get homeKcal => 'kcal';

  @override
  String homeKm(Object value) {
    return '$value km';
  }

  @override
  String homeLastMeasured(Object time) {
    return 'Last reading $time';
  }

  @override
  String get homeListSeparator => ', ';

  @override
  String get homeLive => 'Live';

  @override
  String get homeMeasureNow => 'Measure now';

  @override
  String homeMs(Object value) {
    return '$value ms';
  }

  @override
  String get homeNextDay => 'Next day';

  @override
  String get homeNoRecord => 'No record';

  @override
  String get homeNoSleepLastNight => 'No sleep recorded last night';

  @override
  String get homeNoSleepPastHint =>
      'Summaries appear here for days you wore the wristband.';

  @override
  String get homeNoSleepStages => 'No sleep stages';

  @override
  String get homeNoSleepThisDay => 'No sleep record for this day';

  @override
  String get homeNoSleepTonightHint =>
      'Wear the wristband tonight, and your sleep and recovery summary will be here in the morning.';

  @override
  String get homeNotConnected => 'Not connected';

  @override
  String homePercent(Object value) {
    return '$value%';
  }

  @override
  String get homePickDay => 'Select a day';

  @override
  String get homePrevDay => 'Previous day';

  @override
  String get homeQuickActions => 'Quick actions';

  @override
  String get homeQuickHeartRate => 'Measure HR';

  @override
  String get homeQuickSync => 'Sync';

  @override
  String homeRange(Object min, Object max) {
    return '$min–$max';
  }

  @override
  String get homeRecovery => 'Recovery';

  @override
  String homeRestingHr(Object value) {
    return 'Resting $value bpm';
  }

  @override
  String get homeSleep => 'Sleep';

  @override
  String homeSleepStageItem(Object stage, Object duration) {
    return '$stage $duration';
  }

  @override
  String homeSleepStagesSemantics(Object stages) {
    return 'Sleep stages: $stages';
  }

  @override
  String homeSleptHrvBandSummary(Object duration, Object hrv, Object band) {
    return 'You slept $duration, and your overnight HRV averaged $hrv ms ($band).';
  }

  @override
  String homeSleptHrvSummary(Object duration, Object hrv) {
    return 'You slept $duration, and your overnight HRV averaged $hrv ms.';
  }

  @override
  String homeSleptSummary(Object duration) {
    return 'You slept $duration.';
  }

  @override
  String get homeSpo2Hint =>
      'Wear the wristband all day to see your blood oxygen.';

  @override
  String get homeStartWorkout => 'Start workout';

  @override
  String homeStepGoal(Object goal) {
    return 'Goal: $goal steps';
  }

  @override
  String homeStepGoalProgress(Object percent, Object goal) {
    return '$percent% · goal $goal';
  }

  @override
  String homeStepGoalSemantics(Object steps, Object goal, Object percent) {
    return 'Step goal: $steps of $goal, $percent percent';
  }

  @override
  String get homeSteps => 'Steps';

  @override
  String get homeStressHint =>
      'Stress and HRV are measured during the day while you wear the wristband.';

  @override
  String get homeStressLevel => 'Stress level';

  @override
  String get homeStressLoad => 'Stress load';

  @override
  String get homeSyncing => 'Syncing…';

  @override
  String get homeTimeline => 'Timeline';

  @override
  String get homeTimelineEmpty =>
      'Your workouts, ECGs and sleep appear here in time order.';

  @override
  String get homeTimelineSubtitle => 'Today\'s records';

  @override
  String get homeToday => 'Today';

  @override
  String homeWeekdayDate(Object weekday, Object date) {
    return '$weekday, $date';
  }

  @override
  String get homeWokeUp => 'You woke up';

  @override
  String homeWokeUpSubtitle(Object duration, Object time) {
    return '$duration asleep · in bed at $time';
  }

  @override
  String homeWorkoutSubtitle(Object duration, Object kcal) {
    return '$duration · $kcal kcal';
  }

  @override
  String get homeYesterday => 'Yesterday';

  @override
  String get hpActivity => 'Steps, distance and calories';

  @override
  String get hpAuto =>
      'New data is sent automatically after each wristband sync.';

  @override
  String get hpBody => 'Weight, body fat and BMI';

  @override
  String get hpChooseTypes => 'Data to send';

  @override
  String hpConnect(Object platform) {
    return 'Connect to $platform';
  }

  @override
  String get hpConnected => 'Connected';

  @override
  String hpDenied(Object platform) {
    return 'Permission was not granted. You can allow it in $platform settings.';
  }

  @override
  String get hpDisconnect => 'Stop sending';

  @override
  String hpDisconnectNote(Object platform) {
    return 'Data already written stays in $platform; use $platform settings to delete it.';
  }

  @override
  String get hpExportNow => 'Send now';

  @override
  String hpExported(Object records) {
    return '$records sent';
  }

  @override
  String get hpHrv => 'Heart rate variability (HRV)';

  @override
  String hpIntro(Object platform) {
    return 'Your wristband data is written to $platform, where other health apps on your phone can see it. You choose which types are sent.';
  }

  @override
  String hpLastExport(Object time, Object records) {
    return 'Last sent: $time · $records';
  }

  @override
  String get hpNever => 'Not sent yet';

  @override
  String get hpNotExported =>
      'Blood pressure is an estimate, so it is not sent. Health platforms don\'t accept ECG recordings from other apps.';

  @override
  String get hpNothingNew => 'No new records to send';

  @override
  String hpPermissionNote(Object platform) {
    return 'When you continue, $platform opens its permission screen, where you can also choose one by one.';
  }

  @override
  String hpRecords(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
      zero: 'no records',
    );
    return '$_temp0';
  }

  @override
  String get hpTitle => 'Health app';

  @override
  String hpFailed(Object platform) {
    return 'Couldn\'t finish exporting to $platform. The remaining records will be retried on the next export.';
  }

  @override
  String hpUnavailable(Object platform) {
    return '$platform is not available on this phone. You can install it from Google Play.';
  }

  @override
  String get hpWorkouts => 'Workouts';

  @override
  String get hrvBeats => 'Beats';

  @override
  String get hrvDetailEmpty =>
      'No overnight beat-interval readings in the past week. Wear the wristband while you sleep.';

  @override
  String hrvDetailNight(Object date) {
    return 'Night ending $date';
  }

  @override
  String get hrvDetailNote =>
      'Calculated from beat intervals measured overnight. RMSSD reflects short-term and SDNN overall variability; compare with your own trend.';

  @override
  String get hrvDetailTitle => 'Overnight HRV details';

  @override
  String get hrvMeanHeartRate => 'Average heart rate';

  @override
  String get hrvPnn50 => 'pNN50';

  @override
  String get hrvRmssd => 'RMSSD';

  @override
  String get hrvSdnn => 'SDNN';

  @override
  String get issueBusy =>
      'The wristband is busy with another exercise or measurement.';

  @override
  String get issueFailed =>
      'Could not reach the wristband. Make sure it is nearby and switched on.';

  @override
  String get issueNoEcgSignal =>
      'No ECG data received. Wear the wristband and touch the electrode with your finger.';

  @override
  String get issueNoSpotSignal =>
      'Couldn\'t get a reading. Tighten the band a little and try again.';

  @override
  String get issueNotPaired =>
      'First pair your wristband under Profile > Device.';

  @override
  String get languagePickHint =>
      'You can change this later on the Profile screen.';

  @override
  String get languagePickTitle => 'Choose your language';

  @override
  String get languageSystem => 'Phone language';

  @override
  String get languageTitle => 'Language';

  @override
  String get liveCancel => 'Cancel';

  @override
  String get liveConfirmBody =>
      'Your workout will be saved and a summary shown.';

  @override
  String get liveConfirmTitle => 'End workout';

  @override
  String get liveContinue => 'Resume';

  @override
  String get liveFinish => 'End';

  @override
  String liveInactiveBody(int minutes, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'You took fewer than $steps steps in the last $minutes minutes. End the workout?',
      one:
          'You took fewer than $steps steps in the last minute. End the workout?',
    );
    return '$_temp0';
  }

  @override
  String get liveInactiveTitle => 'Looks like you\'ve stopped moving';

  @override
  String get livePause => 'Pause';

  @override
  String get livePaused => 'Paused';

  @override
  String get measureEcg => 'ECG';

  @override
  String get measureEcgHint => 'With your finger on the electrode';

  @override
  String get measureHeartRate => 'Heart rate';

  @override
  String get measureSheetTitle => 'What would you like to measure?';

  @override
  String get measureSpo2 => 'Blood oxygen (SpO2)';

  @override
  String measureTakes(Object seconds) {
    return 'Takes about $seconds seconds';
  }

  @override
  String get metricBmi => 'BMI';

  @override
  String get metricBodyFat => 'Body fat';

  @override
  String get metricCalories => 'Calories';

  @override
  String get measurementListTitle => 'Detailed Measurements';

  @override
  String get measurementListOpen => 'Detailed measurements';

  @override
  String measurementListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count measurements',
      one: '1 measurement',
    );
    return '$_temp0';
  }

  @override
  String get measurementListEmpty =>
      'No measurements for this period. Wear the wristband; new readings appear here, newest first.';

  @override
  String metricDetailAbove(Object value) {
    return '> $value';
  }

  @override
  String get metricDetailBands => 'Ranges';

  @override
  String get metricDetailBpEstimate =>
      'Blood pressure from the wristband is an estimate. Use an approved blood pressure monitor for diagnosis and treatment.';

  @override
  String get metricDetailDailyAverage => 'Daily average';

  @override
  String get metricDetailNext => 'Next';

  @override
  String get metricDetailNoData => 'No data for this period';

  @override
  String get metricDetailPrevious => 'Previous';

  @override
  String get metricDetailTotal => 'Total';

  @override
  String metricDetailWeekRange(Object start, Object end) {
    return '$start – $end';
  }

  @override
  String get metricDiastolic => 'Blood Pressure (diastolic)';

  @override
  String get metricDistance => 'Distance';

  @override
  String get metricHeartRate => 'Heart Rate';

  @override
  String get metricHrv => 'Heart Rate Variability';

  @override
  String get metricMuscleMass => 'Muscle mass';

  @override
  String get metricPpi => 'Beat interval';

  @override
  String get metricRespiratoryRate => 'Respiratory Rate';

  @override
  String get metricSpo2 => 'Blood Oxygen';

  @override
  String get metricSteps => 'Steps';

  @override
  String get metricStress => 'Stress';

  @override
  String get metricSystolic => 'Blood Pressure (systolic)';

  @override
  String get metricTemperature => 'Body Temperature';

  @override
  String get metricWeight => 'Weight';

  @override
  String get navExercise => 'Exercise';

  @override
  String get navHealth => 'Health';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSemantics => 'Main menu';

  @override
  String get noValue => '--';

  @override
  String get pairBluetoothDenied =>
      'Bluetooth permission is needed to search for the wristband. Allow it for this app in your phone\'s settings and try again.';

  @override
  String get pairBluetoothOff =>
      'Bluetooth is off. Turn on Bluetooth on your phone and try again.';

  @override
  String get pairBluetoothUnsupported =>
      'This device doesn\'t support Bluetooth Low Energy, which the wristband uses.';

  @override
  String get pairCode => 'Pair with address';

  @override
  String get pairCodeHint =>
      'Enter the address printed under the QR code on the box or on the back of the wristband.';

  @override
  String get pairCodeInvalid =>
      'The address has 12 characters, e.g. A1:B2:C3:D4:E5:F6';

  @override
  String get pairCodeLabel => 'Device address';

  @override
  String get pairCodeNotFound => 'No wristband found at this address.';

  @override
  String get pairConnect => 'Connect';

  @override
  String get pairConnected => 'Wristband connected.';

  @override
  String get pairFound => 'Wristbands found';

  @override
  String get pairNoneFound =>
      'No wristband found. Make sure it is charged and nearby, then try again.';

  @override
  String get pairNote =>
      'Charge the wristband and keep it near your phone. Bluetooth must be on.';

  @override
  String get pairQr => 'Scan QR code';

  @override
  String get pairQrHint =>
      'Hold the QR code on the box or on the back of the wristband inside the frame.';

  @override
  String get pairQrInvalid =>
      'This QR code doesn\'t contain a wristband address.';

  @override
  String get pairScan => 'Start search';

  @override
  String get pairScanning => 'Searching…';

  @override
  String pairSignal(Object rssi) {
    return 'Signal $rssi';
  }

  @override
  String get pairSubtitle =>
      'Connect your wristband to bring your measurements to your phone.';

  @override
  String get pairTitle => 'Pair your wristband';

  @override
  String get periodDay => 'Day';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodWeek => 'Week';

  @override
  String get personalInfoTitle => 'Personal info';

  @override
  String get privacyAuditBody =>
      'Every access to your data on the portal, including refused attempts, is logged. You can see in the app who looked and when.';

  @override
  String get privacyAuditTitle => 'Access log';

  @override
  String get privacyContactBody =>
      'The data controller\'s name, address and how to make a request will appear here before release. You can also write to us in the app under Profile > Feedback.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String get privacyDataBody =>
      'What the wristband measures: heart rate, heart rate variability (HRV), blood oxygen (SpO2), ECG, sleep, steps, workouts, body temperature, stress and estimated blood pressure. What you enter: age, height, weight, sex, body composition and reminders. The wristband\'s Bluetooth address. We don\'t ask for your name, national ID number or phone; on the portal you are known by a random pseudonym. You give your email address only if you want to sign in to your account from another phone; it is stored encrypted, used only to send verification and sign-in codes, and not shown to those who see your health data. If you fill in the partnership form on our website, your name, organisation, email and message are stored encrypted only so we can reply; they are never combined with health data. The pre-registration form takes only your email, used for a single announcement when the app reaches the stores.';

  @override
  String get privacyDataTitle => 'What data do we process?';

  @override
  String get privacyDraft =>
      'Draft: this text has not been reviewed by a lawyer. The data controller\'s name, address and retention periods will be added before release.';

  @override
  String get privacyIntro =>
      'This text explains how the Bileklik app and portal process your personal data under the Turkish Personal Data Protection Law No. 6698 (KVKK).';

  @override
  String get privacyLegalBody =>
      'Health data is a special category of personal data and is processed with your explicit consent (KVKK Article 6). Each sharing needs its own consent: you choose who sees which types and for how long, and you can withdraw consent at any time.';

  @override
  String get privacyLegalTitle => 'Legal basis';

  @override
  String get privacyPurposeBody =>
      'To show you your measurements; to share them with the doctors, research institutions and family members you choose; and, if you want, to write them to Apple Health or Health Connect. Your data is not used for advertising and is not sold.';

  @override
  String get privacyPurposeTitle => 'Why do we process it?';

  @override
  String get privacyRetentionBody =>
      'Data on your phone stays until you delete the app. Measurements on the portal stay until you delete them; when a consent ends, that follower can no longer see them. Access logs are kept after deletion because of legal retention duties.';

  @override
  String get privacyRetentionTitle => 'How long is it kept?';

  @override
  String get privacyRightsBody =>
      'Under KVKK Article 11 you can ask whether your data is processed, ask for it to be corrected or deleted, and withdraw consent. In the app you can remove sharing under Profile > Doctors and research and Profile > Health community, delete your portal data under Profile > Portal account, and get all your data as a FHIR file under Profile > Export my data. To delete your account completely, go to Profile > Personal info > Delete account: all data on the phone and your portal account are deleted and your sharing ends.';

  @override
  String get privacyRightsTitle => 'Your rights';

  @override
  String get privacySharingBody =>
      'Only the doctors, research institutions or family group members you consent to, only the types you choose and only for the consent period. Values you enter yourself, such as weight and body composition, are shared only if you separately choose “Body measurements”. Only the types you choose are written to Apple Health or Health Connect; the app does not read data from them. Feedback is not linked to your identity. When something stands out in the types you share (for example SpO2 stays low or no data has arrived for a day), the portal shows your doctor an automatic alert; these alerts are not a diagnosis and are deleted when you delete your portal data. If you also turn on “Alert the group in an emergency” for a family group, the same alerts for the types you share with that group are shown to its members. You choose the name shown in your groups; only members of those groups see it.';

  @override
  String get privacySharingTitle => 'Who is it shared with?';

  @override
  String get privacyStorageBody =>
      'Measurements are kept on your phone in an encrypted database whose key lives in the phone\'s secure area (iOS Keychain, Android Keystore). This data is not included in phone backups. Only the types you choose to share go to the portal, where they are also stored encrypted. Your nickname, date of birth and profile picture stay on your phone; the age calculated from your date of birth is written to the wristband.';

  @override
  String get privacyStorageTitle => 'Where is the data kept?';

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get profileAge => 'Age';

  @override
  String get profileConnectFirst =>
      'Connect your wristband to save your details.';

  @override
  String profileDevice(Object mac) {
    return 'Device: $mac';
  }

  @override
  String get profileFemale => 'Female';

  @override
  String get profileHeight => 'Height';

  @override
  String get profileMale => 'Male';

  @override
  String get profileMenuAbout => 'About';

  @override
  String get profileMenuCommunity => 'Health community';

  @override
  String get profileMenuCommunitySubtitle =>
      'Family groups and sharing permissions';

  @override
  String get profileMenuDevice => 'Device';

  @override
  String profileMenuDeviceConnected(Object battery) {
    return 'Connected · battery $battery%';
  }

  @override
  String get profileMenuDeviceNone => 'No wristband connected';

  @override
  String get profileMenuExport => 'Export my data';

  @override
  String get profileMenuExportSubtitle =>
      'FHIR file for your doctor or another app';

  @override
  String get profileMenuFeedback => 'Feedback';

  @override
  String get profileMenuGeneral => 'General settings';

  @override
  String get profileMenuGeneralSubtitle => 'Language, time format, units';

  @override
  String get profileMenuPersonalEmpty => 'Enter your age, height and weight';

  @override
  String profileMenuPersonalSummary(Object age, Object height, Object weight) {
    return '$age yrs · $height cm · $weight kg';
  }

  @override
  String get profileMenuResearch => 'Doctors and research';

  @override
  String get profileMenuResearchSubtitle =>
      'Share data with an invitation code';

  @override
  String get profileMenuThirdParty => 'Health Connect and Apple Health';

  @override
  String get profileMenuThirdPartySubtitle =>
      'Send data to your phone\'s health app';

  @override
  String get profileMenuVersion => 'App version';

  @override
  String profileRangeError(Object min, Object max) {
    return 'Must be between $min and $max';
  }

  @override
  String get profileSave => 'Save';

  @override
  String get profileSaved => 'Details saved to your wristband';

  @override
  String get profileSectionApp => 'App';

  @override
  String get profileSectionSettings => 'Settings';

  @override
  String get profileSectionSharing => 'Sharing and connections';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileUnitCm => 'cm';

  @override
  String get profileUnitKg => 'kg';

  @override
  String get profileUnitYears => 'yrs';

  @override
  String get profileWeight => 'Weight';

  @override
  String get progressTitle => 'Progress';

  @override
  String get qrCameraDenied =>
      'Camera access was not allowed. Allow it in your phone\'s settings or enter the code manually.';

  @override
  String get qrCameraUnavailable =>
      'The camera couldn\'t be opened. You can enter the code manually.';

  @override
  String get qrManual => 'Enter code manually';

  @override
  String get reminderAddMedication => 'Add medication time';

  @override
  String get reminderAddWater => 'Add water time';

  @override
  String get reminderAlarm => 'Alarm';

  @override
  String reminderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reminders',
      one: '1 reminder',
      zero: 'No reminders',
    );
    return '$_temp0';
  }

  @override
  String get reminderDelete => 'Delete';

  @override
  String get reminderDuplicate =>
      'There is already a reminder of this type at this time.';

  @override
  String get reminderEdit => 'Edit reminder';

  @override
  String get reminderEmptyMedication =>
      'Add your medication times; the wristband vibrates at each one.';

  @override
  String get reminderEmptyWater =>
      'Add times to be reminded to drink water during the day.';

  @override
  String get reminderLabel => 'Medication name (optional)';

  @override
  String get reminderLabelHint => 'e.g. Morning pill';

  @override
  String get reminderLabelNote =>
      'Stored on the wristband in Latin letters only.';

  @override
  String get reminderMedication => 'Medication';

  @override
  String get reminderNewMedication => 'New medication reminder';

  @override
  String get reminderNewWater => 'New water reminder';

  @override
  String get reminderSave => 'Save';

  @override
  String get reminderTime => 'Time';

  @override
  String get reminderWater => 'Water';

  @override
  String get reminderWeekdays => 'Weekdays';

  @override
  String get reminderWeekend => 'Weekends';

  @override
  String remindersFull(int max) {
    return 'The wristband can hold up to $max reminders.';
  }

  @override
  String get remindersIntro =>
      'When a reminder is due, the wristband vibrates; your phone does not show a notification.';

  @override
  String get remindersLoadFailed =>
      'Couldn\'t read reminders from the wristband.';

  @override
  String get remindersNotConnected =>
      'Connect the wristband to see and change reminders.';

  @override
  String get remindersSaveFailed =>
      'Couldn\'t save the reminder to the wristband. Try again.';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get reportAverageSteps => 'Average steps per day';

  @override
  String get reportDown => 'Down';

  @override
  String get reportEmpty => 'No data for this week.';

  @override
  String get reportGoalDays => 'Days at step goal';

  @override
  String get reportHrv => 'Average HRV';

  @override
  String get reportSleep => 'Average sleep';

  @override
  String get reportSteps => 'Total steps';

  @override
  String get reportStress => 'Average stress';

  @override
  String get reportUp => 'Up';

  @override
  String get reportVsPrevious =>
      'Arrows show the change from the previous week.';

  @override
  String get reportWorkouts => 'Workouts';

  @override
  String reportWorkoutsValue(Object count, Object time) {
    return '$count× · $time';
  }

  @override
  String get shareActivity => 'Activity and steps';

  @override
  String get shareBloodPressure => 'Blood pressure (estimated)';

  @override
  String get shareEcg => 'ECG recordings';

  @override
  String get shareHeartRate => 'Heart rate';

  @override
  String get shareSleep => 'Sleep';

  @override
  String get shareSpo2 => 'Blood oxygen (SpO2)';

  @override
  String get shareStress => 'Stress and HRV';

  @override
  String get shareTemperature => 'Body temperature';

  @override
  String get shareRespiration => 'Respiratory rate';

  @override
  String get shareBody => 'Body measurements (weight, BMI)';

  @override
  String get connUnverified =>
      'This clinician account has not been verified by the portal yet. Continue only if you know this person and got the code from them.';

  @override
  String get sleepAwake => 'Awake';

  @override
  String get sleepDeep => 'Deep';

  @override
  String get sleepDuration => 'Time asleep';

  @override
  String get sleepEmpty => 'No sleep data yet';

  @override
  String get sleepLast7Nights => 'Last 7 nights';

  @override
  String get sleepLight => 'Light';

  @override
  String get sleepNextNight => 'Next night';

  @override
  String sleepPercent(Object value) {
    return '$value%';
  }

  @override
  String get sleepPreviousNight => 'Previous night';

  @override
  String get sleepRem => 'REM';

  @override
  String sleepTimeRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get sleepTitle => 'Sleep';

  @override
  String sleepWeekBarHint(Object day, Object duration) {
    return '$day: $duration';
  }

  @override
  String get sportAerobics => 'Aerobics';

  @override
  String get sportBadminton => 'Badminton';

  @override
  String get sportBasketball => 'Basketball';

  @override
  String get sportCricket => 'Cricket';

  @override
  String get sportCycling => 'Cycling';

  @override
  String get sportDance => 'Dance';

  @override
  String get sportFootball => 'Football';

  @override
  String get sportHiking => 'Hiking';

  @override
  String get sportMeditation => 'Meditation';

  @override
  String get sportPingPong => 'Table tennis';

  @override
  String get sportRopeJump => 'Jump rope';

  @override
  String get sportRun => 'Running';

  @override
  String get sportSitUps => 'Sit-ups';

  @override
  String get sportTennis => 'Tennis';

  @override
  String get sportUnknown => 'Exercise';

  @override
  String get sportVolleyball => 'Volleyball';

  @override
  String get sportWalk => 'Walking';

  @override
  String get sportWorkout => 'Workout';

  @override
  String get sportYoga => 'Yoga';

  @override
  String get spotAgain => 'Measure again';

  @override
  String get spotDone => 'Done';

  @override
  String get spotKeepStill =>
      'Wear the band snugly, rest your arm and stay still.';

  @override
  String get spotLowSpo2 =>
      'This value is low. Rest and measure again; if it stays low, talk to your doctor.';

  @override
  String get spotMeasuring => 'Measuring…';

  @override
  String get spotMoving => 'Movement detected. Keep your arm still.';

  @override
  String get spotNote => 'Wristband readings do not replace a medical device.';

  @override
  String get spotOffWrist =>
      'The band doesn\'t seem to be on your wrist. Put it on snugly.';

  @override
  String spotSaved(Object time) {
    return 'Saved, measured at $time';
  }

  @override
  String get statAverage => 'Average';

  @override
  String get statAvgHeartRate => 'Avg heart rate';

  @override
  String get statDuration => 'Duration';

  @override
  String get statMax => 'Highest';

  @override
  String get statMin => 'Lowest';

  @override
  String get statPace => 'Pace';

  @override
  String statPercent(Object value) {
    return '$value%';
  }

  @override
  String get unitBeatsPerMinute => 'beats/min';

  @override
  String get unitBreathsPerMinute => 'breaths/min';

  @override
  String get unitPerMinute => '/min';

  @override
  String get unitSteps => 'steps';

  @override
  String get unitsImperial => 'US (mi, °F)';

  @override
  String get unitsMetric => 'Metric (km, °C)';

  @override
  String get unitsTitle => 'Units';

  @override
  String vo2MaxBasis(Object age, Object resting) {
    return 'Based on age $age and resting heart rate $resting';
  }

  @override
  String get vo2MaxNeedsAge =>
      'Your age is needed for the estimate. Connect the wristband and enter it under Profile > Personal info.';

  @override
  String get vo2MaxNeedsData =>
      'A few days of heart-rate or overnight readings are needed to work out your resting heart rate.';

  @override
  String get vo2MaxNote =>
      'Estimated from the ratio of age-predicted maximum heart rate to resting heart rate; this is not a lab measurement. Use it to follow your fitness trend.';

  @override
  String get vo2MaxTitle => 'Estimated VO2 max';

  @override
  String vo2MaxValue(Object value) {
    return '$value ml/kg/min';
  }

  @override
  String get wearDetectionFailed =>
      'Couldn\'t change wear detection on the band.';

  @override
  String get wearDetectionSubtitle =>
      'Warns you during a measurement if the band is off your wrist or your arm moves.';

  @override
  String get wearDetectionTitle => 'Wear detection';

  @override
  String get weeklyReportTitle => 'Weekly report';

  @override
  String get workoutCongrats => 'Nice work! Workout saved';

  @override
  String workoutTimeRange(Object day, Object start, Object end) {
    return '$day · $start – $end';
  }

  @override
  String get zonesTitle => 'Heart rate zones';

  @override
  String get zoneWarmUp => 'Warm-up';

  @override
  String get zoneFatBurn => 'Fat burn';

  @override
  String get zoneAerobic => 'Aerobic';

  @override
  String get zoneAnaerobic => 'Anaerobic';

  @override
  String get zoneMaximum => 'Maximum';

  @override
  String get zonesNeedsAge => 'Enter your age in Personal info to see zones.';

  @override
  String get zonesEmpty =>
      'No heart rate above the warm-up zone in this period.';

  @override
  String zonesNote(String max) {
    return 'Your maximum heart rate is estimated from your age: $max (208 − 0.7 × age). Zones are percentages of it.';
  }

  @override
  String zoneSemantics(String zone, String range, String time) {
    return '$zone, $range: $time';
  }

  @override
  String get tempDevTitle => 'Compared with your usual temperature';

  @override
  String tempDevBaseline(String value, int days, String from, String to) {
    return 'Your usual temperature is $value: the average of your first $days days with readings ($from – $to).';
  }

  @override
  String tempDevNeedsData(int days) {
    return 'At least $days days of readings are needed to set your usual temperature.';
  }

  @override
  String tempDevAverage(String value) {
    return 'Difference in this period: $value';
  }

  @override
  String get tempDevNote =>
      'Wrist temperature differs from core body temperature; use it only to follow changes.';

  @override
  String get bioAgeTitle => 'Biological age';

  @override
  String bioAgeChronological(int age) {
    return 'Your calendar age is $age';
  }

  @override
  String bioAgeYounger(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years younger',
      one: '1 year younger',
    );
    return '$_temp0';
  }

  @override
  String bioAgeOlder(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years older',
      one: '1 year older',
    );
    return '$_temp0';
  }

  @override
  String get bioAgeSame => 'Same as your calendar age';

  @override
  String get bioAgeNeedsAge =>
      'Enter your age in Personal info (18–90) to see your biological age.';

  @override
  String bioAgeNeedsData(int days) {
    return 'Biological age needs heart rate and steps or sleep on at least $days of the last 21 days.';
  }

  @override
  String get bioAgeRestingHr => 'Resting heart rate';

  @override
  String get bioAgeSteps => 'Daily steps';

  @override
  String get bioAgeSleep => 'Night sleep';

  @override
  String get bioAgeBmi => 'Body mass index';

  @override
  String bioAgeYears(String value) {
    return '$value y';
  }

  @override
  String get bioAgeTrend => 'Last 8 weeks';

  @override
  String get bioAgeNote =>
      'The app\'s own estimate from the last 21 days of resting heart rate, steps, sleep and BMI; it is not a medical measurement.';

  @override
  String bioAgeSemantics(int age, String difference) {
    return 'Biological age $age, $difference';
  }

  @override
  String get radarTitle => 'Health Radar';

  @override
  String radarCollecting(int nights, int needed) {
    return 'Learning your usual values: $nights/$needed nights.';
  }

  @override
  String get radarNoTonight =>
      'No data from last night. Wear the wristband at night for the radar.';

  @override
  String get radarAllClear => 'Last night was within your usual range.';

  @override
  String get radarWatch =>
      'One value from last night differed from your usual.';

  @override
  String get radarStrong =>
      'Several values changed together. Take it easy today, and see a doctor if you feel unwell.';

  @override
  String radarHeartRateUp(String value, String base) {
    return 'Night heart rate $value, usually $base';
  }

  @override
  String radarHrvDown(String value, String base) {
    return 'Night HRV $value, usually $base';
  }

  @override
  String radarTemperatureUp(String value, String base) {
    return 'Night temperature $value, usually $base';
  }

  @override
  String radarSpo2Down(String value, String base) {
    return 'Night blood oxygen $value, usually $base';
  }

  @override
  String get radarNote =>
      'Each night is compared with your last 14 nights. It does not diagnose. If you have chest pain, shortness of breath or feel faint, call your local emergency number.';

  @override
  String get aiReportTitle => 'AI health report';

  @override
  String get aiReportCardText => 'A personal report on your week, with tips.';

  @override
  String get aiDemoBadge => 'Demo';

  @override
  String get aiDemoNote =>
      'This is a sample report: the AI isn\'t connected yet, so rules in the app wrote the text. Your data didn\'t leave your phone.';

  @override
  String get aiConsentTitle => 'Permission for AI analysis';

  @override
  String get aiConsentIntro =>
      'An AI model writes the weekly report. For this, a summary of your week is sent to our server and from there to the AI provider.';

  @override
  String get aiConsentSentTitle => 'What is sent';

  @override
  String get aiConsentSent =>
      'Age range and sex; weekly averages for steps, sleep, heart rate, HRV, stress and exercise; Health Radar signals.';

  @override
  String get aiConsentNotSentTitle => 'What is not sent';

  @override
  String get aiConsentNotSent =>
      'Your name, contact details, wristband address, raw ECG recordings and individual measurements.';

  @override
  String get aiConsentAbroad =>
      'The AI provider is abroad (USA), so the summary is transferred abroad. The provider does not use this data to train models.';

  @override
  String get aiConsentLimits =>
      'The report does not diagnose, does not recommend medicines and does not replace a doctor\'s examination.';

  @override
  String get aiConsentRevoke =>
      'You can withdraw permission on this screen at any time. After that, no new reports are written.';

  @override
  String get aiConsentCheck =>
      'I explicitly consent to my weekly summary being transferred abroad for AI analysis.';

  @override
  String get aiConsentAccept => 'Allow';

  @override
  String get aiConsentDecline => 'Not now';

  @override
  String get aiGenerate => 'Create report';

  @override
  String get aiRegenerate => 'Create again';

  @override
  String get aiGenerating => 'Preparing your report…';

  @override
  String aiWeek(String start, String end) {
    return 'Week of $start – $end';
  }

  @override
  String get aiEmpty =>
      'There isn\'t enough data this week for a report. Wear and sync the wristband for a few days.';

  @override
  String get aiSummaryTitle => 'Summary';

  @override
  String get aiWinsTitle => 'Going well';

  @override
  String get aiWatchTitle => 'Worth watching';

  @override
  String get aiTipsTitle => 'Suggestions';

  @override
  String get aiNothing => 'Nothing stands out this week.';

  @override
  String get aiDisclaimer =>
      'This report is for information only. It does not diagnose or suggest treatment. If you have symptoms, talk to your doctor. For chest pain, shortness of breath or feeling faint, call the emergency number.';

  @override
  String get aiDataTitle => 'Data used';

  @override
  String get aiDataNote =>
      'In the real report, only this summary goes to the server.';

  @override
  String get aiRevoke => 'Withdraw permission';

  @override
  String get aiRevoked => 'Permission withdrawn.';

  @override
  String aiConsentGiven(String date) {
    return 'Permission given: $date';
  }

  @override
  String aiStepsGood(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'You averaged $stepsString steps a day, above your goal.';
  }

  @override
  String aiStepsLow(int steps) {
    final intl.NumberFormat stepsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stepsString = stepsNumberFormat.format(steps);

    return 'Your daily average was $stepsString steps, below your movement goal.';
  }

  @override
  String aiStepsUp(int percent) {
    return 'Your steps rose $percent% from last week.';
  }

  @override
  String aiStepsDown(int percent) {
    return 'Your steps fell $percent% from last week.';
  }

  @override
  String aiSleepGood(int hours, int minutes) {
    return 'You slept $hours h $minutes min a night on average, within a healthy range.';
  }

  @override
  String aiSleepShort(int hours, int minutes) {
    return 'You slept $hours h $minutes min a night on average, under 7 hours.';
  }

  @override
  String aiHrvUp(int percent) {
    return 'Your HRV rose $percent% from last week, a sign of good recovery.';
  }

  @override
  String aiHrvDown(int percent) {
    return 'Your HRV fell $percent% from last week, which can be a sign of tiredness or stress.';
  }

  @override
  String aiStressHigh(int level) {
    return 'Your average stress level was $level; most of the week was high.';
  }

  @override
  String aiWorkoutsGood(int count, int minutes) {
    return '$count workouts, $minutes minutes in total: you\'re moving regularly.';
  }

  @override
  String get aiRadar =>
      'Health Radar saw values last night that differ from your usual.';

  @override
  String aiBioYounger(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    return 'Your estimated biological age is $_temp0 younger than your calendar age.';
  }

  @override
  String aiBioOlder(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    return 'Your estimated biological age is $_temp0 older than your calendar age.';
  }

  @override
  String get aiTipWalk =>
      'Add two short 10–15 minute walks a day and take the stairs.';

  @override
  String get aiTipSleep =>
      'Try going to bed and getting up at the same time each day, and put screens away an hour before bed.';

  @override
  String get aiTipRecover =>
      'This week, choose light walks and stretching over hard training, and put sleep first.';

  @override
  String get aiTipBreathe =>
      'Take a few 2-minute slow-breathing breaks during the day (in for 4 seconds, out for 6).';

  @override
  String get aiTipMove =>
      'Aim for at least 150 minutes of moderate activity a week; short bouts count too.';

  @override
  String get aiTipRadar =>
      'Take it easy today and drink plenty of water. If you don\'t feel well, talk to your doctor.';

  @override
  String get aiTipKeep =>
      'Keep it up, and wear the wristband at night too so sleep and recovery data stay complete.';

  @override
  String get aiSummaryGood =>
      'Overall it was a good week, with nothing worrying standing out.';

  @override
  String get aiSummaryMixed =>
      'A balanced week: some habits are going well, and a few things are worth watching.';

  @override
  String get aiSummaryCare =>
      'Your body could use a little more care this week; the suggestions below may help.';

  @override
  String aiSummaryFewDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Only $_temp0 of data this week, so the report shows a limited picture.';
  }

  @override
  String get premiumTitle => 'Bileklik Premium';

  @override
  String get premiumBadge => 'Premium';

  @override
  String get premiumSubtitle => 'Get more out of your data.';

  @override
  String get premiumBenefitReport => 'Weekly AI health report';

  @override
  String get premiumBenefitCoaching => 'Personal coaching tips';

  @override
  String get premiumBenefitFree =>
      'Measurements, history, sharing and alerts stay free';

  @override
  String get premiumMonthly => 'Monthly';

  @override
  String get premiumYearly => 'Yearly';

  @override
  String premiumPerMonth(String price) {
    return '$price / month';
  }

  @override
  String premiumPerYear(String price) {
    return '$price / year';
  }

  @override
  String premiumSave(int percent) {
    return 'Save $percent%';
  }

  @override
  String get premiumSubscribe => 'Subscribe';

  @override
  String get premiumRestore => 'Restore purchases';

  @override
  String get premiumRestoreNone => 'No purchases to restore.';

  @override
  String get premiumRestored => 'Purchase restored.';

  @override
  String get premiumTerms =>
      'The subscription renews automatically at the end of each period. You can cancel any time in your store account; after cancelling, Premium lasts until the end of the period.';

  @override
  String get premiumDemoNote =>
      'Demo: payment will later go through the App Store or Google Play. No real payment is taken in this version, and prices are examples.';

  @override
  String get storeSheetTitle => 'Demo store';

  @override
  String storeSheetItem(String plan) {
    return 'Bileklik Premium · $plan';
  }

  @override
  String get storeSheetNote => 'No real payment is taken.';

  @override
  String get storeConfirm => 'Confirm';

  @override
  String get storeCancel => 'Cancel';

  @override
  String get premiumActive => 'Premium is active. Thank you!';

  @override
  String get subscriptionTitle => 'Subscription';

  @override
  String get subscriptionFree => 'Free';

  @override
  String subscriptionPremium(String plan) {
    return 'Premium · $plan';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Renews on $date';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Ends on $date';
  }

  @override
  String get subscriptionUpgrade => 'Go Premium';

  @override
  String get subscriptionCancel => 'Cancel subscription';

  @override
  String subscriptionCancelConfirm(String date) {
    return 'The subscription won\'t renew; Premium lasts until $date.';
  }

  @override
  String get subscriptionCancelled => 'Subscription cancelled.';

  @override
  String get subscriptionKeep => 'Keep subscription';

  @override
  String get subscriptionFreeText =>
      'Measurements, history, sharing and alerts are free. The AI report comes with Premium.';

  @override
  String get diagTitle => 'Connection diagnostics';

  @override
  String get diagOpen => 'Connection diagnostics';

  @override
  String get diagIntro =>
      'Shows what happens with the wristband during first tests. If something goes wrong, share the log.';

  @override
  String get diagMode => 'Mode';

  @override
  String get diagModeReal => 'Real wristband';

  @override
  String get diagModeDemo => 'Demo (simulated wristband)';

  @override
  String get diagConnecting => 'Connecting';

  @override
  String get diagPaired => 'Paired with';

  @override
  String get diagNone => 'None';

  @override
  String get diagWriteLength => 'Packet size';

  @override
  String diagWriteLengthValue(int bytes) {
    return '$bytes bytes';
  }

  @override
  String get diagNextRetry => 'Next retry';

  @override
  String diagNextRetryValue(int seconds) {
    return 'in $seconds s';
  }

  @override
  String get diagReconnect => 'Connect now';

  @override
  String get diagForget => 'Forget wristband';

  @override
  String get diagSectionTests => 'Test commands';

  @override
  String get diagTestsHint =>
      'Tap while connected; sent and received packets appear in the log below.';

  @override
  String get diagTestBattery => 'Battery';

  @override
  String get diagTestTime => 'Clock';

  @override
  String get diagTestFirmware => 'Version';

  @override
  String get diagTestProfile => 'Personal info';

  @override
  String get diagTestRealtime => 'Live data';

  @override
  String get diagRawLabel => 'Raw command (hex)';

  @override
  String get diagRawHint => 'e.g. 13 — CRC is added automatically';

  @override
  String get diagRawSend => 'Send';

  @override
  String get diagRawInvalid => 'Enter valid hex bytes (at most 15).';

  @override
  String get diagNotConnected => 'Connect to the wristband first.';

  @override
  String get diagSectionScan => 'Scan all devices';

  @override
  String get diagScanHint =>
      'If the wristband doesn\'t show up on the pairing screen, scan here: all nearby Bluetooth devices are listed without the name filter.';

  @override
  String get diagScan => 'Scan';

  @override
  String get diagScanning => 'Scanning…';

  @override
  String get diagScanEmpty => 'No devices found.';

  @override
  String get diagConnectTo => 'Connect';

  @override
  String get diagSectionDeveloper => 'Developer';

  @override
  String get diagDemoSwitch => 'Demo mode (simulated wristband)';

  @override
  String get diagDemoHint =>
      'Takes effect after you close and reopen the app. Demo data isn\'t written to Health Connect.';

  @override
  String get diagRestartNeeded => 'Close and reopen the app.';

  @override
  String get diagSectionLog => 'Log';

  @override
  String get diagLogEmpty => 'Nothing logged yet.';

  @override
  String get diagShare => 'Share log';

  @override
  String get diagClear => 'Clear log';

  @override
  String diagLogCount(int count) {
    return '$count lines, newest first';
  }

  @override
  String get startupFailedTitle => 'The app couldn\'t start';

  @override
  String get startupFailedBody =>
      'Something went wrong while starting. Copy the text below and send it to us so we can fix it in a new version.';

  @override
  String get startupFailedCopy => 'Copy error';

  @override
  String get ecgPrepareTitle => 'ECG measurement';

  @override
  String get ecgHandQuestion => 'Which wrist is the band on?';

  @override
  String get ecgHandLeft => 'Left hand';

  @override
  String get ecgHandRight => 'Right hand';

  @override
  String get ecgWearTip =>
      'For best results, wear the band about one finger above the wrist bone with full skin contact. Keep your hand relaxed and still during the measurement.';

  @override
  String get ecgStartMeasure => 'Start measurement';

  @override
  String get ecgTip1Title => 'Sit down with your feet flat on the floor';

  @override
  String get ecgTip1Body =>
      'Sitting upright keeps posture from affecting the reading.';

  @override
  String get ecgTip2Title => 'Rest your arms on a table';

  @override
  String get ecgTip2Body =>
      'Keep your arms relaxed; muscle tension disturbs the signal.';

  @override
  String get ecgTip3Title => 'Don\'t talk or move';

  @override
  String get ecgTip3Body => 'The signal will be clearer and steadier.';

  @override
  String get ecgTip4Title =>
      'Place a finger of your other hand on the band\'s metal contact';

  @override
  String get ecgTip4Body =>
      'A light touch is enough; don\'t press, and wait until the measurement ends.';

  @override
  String get ecgWaitingTitle => 'Place your finger on the metal contact';

  @override
  String get ecgWaitingBody =>
      'The countdown starts by itself once the band detects a signal.';

  @override
  String ecgWaitingElapsed(int seconds) {
    return 'Waiting for signal · $seconds s';
  }

  @override
  String get ecgNoSignalYetTitle => 'No signal yet';

  @override
  String get ecgNoSignalYetBody =>
      'Make sure the band touches your skin and your finger touches the metal contact. If it keeps happening, send us the connection log.';

  @override
  String get ecgSecondsUnit => 's';

  @override
  String get ecgLiveDisclaimer =>
      'The live wave is for information only, not for diagnosis. A detailed record opens when the measurement ends.';

  @override
  String get diagCleared => 'Log cleared. New packets keep arriving.';

  @override
  String get ecgReportTitle => 'ECG report';

  @override
  String get ecgReportPickMonth => 'Choose a month';

  @override
  String ecgReportMonthEmpty(String month) {
    return 'No ECG recordings in $month.';
  }

  @override
  String ecgReportMonthCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recordings',
      one: '1 recording',
    );
    return '$_temp0';
  }

  @override
  String ecgReportWhen(String date, String time) {
    return '$date, $time';
  }

  @override
  String get ecgFindingNormalOk => 'Normal heart rhythm seen';

  @override
  String get ecgFindingNormalFlagged => 'Rhythm shows findings outside normal';

  @override
  String get ecgFindingHighOk => 'No high heart rate seen';

  @override
  String get ecgFindingHighFlagged => 'High heart rate seen (over 100 bpm)';

  @override
  String get ecgFindingLowOk => 'No low heart rate seen';

  @override
  String get ecgFindingLowFlagged => 'Low heart rate seen (under 50 bpm)';

  @override
  String get ecgFindingAfibOk => 'No signs of atrial fibrillation seen';

  @override
  String get ecgFindingAfibFlagged =>
      'Irregular rhythm: possible atrial fibrillation, show this recording to your doctor';

  @override
  String get ecgFindingUnknown =>
      'Recording could not be assessed: too few beats found or the signal was noisy';

  @override
  String get ecgReportNote =>
      'Findings are the app\'s automatic preliminary assessment, not a diagnosis.';

  @override
  String get healthMeasure => 'Measure';

  @override
  String get healthAdd => 'Add';

  @override
  String healthGoalValue(String goal) {
    return '/$goal';
  }

  @override
  String get healthSleepShort => 'Not enough sleep';

  @override
  String get healthSleepGood => 'Enough sleep';

  @override
  String get healthSleepLong => 'Long sleep';

  @override
  String get healthEcgUnassessed => 'Could not be assessed';

  @override
  String get healthVo2Unit => 'ml/kg/min';

  @override
  String get healthVo2NeedsData =>
      'Needs your age and a few days of heart rate';

  @override
  String get healthEstimated => 'Estimated';

  @override
  String get homeLateNightTitle => 'It\'s late, try to relax';

  @override
  String get homeLateNightBody =>
      'Resting early matters for how you\'ll feel tomorrow. Put the screen away and rest your eyes.';

  @override
  String get homeLowRecoveryTitle => 'Your body is recovering today';

  @override
  String get homeLowRecoveryBody =>
      'Your night HRV is lower than usual. Choose light activity and an early night over hard training.';

  @override
  String get homeSleepScore => 'Sleep';

  @override
  String get homeDailyRecovery => 'Daily recovery';

  @override
  String get homeDailyLoad => 'Daily load';

  @override
  String homeGaugeSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String get homeAiTitle => 'Today\'s AI analysis';

  @override
  String get homeAiBody =>
      'Create a personal health summary from today\'s data.';

  @override
  String get homeSleepExcellent => 'Excellent';

  @override
  String get homeSleepGood => 'Good';

  @override
  String get homeSleepFair => 'Fair';

  @override
  String get homeSleepPoor => 'Poor';

  @override
  String get homeSleepDuration => 'Duration';

  @override
  String get homeActivity => 'Activity';

  @override
  String get homeActivityLow => 'Not enough activity';

  @override
  String get homeActivityFair => 'Moderate activity';

  @override
  String get homeActivityGood => 'Good activity';

  @override
  String get homeActivityDone => 'Goal reached';

  @override
  String get homeKilometers => 'Kilometres';

  @override
  String get homeFellAsleep => 'Fell asleep';

  @override
  String get homeFellAsleepSubtitle => 'Start of sleep';

  @override
  String get homeNightLowHrv => 'Low HRV';

  @override
  String get homeNightHighHr => 'High heart rate during sleep';

  @override
  String get homeNightLowHr => 'Low heart rate during sleep';

  @override
  String get homeNightLowSpo2 => 'Drop in blood oxygen';

  @override
  String get homeRestingLabel => 'Resting heart rate';

  @override
  String get homeAverageLabel => 'Average';

  @override
  String get homeLowestLabel => 'Lowest';

  @override
  String get bioAgeCollectingTitle => 'Data collection in progress';

  @override
  String bioAgeCollectingBody(int days) {
    return 'Your first biological age report needs at least $days consecutive days of complete data.';
  }

  @override
  String get bioAgeCollectingProgress => 'Collected data';

  @override
  String bioAgeCollectingDays(int done, int total) {
    return '$done/$total days';
  }

  @override
  String bioAgeRemaining(int days) {
    return '$days days to go';
  }

  @override
  String get bioAgeKeepGoing =>
      'Keep wearing your wristband and you\'ll soon see your biological age.';

  @override
  String get bioAgeDailyRequired => 'Data needed every day';

  @override
  String get bioAgeDataSleep => 'Sleep';

  @override
  String get bioAgeDataHeartRate => 'Heart rate';

  @override
  String get bioAgeDataExercise => 'Exercise';

  @override
  String get bioAgeDataSteps => 'Steps';

  @override
  String get bioAgeToday => 'Received today';

  @override
  String get bioAgeNotToday => 'Not yet today';

  @override
  String get bioAgeOptional => 'Optional';

  @override
  String get bioAgeAgeCheckTitle =>
      'Make sure the age in your profile is correct.';

  @override
  String get bioAgeAgeCheckBody =>
      'Your biological age and health metrics are calculated from your real age.';

  @override
  String get bioAgeTipsTitle => 'Data collection tips';

  @override
  String get bioAgeTipSleep =>
      'Wear the wristband every night so your sleep is fully recorded.';

  @override
  String get bioAgeTipHeart =>
      'Wear the wristband all day for accurate heart rate data.';

  @override
  String get bioAgeTipActivity => 'Track your daily steps and workouts.';

  @override
  String get sleepScoreLabel => 'Sleep score';

  @override
  String get sleepBedTime => 'Fell asleep';

  @override
  String get sleepWakeTime => 'Woke up';

  @override
  String get sleepDistribution => 'Sleep stages';

  @override
  String get sleepIdealRange => 'Ideal range';

  @override
  String sleepIdealValue(int low, int high) {
    return 'Ideal $low–$high%';
  }

  @override
  String get sleepPattern => 'Sleep pattern';

  @override
  String get sleepInBed => 'Time in bed';

  @override
  String get sleepEfficiency => 'Sleep efficiency';

  @override
  String get sleepLatency => 'Time to fall asleep';

  @override
  String get sleepDebt => 'Sleep debt';

  @override
  String get sleepNoDebt => 'None';

  @override
  String get sleepDuringHeartRate => 'Heart rate during sleep';

  @override
  String get sleepDuringSpo2 => 'Blood oxygen during sleep';

  @override
  String get sleepDuringHrv => 'HRV during sleep';

  @override
  String get sleepNaps => 'Naps';

  @override
  String get sleepNoNaps => 'No naps';

  @override
  String sleepSummaryDebt(String duration, String debt) {
    return 'You slept $duration; compared with your 8-hour daily need, you have $debt of sleep debt.';
  }

  @override
  String sleepSummaryEnough(String duration) {
    return 'You slept $duration and met your daily need.';
  }

  @override
  String get sleepSummaryLowDeep =>
      'Your deep sleep is below the recommended range; avoiding caffeine and heavy meals in the evening may help.';

  @override
  String sleepSummaryLowEfficiency(int value) {
    return 'You spent a long time awake in bed; your sleep efficiency is $value%.';
  }

  @override
  String get sleepSummaryNote =>
      'This is the app\'s own assessment of your wristband data, not a medical one.';

  @override
  String sleepStagesChart(String start, String end) {
    return 'Sleep stages from $start to $end';
  }

  @override
  String get recoveryTitle => 'Recovery';

  @override
  String get recoveryExcellent => 'Excellent';

  @override
  String get recoveryGood => 'Good';

  @override
  String get recoveryNormal => 'Normal';

  @override
  String get recoveryPoor => 'Poor';

  @override
  String get recoveryInadequate => 'Inadequate';

  @override
  String get recoveryOptimal => 'Optimal';

  @override
  String get recoveryAssessment => 'Assessment';

  @override
  String get recoveryCommentExcellent =>
      'You\'re very well recovered; a good day for a hard workout.';

  @override
  String get recoveryCommentGood =>
      'You\'re well recovered; your usual training is fine.';

  @override
  String get recoveryCommentNormal =>
      'Recovery is moderate with mild fatigue. Light activity is recommended.';

  @override
  String get recoveryCommentPoor =>
      'Recovery is low; ease off today and prioritise rest.';

  @override
  String get recoveryCommentInadequate =>
      'Your body hasn\'t recovered enough; rest today and go to bed early.';

  @override
  String get recoveryHrvLow =>
      'Your HRV is below your usual; your body may still be recovering.';

  @override
  String get recoveryRhrHigh => 'Your resting heart rate is higher than usual.';

  @override
  String get recoveryNote =>
      'This is the app\'s own estimate from your wristband data, not a medical one.';

  @override
  String get recoveryIndicators => 'Recovery indicators';

  @override
  String get recoveryRestingHr => 'Resting heart rate';

  @override
  String get recoveryHrv => 'HRV';

  @override
  String get recoveryStress => 'Stress';

  @override
  String get recoverySleepScore => 'Sleep score';

  @override
  String recoveryUsual(String value) {
    return 'Usual $value';
  }

  @override
  String get recoveryTrend => 'Trend';

  @override
  String get recoveryWeek => 'Week';

  @override
  String get recoveryMonth => 'Month';

  @override
  String recoveryRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get recoveryEmpty =>
      'Recovery needs overnight HRV or sleep data. Wear your wristband tonight.';

  @override
  String get recoveryTrendEmpty => 'No data in this period';

  @override
  String recoveryRingSemantics(String value, String level) {
    return 'Day recovery $value, $level';
  }

  @override
  String recoveryTrendSemantics(String range, String value) {
    return 'Recovery trend $range, average $value';
  }

  @override
  String homeStreakSemantics(int days) {
    return '$days valid days, milestones';
  }

  @override
  String get homeEnergyLabel => 'Energy';

  @override
  String get homeEnergyHigh => 'High';

  @override
  String get homeEnergyNormal => 'Normal';

  @override
  String get homeEnergyLow => 'Low';

  @override
  String homeEnergyVsYesterday(String delta) {
    return '$delta vs yesterday';
  }

  @override
  String get homeEnergySame => 'Same as yesterday';

  @override
  String get homeEnergyNoCompare => 'No comparison with yesterday';

  @override
  String get homeTrainingPlan => 'Training plan';

  @override
  String get homeAiCollapse => 'Collapse';

  @override
  String get homeAiExpand => 'Expand';

  @override
  String homeAiUpdated(String time) {
    return 'Data updated at $time';
  }

  @override
  String get homeAiReanalyze => 'Analyse again';

  @override
  String get homeAiNoData =>
      'There\'s no data to analyse for today yet. Wear your wristband and sync.';

  @override
  String homeAiLoad(String value) {
    return 'Your daily strain today is $value/21.';
  }

  @override
  String get navAi => 'AI analysis';

  @override
  String get planTitle => 'Today\'s training plan';

  @override
  String get planIntenseTitle => 'Hard workout';

  @override
  String get planIntenseBody =>
      'You can do 35–45 minutes of running or interval training.';

  @override
  String get planModerateTitle => 'Moderate workout';

  @override
  String get planModerateBody =>
      '30–40 minutes of brisk walking, cycling or an easy run.';

  @override
  String get planLightTitle => 'Light activity';

  @override
  String get planLightBody => '20–30 minutes of easy walking or stretching.';

  @override
  String get planRestTitle => 'Rest day';

  @override
  String get planRestBody =>
      '10–15 minutes of stretching or breathing; avoid hard training.';

  @override
  String planZone(String range, String zone) {
    return 'Target heart rate: $range ($zone)';
  }

  @override
  String planBasedOn(String value) {
    return 'Suggested from today\'s recovery ($value).';
  }

  @override
  String get planNeedsData =>
      'The plan needs overnight HRV or sleep data. Wear your wristband tonight.';

  @override
  String get planNote =>
      'This is the app\'s own suggestion; stop if you feel unwell.';

  @override
  String get planNeedsAge =>
      'Enter your age in Personal info for a target heart rate.';

  @override
  String get bioAgeUnlockTitle => 'Unlock your biological age';

  @override
  String bioAgeUnlockIn(int days) {
    return 'Your personal biological age unlocks in $days days.';
  }

  @override
  String get strainVeryLow => 'Very low';

  @override
  String get strainNormal => 'Normal';

  @override
  String get strainModerate => 'Moderate';

  @override
  String get strainHigh => 'High';

  @override
  String get strainOverloaded => 'Overloaded';

  @override
  String get strainAiTitle => 'AI analysis';

  @override
  String get strainCommentVeryLow =>
      'Your overall strain stayed low today, with minimal stress on the body.';

  @override
  String get strainCommentNormal =>
      'You carried a balanced load today; everyday activity is at a good level.';

  @override
  String get strainCommentModerate =>
      'You pushed moderately today; this load builds fitness.';

  @override
  String get strainCommentHigh =>
      'Your strain was high today; support recovery with good sleep and fluids.';

  @override
  String get strainCommentOverloaded =>
      'Your body was pushed very hard today; plan a light day tomorrow and rest well.';

  @override
  String strainBelowOptimal(String low, String high) {
    return 'Based on your recovery you could move a little more today; your optimal strain is $low–$high.';
  }

  @override
  String strainAboveOptimal(String low, String high) {
    return 'Your strain is above the optimal range for your recovery ($low–$high); make time to rest.';
  }

  @override
  String get strainNote =>
      'The app\'s own estimate from heart rate, steps and workouts; not medical advice.';

  @override
  String get strainIndicators => 'Strain indicators';

  @override
  String get strainSleep => 'Sleep';

  @override
  String get strainAvgHr => 'Avg HR';

  @override
  String get strainSteps => 'Steps';

  @override
  String get strainKcal => 'kcal';

  @override
  String get strainWorkout => 'Workout';

  @override
  String get strainEmpty =>
      'Daily strain needs heart rate, step or workout data. Wear the band through the day.';

  @override
  String strainRingSemantics(String value, String level) {
    return 'Daily strain $value, $level';
  }

  @override
  String strainTrendSemantics(String range, String value) {
    return 'Daily strain trend $range, average $value';
  }

  @override
  String get strainOpen => 'Daily strain details';

  @override
  String get wrTitle => 'Workout report';

  @override
  String get wrLoad => 'Workout strain';

  @override
  String get wrAvgHr => 'Average HR';

  @override
  String get wrMaxHr => 'Max HR';

  @override
  String get wrMet => 'Metabolic equivalent';

  @override
  String get wrMetLight => 'Light activity';

  @override
  String get wrMetModerate => 'Maintaining fitness';

  @override
  String get wrMetVigorous => 'Building endurance';

  @override
  String get wrMetCommentLight =>
      'A light-intensity workout; it boosts circulation and supports recovery.';

  @override
  String get wrMetCommentModerate =>
      'A moderate-intensity workout; it keeps your heart and muscles fit.';

  @override
  String get wrMetCommentVigorous =>
      'A high-intensity workout. Activities like this raise the heart rate quickly and clearly improve cardiorespiratory capacity, muscle strength and endurance.';

  @override
  String get wrRecovery => 'Recovery';

  @override
  String wrHrChart(String unit) {
    return 'Heart rate ($unit)';
  }

  @override
  String get wrRange => 'Range';

  @override
  String get wrZones => 'Heart rate zones';

  @override
  String get wrNote =>
      'The app\'s own estimate from heart rate and calories; not medical advice.';

  @override
  String wrLoadSemantics(String value) {
    return 'Workout strain $value of 21';
  }

  @override
  String wrGaugeSemantics(String label, String value, String level) {
    return '$label $value, $level';
  }

  @override
  String wrChartSemantics(String range) {
    return 'Heart rate during the workout $range';
  }

  @override
  String get wrNoHeartRate => 'No heart rate was recorded during this workout.';

  @override
  String get exerciseRecords => 'View workout records';

  @override
  String get exerciseRecordsTitle => 'Workout records';

  @override
  String get exerciseMinutesUnit => 'min';

  @override
  String get exerciseTotalTime => 'Total time';

  @override
  String get exerciseTotalCount => 'Total count';

  @override
  String get exerciseMore => 'More';

  @override
  String get exerciseGps => 'GPS workout';

  @override
  String get exerciseIndoor => 'Indoor workout';

  @override
  String get exerciseGpsNote =>
      'Route tracking isn\'t available yet; distance comes from the wristband.';

  @override
  String get exerciseGpsOff => 'GPS signal not in use';

  @override
  String get exerciseGo => 'GO';

  @override
  String exerciseGoSemantics(String sport) {
    return 'Start $sport workout';
  }

  @override
  String get exerciseResume => 'Open';

  @override
  String get exerciseGoal => 'Goal';

  @override
  String get exerciseGoalNone => 'No goal';

  @override
  String get exerciseGoalTitle => 'Duration goal';

  @override
  String get exerciseSportTitle => 'Sport type';

  @override
  String liveGoal(String value) {
    return 'Goal: $value';
  }

  @override
  String get liveGoalReached => 'Goal reached';

  @override
  String get locationTitle => 'Location sharing';

  @override
  String get locationBanner => 'Your location is being shared';

  @override
  String locationViewers(String names) {
    return 'Can see your location: $names';
  }

  @override
  String get locationOff => 'Your location isn\'t shared with anyone.';

  @override
  String get locationOffShort => 'Off';

  @override
  String locationLastSent(String time) {
    return 'Last sent: $time';
  }

  @override
  String get locationWaiting => 'Getting location…';

  @override
  String get locationStart => 'Start sharing';

  @override
  String get locationChoose => 'Choose people';

  @override
  String get locationStop => 'Stop sharing';

  @override
  String get locationNeedsGroup =>
      'To share your location, create or join a group first.';

  @override
  String get locationSharedWithMe => 'Shared with you';

  @override
  String get locationNoneShared =>
      'No one is sharing their location with you yet.';

  @override
  String locationUpdated(String time) {
    return 'Last location: $time';
  }

  @override
  String get locationMe => 'Me';

  @override
  String get locationNote =>
      'Your location is sent only to the people you choose, and only while the app is open. Sharing is off by default and you can stop it at any time.';

  @override
  String get locationSheetTitle => 'Who can see my location?';

  @override
  String get locationWholeGroup => 'Whole group';

  @override
  String get locationNoMembers => 'No one has joined this group yet.';

  @override
  String get locationSave => 'Save';

  @override
  String get locationProblemServiceOff =>
      'Location services are off on your phone.';

  @override
  String get locationProblemDenied => 'Location permission was not granted.';

  @override
  String get locationProblemDeniedForever =>
      'Location permission is off; you can turn it on in phone settings.';

  @override
  String get locationProblemFailed =>
      'Couldn\'t get your location; will retry shortly.';

  @override
  String get privacyLocationTitle => 'Location';

  @override
  String get privacyLocationBody =>
      'Location sharing is off by default. If you turn it on, your phone\'s location is sent only to the group members you choose, only while the app is open and every few minutes; apart from the last location and its time, no location history is kept. While sharing is on, an indicator is shown on every screen of the app, and you can stop sharing at any time under Profile > Health community > Location sharing.';

  @override
  String get asstName => 'Vita';

  @override
  String get asstTitle => 'Vita · Health assistant';

  @override
  String get asstTagline => 'Small steps, big difference';

  @override
  String get asstHello => 'Hi, I\'m';

  @override
  String get asstIntro => 'I answer your questions using your data.';

  @override
  String get asstInputHint => 'Type a message…';

  @override
  String get asstSend => 'Send';

  @override
  String get asstTyping => 'Vita is typing';

  @override
  String get asstOffline =>
      'Offline: answers are prepared on your phone using rules.';

  @override
  String get asstOnline =>
      'AI connected: your question and summary numbers go to our server under a pseudonym.';

  @override
  String get asstNote =>
      'Vita does not diagnose or recommend medication. In an emergency, call 112.';

  @override
  String get asstSuggestReport => 'Can you prepare today\'s health report?';

  @override
  String get asstSuggestTraining =>
      'Can you suggest a training plan based on my health?';

  @override
  String get asstSuggestSleep => 'How did I sleep last night?';

  @override
  String get asstSuggestHeart => 'How are my heart and ECG?';

  @override
  String get asstGreeting =>
      'Hi! I\'m Vita, your health assistant. You can ask me about your sleep, heart rate, recovery, daily load, stress, ECG recordings, biological age, steps and workouts.';

  @override
  String get asstThanks =>
      'You\'re welcome! I\'m here if you have another question.';

  @override
  String get asstUnknown =>
      'I didn\'t quite get that. You can ask: how did I sleep, today\'s report, my heart rate, recovery, load, stress, ECG, biological age, steps, or a workout that suits me.';

  @override
  String get asstEmergency =>
      'What you describe could be an emergency. Call 112 now or go to the nearest emergency department. The wristband and this app cannot assess an emergency.';

  @override
  String get asstNoDiagnosis =>
      'I can\'t diagnose or suggest medication or doses; please ask your doctor. I can tell you what I see in your data.';

  @override
  String get asstNoData =>
      'There isn\'t enough data on this yet. The more you wear and sync the wristband, the more I can tell you.';

  @override
  String asstSleep(String start, String end, String duration) {
    return 'Last night you slept $duration, from $start to $end.';
  }

  @override
  String asstSleepScore(String score) {
    return 'Your sleep score is $score/100.';
  }

  @override
  String asstSleepEfficiency(String value) {
    return 'You were asleep for $value% of your time in bed.';
  }

  @override
  String asstSleepDebt(String duration) {
    return 'You slept $duration less than you need; try going to bed a little earlier tonight.';
  }

  @override
  String get asstSleepGood =>
      'Your sleep is within the recommended 7–9 hours; keep it up.';

  @override
  String asstRecovery(String score, String level) {
    return 'Your recovery today is $score/100 ($level).';
  }

  @override
  String asstHrv(String value, String baseline) {
    return 'Your overnight HRV is $value ms; your 14-day usual is $baseline ms.';
  }

  @override
  String asstRestingHr(String value, String baseline) {
    return 'Your resting heart rate is $value bpm; your usual is $baseline bpm.';
  }

  @override
  String asstHeart(String avg, String min, String max) {
    return 'Today your average heart rate is $avg bpm; lowest $min, highest $max.';
  }

  @override
  String asstEcg(String date, String result) {
    return 'Your latest ECG ($date): $result.';
  }

  @override
  String get asstEcgNormal => 'regular rhythm, nothing notable';

  @override
  String get asstEcgFlagged =>
      'there is a finding worth attention; I suggest showing the recording to your doctor';

  @override
  String get asstEcgUnknown =>
      'the recording isn\'t sufficient for an assessment';

  @override
  String get asstEcgNone =>
      'You have no ECG recordings yet. You can take one from the ECG screen on the Health tab.';

  @override
  String get asstEcgNote =>
      'The ECG assessment is an automatic pre-assessment, not a diagnosis.';

  @override
  String asstStrain(String value, String low, String high) {
    return 'Your load today is $value/21; the ideal range for your recovery is $low–$high.';
  }

  @override
  String asstStrainPlain(String value) {
    return 'Your load today is $value/21.';
  }

  @override
  String asstStress(String value) {
    return 'Your average stress today is $value/100.';
  }

  @override
  String get asstStressTip =>
      'A few minutes of slow breathing and short walks during the day can help lower stress.';

  @override
  String asstSteps(String steps, String goal) {
    return 'You\'ve walked $steps steps today; the daily goal is $goal.';
  }

  @override
  String asstStepsLeft(String left) {
    return '$left steps to go; a short walk will do it.';
  }

  @override
  String get asstStepsDone =>
      'You\'ve reached your daily step goal, well done!';

  @override
  String asstBioAge(String bio, String age) {
    return 'Your biological age is $bio; your calendar age is $age.';
  }

  @override
  String get asstBioYounger =>
      'Your data shows a younger picture than your age group.';

  @override
  String get asstBioOlder =>
      'Regular sleep and more movement can help close this gap.';

  @override
  String asstBioCollecting(String days) {
    return 'Collecting data for the biological age report: $days/21 days.';
  }

  @override
  String get asstBioNeedsAge =>
      'Enter your age in your profile to get a biological age.';

  @override
  String asstWorkouts(String count, String duration) {
    return 'In the last 7 days you did $count workouts, $duration in total.';
  }

  @override
  String get asstTrainingHigh =>
      'Your recovery is high, so a hard session suits today. Example: 10 min warm-up, 4 × 4 min at a brisk pace running or cycling (heart rate zone 3–4) with 3 min easy between, 10 min cool-down.';

  @override
  String get asstTrainingMid =>
      'Your recovery is moderate: 30–45 min of brisk walking, cycling or an easy run (heart rate zone 2) is a good choice today.';

  @override
  String get asstTrainingLow =>
      'Your recovery is low: put rest first today. 20–30 min of light walking or stretching is enough.';

  @override
  String get asstTrainingUnknown =>
      'Your recovery can\'t be calculated yet; start with a 30-minute brisk walk and build up based on how you feel.';

  @override
  String asstTrainingWeek(String duration) {
    return 'The weekly target is at least 150 min of moderate activity; you did $duration in the last 7 days.';
  }

  @override
  String get asstTrainingSafety =>
      'Stop at once if you get chest pain, dizziness or unusual shortness of breath.';

  @override
  String asstReportIntro(String date) {
    return 'Your summary for $date:';
  }

  @override
  String get asstFailed =>
      'Couldn\'t reach the server; this answer was prepared on your phone.';

  @override
  String get privacyAiTitle => 'Artificial intelligence';

  @override
  String get privacyAiBody =>
      'The AI report and the health assistant Vita work on your phone with rules by default; no data leaves the phone. If you give AI consent, weekly summaries for the report, and for the assistant your question, your recent messages and the day\'s summary numbers (sleep time, recovery, load, average heart rate, stress, steps, the result of the ECG pre-assessment, age), are sent to our portal under your pseudonym, and the portal passes them to Anthropic\'s Claude AI service (USA) to produce an answer. Your name, ID number, device address and raw measurements are not sent. You can withdraw consent at any time on the AI report screen. The AI does not diagnose or recommend medication.';

  @override
  String get homeNightMore => 'Learn more';

  @override
  String get bedtimeTitle => 'Bedtime routine';

  @override
  String get bedtimeWindDown => 'Time to wind down';

  @override
  String get bedtimeWindDownBody =>
      'The day\'s work is done. Dim the lights, put the phone away and let your body slow down. Breathe in slowly through your nose and out even more slowly. Leave the rest to the night.';

  @override
  String get bedtimeChartTitle => 'Bedtime';

  @override
  String get bedtimeIdeal => 'Ideal bedtime';

  @override
  String get bedtimeIdealRange => 'Ideal range';

  @override
  String bedtimeRangeValue(String time, int minutes) {
    return '$time ±$minutes min';
  }

  @override
  String get bedtimeOnTrack => 'On track';

  @override
  String get bedtimeOff => 'Off track';

  @override
  String bedtimeWeekSummary(int count, int total) {
    return 'Nights in the ideal range: $count/$total';
  }

  @override
  String get bedtimeEmpty =>
      'No bedtimes recorded this week. Wear the wristband at night; once your sleep is recorded, your bedtime appears here.';

  @override
  String bedtimePointSemantics(String day, String time, String status) {
    return '$day: $time, $status';
  }

  @override
  String get bedtimeTipTitle => 'How to find a steady bedtime';

  @override
  String get bedtimeTipBody =>
      'Going to bed at about the same time every evening helps your internal clock settle. Recovery is usually better after nights in the ideal range. If your routine has drifted for a few nights, move your bedtime 15-30 minutes earlier each evening to ease back.';

  @override
  String get milestonesTitle => 'Milestones';

  @override
  String get milestonesDaysWorn => 'Days worn';

  @override
  String get milestonesKeepGoing => 'Keep it up, a new badge is on its way.';

  @override
  String get milestonesStart =>
      'Wear it at night; 4 hours of main sleep counts as 1 day.';

  @override
  String get milestonesThisMonth => 'This month';

  @override
  String get milestonesThisYear => 'This year';

  @override
  String milestonesProgress(int done, int left, String badge) {
    return 'Valid days: $done. $left to go until “$badge”.';
  }

  @override
  String get milestonesProgressHint =>
      'Wear it every night to unlock more badges.';

  @override
  String get milestonesAllDone =>
      'You have unlocked every badge. Amazing consistency!';

  @override
  String milestonesRun(int days) {
    return '$days in a row';
  }

  @override
  String get milestonesCalendar => 'Wear calendar';

  @override
  String get milestonesValid => 'Counted';

  @override
  String get milestonesInvalid => 'Not counted';

  @override
  String milestonesDayValid(String date) {
    return '$date, counted';
  }

  @override
  String milestonesDayInvalid(String date) {
    return '$date, not counted';
  }

  @override
  String get milestonesPrevMonth => 'Previous month';

  @override
  String get milestonesNextMonth => 'Next month';

  @override
  String get milestonesBadges => 'Badges';

  @override
  String milestonesBadgeDays(int days) {
    return '$days valid days';
  }

  @override
  String milestonesBadgeOpen(String badge, int days) {
    return '$badge, $days valid days, unlocked';
  }

  @override
  String milestonesBadgeLocked(String badge, int days) {
    return '$badge, $days valid days, locked';
  }

  @override
  String get milestoneBadge3 => 'First step';

  @override
  String get milestoneBadge7 => 'First week';

  @override
  String get milestoneBadge14 => 'Habit';

  @override
  String get milestoneBadge21 => 'Rhythm';

  @override
  String get milestoneBadge30 => 'One month';

  @override
  String get milestoneBadge60 => 'Consistency';

  @override
  String get milestoneBadge75 => 'Commitment';

  @override
  String get milestoneBadge100 => 'Hundred days';

  @override
  String get milestoneBadge180 => 'Half a year';

  @override
  String get milestoneBadge365 => 'One year';

  @override
  String get milestoneBadge500 => 'Five hundred';

  @override
  String get milestoneBadge1000 => 'Thousand days';

  @override
  String get milestonesRules => 'Wear rules';

  @override
  String get milestonesRuleLead =>
      'Keep it on for at least 4 hours of main sleep to earn 1 valid day.';

  @override
  String get milestonesRule1 =>
      'Night-time heart rate and HRV power your recovery, biological age and other insights. More days mean more reliable results.';

  @override
  String get milestonesRule2 =>
      'Wear it regularly for a sharper health profile.';

  @override
  String get milestonesRule3 =>
      'Miss a day? It just doesn’t count; the days you have collected stay.';

  @override
  String get homeBodyEntry => 'Add weight and body measurements';

  @override
  String get homeDeviceTooltip => 'Wristband details';

  @override
  String get homePairTooltip => 'Pair a wristband';

  @override
  String get pairIntroNoteTitle => 'Note';

  @override
  String get pairIntroNote =>
      'Put the wristband on its charger to charge and wake it. Then tap “Start search”.';

  @override
  String get pairSearchingTitle => 'Searching for your wristband';

  @override
  String pairFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices found',
      one: '1 device found',
    );
    return '$_temp0';
  }

  @override
  String get pairScanAgain => 'Search again';

  @override
  String get personalPhotoChange => 'Change profile picture';

  @override
  String get personalPhotoGallery => 'Choose from library';

  @override
  String get personalPhotoCamera => 'Take photo';

  @override
  String get personalPhotoRemove => 'Remove picture';

  @override
  String get personalPhotoFailed => 'Couldn’t get the photo.';

  @override
  String get personalPhotoNote => 'The picture is stored on this phone only.';

  @override
  String get personalNickname => 'Nickname';

  @override
  String get personalBirthDate => 'Date of birth';

  @override
  String get personalSex => 'Sex';

  @override
  String get personalAdd => 'Add';

  @override
  String personalHeightValue(int cm) {
    return '$cm cm';
  }

  @override
  String get personalAccount => 'Account';

  @override
  String personalAccountPortal(String id) {
    return 'Portal · $id';
  }

  @override
  String get personalAccountLocal => 'This phone only';

  @override
  String get personalDelete => 'Delete account';

  @override
  String get personalDeleteWarning =>
      'This can’t be undone once deleted. Please be careful.';

  @override
  String get personalSignOut => 'Sign out';

  @override
  String get personalDeviceSaveFailed =>
      'Saved on the phone; couldn’t write it to the wristband.';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String signOutBody(String email) {
    return 'You are signed out of your account on this phone and the wristband is disconnected. Your measurements are not deleted. To return to your account, sign in with $email on the welcome screen.';
  }

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'All measurements, ECG recordings, personal info and settings on this phone are deleted and the wristband is unpaired. Sharing with doctors, institutions and family ends; your portal account and data are deleted. Access logs are kept because the law requires it. This can’t be undone.';

  @override
  String deleteAccountType(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get deleteAccountWord => 'DELETE';

  @override
  String get deleteAccountButton => 'Delete permanently';

  @override
  String get deleteAccountFailed =>
      'Couldn’t reach the portal; nothing was deleted. Check your internet connection and try again.';

  @override
  String get emailRow => 'Email';

  @override
  String get emailTitle => 'Sign up with email';

  @override
  String get emailIntro =>
      'Link your email to your account. If you change phones, you sign in with a code sent to this address; no password needed. The address is used only to send codes.';

  @override
  String get emailField => 'Email address';

  @override
  String get emailSend => 'Send code';

  @override
  String emailCodeSent(String email) {
    return 'We sent a 6-digit code to $email. It is valid for 15 minutes.';
  }

  @override
  String get emailCodeField => '6-digit code';

  @override
  String get emailVerify => 'Verify';

  @override
  String get emailResend => 'Resend code';

  @override
  String get emailChangeAddress => 'Change address';

  @override
  String get emailInvalid => 'Enter a valid email address.';

  @override
  String get emailInUse => 'This email is linked to another account.';

  @override
  String get emailTooSoon => 'Wait about half a minute for a new code.';

  @override
  String get emailWrongCode => 'The code is wrong or has expired.';

  @override
  String get emailOffline =>
      'Couldn’t reach the portal. Check your internet connection and try again.';

  @override
  String get emailLinked => 'Email linked to your account';

  @override
  String get emailVerifiedBadge => 'Verified';

  @override
  String get emailLinkedInfo =>
      'On a new phone, tap “Sign in with email” on the welcome screen and enter the code sent to this address.';

  @override
  String get emailRemove => 'Remove email';

  @override
  String get emailRemoveTitle => 'Remove the email?';

  @override
  String get emailRemoveBody =>
      'You won’t be able to sign in with email from another phone. Your recovery code still works.';

  @override
  String get emailDone => 'Your email is verified.';

  @override
  String emailDemoHint(String code) {
    return 'Demo version: no email is sent, the code is $code.';
  }

  @override
  String get emailLoginTitle => 'Sign in with email';

  @override
  String get emailLoginIntro =>
      'Enter the email linked to your account and we’ll send a sign-in code. Your doctor, institution and family connections move to this phone. Measurements don’t move from the old phone; those still on the wristband are fetched when it connects.';

  @override
  String emailLoginSent(String email) {
    return 'If this address is linked to an account, we sent a 6-digit code to $email.';
  }

  @override
  String get emailLoginButton => 'Sign in';

  @override
  String get emailLoginDone => 'Your account is now on this phone.';

  @override
  String get emailLoginLink => 'I have an account: sign in with email';

  @override
  String get signOutNeedsEmailTitle => 'Link an email first';

  @override
  String get signOutNeedsEmailBody =>
      'After signing out, you can only return to your account with your email. No email is linked to your account yet.';

  @override
  String get signOutLinkEmail => 'Link email';

  @override
  String get welcomeTagline => 'Your wristband health data, in one safe place.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get newAccountTitle => 'Create a new account?';

  @override
  String newAccountBody(String email) {
    return 'The measurements, personal info and wristband pairing of $email on this phone are deleted. The portal account stays; you can sign in again with email.';
  }

  @override
  String get newAccountConfirm => 'Create new account';

  @override
  String get emailLoginOtherAccount =>
      'Signed in to another account; the previous account\'s data on this phone was deleted.';

  @override
  String get setupTitle => 'Let\'s get to know you';

  @override
  String get setupHint =>
      'Calories, heart rate zones and biological age are calculated for you from these details. Everything is optional and stays on this phone.';

  @override
  String get setupChooseDate => 'Choose a date';

  @override
  String get setupLaterNote =>
      'You can change them any time in Profile > Personal info.';

  @override
  String get setupSave => 'Save and start';

  @override
  String get setupSkip => 'Not now';
}
