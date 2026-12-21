import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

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
    Locale('es'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// The app name, shown by the operating system. A brand name: not translated.
  ///
  /// In en, this message translates to:
  /// **'Momentum'**
  String get appTitle;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get sampleHabitWater;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Read 20 pages'**
  String get sampleHabitRead;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Meditate'**
  String get sampleHabitMeditate;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Work out'**
  String get sampleHabitWorkout;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'No phone after 10 pm'**
  String get sampleHabitNoPhone;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'glasses'**
  String get sampleUnitGlasses;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Do the month\'s shopping'**
  String get sampleTaskGroceries;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Check the flyer deals before leaving.'**
  String get sampleTaskGroceriesNotes;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Rice and beans'**
  String get sampleChecklistRice;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get sampleChecklistFruit;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Cleaning supplies'**
  String get sampleChecklistCleaning;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Book the dentist'**
  String get sampleTaskDentist;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Pick up medicine at the pharmacy'**
  String get sampleTaskPharmacy;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Study for the English test'**
  String get sampleTaskExam;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Plan the week'**
  String get sampleTaskPlanWeek;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Change the air filter'**
  String get sampleTaskAirFilter;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Renew the driver\'s license'**
  String get sampleTaskLicense;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Sort the trip photos'**
  String get sampleTaskPhotos;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Sign up for the cooking course'**
  String get sampleTaskCourse;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Hand in the month\'s schedule'**
  String get sampleTaskSchedule;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Close the cash register'**
  String get sampleDoneRegister;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Do the laundry'**
  String get sampleDoneLaundry;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km'**
  String get sampleDoneRun;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'English lesson'**
  String get sampleDoneLesson;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Pay the bills'**
  String get sampleDoneBills;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Call the family'**
  String get sampleDoneFamily;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Team meeting'**
  String get sampleDoneMeeting;

  /// Content of the example data.
  ///
  /// In en, this message translates to:
  /// **'Water the plants'**
  String get sampleDonePlants;

  /// Navigation tab of the day.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get shellTodayTab;

  /// Navigation tab of the tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get shellTasksTab;

  /// Navigation tab of the habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get shellHabitsTab;

  /// Navigation tab of the statistics.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get shellStatsTab;

  /// Title of the settings screen and of the button that opens it.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get shellSettings;

  /// Button that creates something.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// Action and title to create a task.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get commonNewTask;

  /// Action and title to create a habit.
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get commonNewHabit;

  /// Reverts the last action.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Button that saves.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Button that deletes.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// Button that gives up.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Puts an offer off.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get commonNotNow;

  /// Button that goes on.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// Button that opens a menu of further actions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get commonMoreOptions;

  /// Task priority.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// Task priority.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// Task priority.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// Task priority.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get priorityUrgent;

  /// Task category.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get categoryPersonal;

  /// Task category.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// Task category.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get categoryStudy;

  /// Task category.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// Task category: the house.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get categoryHome;

  /// Task category: shopping and errands.
  ///
  /// In en, this message translates to:
  /// **'Errands'**
  String get categoryErrands;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get paletteBlue;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get paletteIndigo;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get paletteTeal;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get paletteViolet;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get paletteRose;

  /// Name of a color of the theme.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get paletteAmber;

  /// Palette style that keeps the chosen color.
  ///
  /// In en, this message translates to:
  /// **'Faithful'**
  String get styleFidelity;

  /// Palette style of soft tones.
  ///
  /// In en, this message translates to:
  /// **'Tonal'**
  String get styleTonal;

  /// Palette style of saturated colors.
  ///
  /// In en, this message translates to:
  /// **'Vibrant'**
  String get styleVibrant;

  /// Palette style that mixes hues.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get styleExpressive;

  /// Brightness following the system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Light brightness.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark brightness.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Monday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayShortMonday;

  /// Tuesday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayShortTuesday;

  /// Wednesday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayShortWednesday;

  /// Thursday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayShortThursday;

  /// Friday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayShortFriday;

  /// Saturday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdayShortSaturday;

  /// Sunday, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdayShortSunday;

  /// The current day, as a due date.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dayToday;

  /// The next day, as a due date.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get dayTomorrow;

  /// The previous day, as a due date.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dayYesterday;

  /// Greeting from midnight to 5 am.
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get greetingDawn;

  /// Greeting from 5 am to noon.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// Greeting from noon to 6 pm.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// Greeting from 6 pm to midnight.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// Monday, in full.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayLongMonday;

  /// Tuesday, in full.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayLongTuesday;

  /// Wednesday, in full.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayLongWednesday;

  /// Thursday, in full.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayLongThursday;

  /// Friday, in full.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayLongFriday;

  /// Saturday, in full.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdayLongSaturday;

  /// Sunday, in full.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdayLongSunday;

  /// January, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get monthShortJanuary;

  /// February, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get monthShortFebruary;

  /// March, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get monthShortMarch;

  /// April, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get monthShortApril;

  /// May, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthShortMay;

  /// June, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get monthShortJune;

  /// July, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get monthShortJuly;

  /// August, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get monthShortAugust;

  /// September, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get monthShortSeptember;

  /// October, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get monthShortOctober;

  /// November, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get monthShortNovember;

  /// December, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get monthShortDecember;

  /// A day of a month, as in 12 Nov.
  ///
  /// In en, this message translates to:
  /// **'{month} {day}'**
  String dateDayMonth(int day, String month);

  /// Date pattern of the intl package for a day of another week: day and abbreviated month.
  ///
  /// In en, this message translates to:
  /// **'MMM d'**
  String get dateShortPattern;

  /// A due date some days in the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day ago} other{{count} days ago}}'**
  String dayDaysAgo(int count);

  /// A task that repeats every day.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get recurrenceDaily;

  /// A task that repeats from Monday to Friday.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get recurrenceWeekdays;

  /// A task that repeats on some weekdays, listed short.
  ///
  /// In en, this message translates to:
  /// **'Every {days}'**
  String recurrenceWeekly(String days);

  /// A task that repeats on a day of each month.
  ///
  /// In en, this message translates to:
  /// **'Monthly on day {day}'**
  String recurrenceMonthly(int day);

  /// What the faithful palette style does.
  ///
  /// In en, this message translates to:
  /// **'True to the chosen color'**
  String get styleFidelityDescription;

  /// What the tonal palette style does.
  ///
  /// In en, this message translates to:
  /// **'Soft, balanced tones'**
  String get styleTonalDescription;

  /// What the vibrant palette style does.
  ///
  /// In en, this message translates to:
  /// **'More saturated colors'**
  String get styleVibrantDescription;

  /// What the expressive palette style does.
  ///
  /// In en, this message translates to:
  /// **'A bolder mix of hues'**
  String get styleExpressiveDescription;

  /// Title of the screen shown when the app cannot start.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorStartupTitle;

  /// Explains that the app cannot start and that nothing was lost.
  ///
  /// In en, this message translates to:
  /// **'Momentum could not open. Your data is still on this device.'**
  String get errorStartupMessage;

  /// Button that tries again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// Line under the app name on the day page.
  ///
  /// In en, this message translates to:
  /// **'Tasks, habits and rhythm'**
  String get shellTagline;

  /// Tooltip of a button that closes.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Read out for the button that closes a menu.
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get commonCloseMenu;

  /// Title of the sheet that orders the tasks of the day.
  ///
  /// In en, this message translates to:
  /// **'Order of the day'**
  String get todayOrderTitle;

  /// Section of the habits of the day.
  ///
  /// In en, this message translates to:
  /// **'Today\'s habits'**
  String get todayHabitsTitle;

  /// Section of the tasks of the day.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get todayTasksTitle;

  /// Section of the tasks of the day, with how many are open.
  ///
  /// In en, this message translates to:
  /// **'For today · {count}'**
  String todayTasksCountTitle(int count);

  /// Button that orders the tasks of the day.
  ///
  /// In en, this message translates to:
  /// **'Reorder tasks'**
  String get todayReorderTooltip;

  /// Heading of the tasks finished today, with how many.
  ///
  /// In en, this message translates to:
  /// **'Done today · {count}'**
  String todayDoneTitle(int count);

  /// Every task of the day is finished.
  ///
  /// In en, this message translates to:
  /// **'All of today\'s tasks are done.'**
  String get todayAllDoneMessage;

  /// No task for the day.
  ///
  /// In en, this message translates to:
  /// **'No tasks for today.'**
  String get todayNoTasksMessage;

  /// Heading of the card with the progress of the day.
  ///
  /// In en, this message translates to:
  /// **'Today\'s progress'**
  String get todayHeroTitle;

  /// Read out for the progress bar of the day.
  ///
  /// In en, this message translates to:
  /// **'Progress of the day'**
  String get todayHeroSemantics;

  /// How many tasks and habits of the day are done.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} items'**
  String todayHeroItems(int done, int total);

  /// The momentum score. The first word is a brand name.
  ///
  /// In en, this message translates to:
  /// **'Momentum {score}'**
  String todayHeroMomentum(int score);

  /// Said when nothing is planned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned. A free day to get ahead.'**
  String get todayStageNothingPlanned;

  /// Said when nothing is done yet.
  ///
  /// In en, this message translates to:
  /// **'One step at a time.'**
  String get todayStageNotStarted;

  /// Said under a third of the day.
  ///
  /// In en, this message translates to:
  /// **'You started! Every step counts.'**
  String get todayStageStarted;

  /// Said from a third of the day.
  ///
  /// In en, this message translates to:
  /// **'Good pace. Keep it up.'**
  String get todayStageSteady;

  /// Said from two thirds of the day.
  ///
  /// In en, this message translates to:
  /// **'Final stretch — almost there.'**
  String get todayStageClosing;

  /// Said when the day is complete.
  ///
  /// In en, this message translates to:
  /// **'Day complete! You kept the rhythm.'**
  String get todayStageComplete;

  /// Title of the first use.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Momentum'**
  String get todayWelcomeTitle;

  /// What the app is for, on the first use.
  ///
  /// In en, this message translates to:
  /// **'Organize tasks, grow habits and watch your rhythm build day by day.'**
  String get todayWelcomeMessage;

  /// Button to create the first task.
  ///
  /// In en, this message translates to:
  /// **'First task'**
  String get todayWelcomeFirstTask;

  /// Button that loads the example data.
  ///
  /// In en, this message translates to:
  /// **'Explore with example data'**
  String get todayWelcomeSample;

  /// Said after loading the example data.
  ///
  /// In en, this message translates to:
  /// **'Example data loaded. Explore freely!'**
  String get todayWelcomeSampleLoaded;

  /// Closes a card for good.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get commonDismiss;

  /// Said after finishing a task.
  ///
  /// In en, this message translates to:
  /// **'Task completed'**
  String get commonTaskCompleted;

  /// Title of the recap of the week.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get todaySummaryTitle;

  /// The momentum rose since the week before.
  ///
  /// In en, this message translates to:
  /// **'Up {points, plural, =1{1 point} other{{points} points}} from last week'**
  String momentumUp(int points);

  /// The momentum fell since the week before.
  ///
  /// In en, this message translates to:
  /// **'Down {points, plural, =1{1 point} other{{points} points}} from last week'**
  String momentumDown(int points);

  /// The momentum did not change since the week before.
  ///
  /// In en, this message translates to:
  /// **'Same as last week'**
  String get momentumSame;

  /// Label under the score of the week.
  ///
  /// In en, this message translates to:
  /// **'momentum'**
  String get todaySummaryMomentum;

  /// Label under the number of tasks of the week.
  ///
  /// In en, this message translates to:
  /// **'tasks'**
  String get todaySummaryTasks;

  /// Label under the number of habit days of the week.
  ///
  /// In en, this message translates to:
  /// **'check-ins'**
  String get todaySummaryCheckIns;

  /// Best day of the week.
  ///
  /// In en, this message translates to:
  /// **'Best day: {weekday}, {date}'**
  String todaySummaryBestDay(String weekday, String date);

  /// Habit kept best, with its rate.
  ///
  /// In en, this message translates to:
  /// **'Strongest habit: {name} ({percent}%)'**
  String todaySummaryStrongestHabit(String name, int percent);

  /// Title of the offer to move open tasks to tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Plan tomorrow'**
  String get todayPlanTitle;

  /// How many tasks are still open.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 task was left open today.} other{{count} tasks were left open today.}}'**
  String todayPlanMessage(int count);

  /// Tasks not listed on the card.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String todayPlanMore(int count);

  /// Button that moves the open tasks to tomorrow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Move to tomorrow} other{Move {count} to tomorrow}}'**
  String todayPlanMove(int count);

  /// Said after moving tasks to tomorrow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Task moved to tomorrow} other{{count} tasks moved to tomorrow}}'**
  String todayPlanMoved(int count);

  /// How to reorder a list.
  ///
  /// In en, this message translates to:
  /// **'Drag by the handle to change the order'**
  String get commonReorderHint;

  /// Button that saves a new order.
  ///
  /// In en, this message translates to:
  /// **'Save order'**
  String get commonSaveOrder;

  /// Filter of the open tasks.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get taskFilterOpen;

  /// Filter of the tasks of today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get taskFilterToday;

  /// Filter of the tasks ahead.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get taskFilterUpcoming;

  /// Filter of the tasks without a date.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get taskFilterNoDate;

  /// Filter of the finished tasks.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get taskFilterDone;

  /// Group of the tasks past their day.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get taskGroupOverdue;

  /// Group of the tasks of today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get taskGroupToday;

  /// Group of the tasks of tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get taskGroupTomorrow;

  /// Group of the tasks of the coming days.
  ///
  /// In en, this message translates to:
  /// **'In the next days'**
  String get taskGroupNextDays;

  /// Group of the tasks further ahead.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get taskGroupLater;

  /// Group of the tasks without a date.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get taskGroupNoDate;

  /// Placeholder of the task search.
  ///
  /// In en, this message translates to:
  /// **'Search tasks'**
  String get taskSearchHint;

  /// Nothing matches the search.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get taskNoResultsTitle;

  /// What to do when nothing matches.
  ///
  /// In en, this message translates to:
  /// **'Try another search or remove the filters.'**
  String get taskNoResultsMessage;

  /// Nothing finished yet.
  ///
  /// In en, this message translates to:
  /// **'No achievements yet'**
  String get taskNoDoneTitle;

  /// Where finished tasks will show.
  ///
  /// In en, this message translates to:
  /// **'Finished tasks show here, grouped by day.'**
  String get taskNoDoneMessage;

  /// No tasks at all.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get taskEmptyTitle;

  /// Invitation to plan.
  ///
  /// In en, this message translates to:
  /// **'No tasks here. How about planning the next step?'**
  String get taskEmptyMessage;

  /// Action that finishes a task.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get taskComplete;

  /// Action that opens a task again.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get taskReopen;

  /// Action that opens a task to change it.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get taskEdit;

  /// Said after reopening a task.
  ///
  /// In en, this message translates to:
  /// **'Task reopened'**
  String get taskReopened;

  /// Said after finishing a repeating task.
  ///
  /// In en, this message translates to:
  /// **'Completed · next {date}'**
  String taskCompletedNext(String date);

  /// Said after deleting a task.
  ///
  /// In en, this message translates to:
  /// **'“{title}” deleted'**
  String taskDeleted(String title);

  /// Said after adding a task.
  ///
  /// In en, this message translates to:
  /// **'Task added'**
  String get taskAdded;

  /// Said after adding a task with a date.
  ///
  /// In en, this message translates to:
  /// **'Task added for {date}'**
  String taskAddedFor(String date);

  /// Said after saving changes to a task.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get taskSaved;

  /// Read out for a task.
  ///
  /// In en, this message translates to:
  /// **'{title}, {priority} priority'**
  String taskSemantics(String title, String priority);

  /// Due date of a late task.
  ///
  /// In en, this message translates to:
  /// **'Overdue · {date}'**
  String taskOverdue(String date);

  /// Checklist items not listed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{+1 item} other{+{count} items}}'**
  String taskMoreItems(int count);

  /// Title of the editor of an existing task.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get taskEditorEditTitle;

  /// Placeholder of the title of a task.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get taskEditorTitleHint;

  /// Placeholder of the notes of a task.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get taskEditorNotesHint;

  /// Section of the checklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get taskEditorChecklist;

  /// Section of the priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get taskEditorPriority;

  /// Section of the due date.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get taskEditorWhen;

  /// Section of the category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get taskEditorCategory;

  /// Shortcut for a week from now.
  ///
  /// In en, this message translates to:
  /// **'In 1 week'**
  String get taskEditorInOneWeek;

  /// Field of the date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get taskEditorDate;

  /// Field of the time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get taskEditorTime;

  /// A task without a time.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get taskEditorAllDay;

  /// Button that removes the time.
  ///
  /// In en, this message translates to:
  /// **'Remove time'**
  String get taskEditorClearTime;

  /// The time and the reminder need a date.
  ///
  /// In en, this message translates to:
  /// **'Set a date first'**
  String get taskEditorDateFirst;

  /// Field of the recurrence.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get taskEditorRepeat;

  /// A task that does not repeat.
  ///
  /// In en, this message translates to:
  /// **'Does not repeat'**
  String get taskEditorNoRepeat;

  /// Button that removes the recurrence.
  ///
  /// In en, this message translates to:
  /// **'Do not repeat'**
  String get taskEditorClearRepeat;

  /// Recurrence on chosen weekdays.
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get taskEditorWeekly;

  /// Recurrence on the day of each month.
  ///
  /// In en, this message translates to:
  /// **'Every month, on day {day}'**
  String taskEditorMonthly(int day);

  /// Button that applies a choice.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// Button that adds.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// Field of the reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get taskEditorReminder;

  /// When a task without a time is reminded.
  ///
  /// In en, this message translates to:
  /// **'At {time} on the day'**
  String taskEditorReminderDefault(String time);

  /// When a task with a time is reminded.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String taskEditorReminderAt(String time);

  /// Placeholder of a new checklist item.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get taskEditorAddItem;

  /// Button that removes a checklist item.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get taskEditorRemoveItem;

  /// Date pattern of the intl package for the due date in the editor.
  ///
  /// In en, this message translates to:
  /// **'EEE, MMM d'**
  String get taskDuePattern;

  /// Said after undoing a deletion.
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get commonRestored;

  /// Asks whether to lose unsaved edits.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get commonDiscardTitle;

  /// What discarding means.
  ///
  /// In en, this message translates to:
  /// **'What you typed will not be saved.'**
  String get commonDiscardMessage;

  /// Button that throws the edits away.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get commonDiscard;

  /// Button that goes back to editing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get commonKeepEditing;

  /// Title of the time picker.
  ///
  /// In en, this message translates to:
  /// **'Choose the time'**
  String get commonPickTime;

  /// Monday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get weekdayLetterMonday;

  /// Tuesday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayLetterTuesday;

  /// Wednesday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weekdayLetterWednesday;

  /// Thursday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayLetterThursday;

  /// Friday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get weekdayLetterFriday;

  /// Saturday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdayLetterSaturday;

  /// Sunday as a single letter.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdayLetterSunday;

  /// Filter of every habit.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get habitFilterAll;

  /// Filter of the habits of today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get habitFilterToday;

  /// Filter of the habits still to do today.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get habitFilterPending;

  /// Filter of the habits done today.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get habitFilterDone;

  /// Schedule of a habit kept all week.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get habitScheduleEveryDay;

  /// Schedule of a habit kept on Saturday and Sunday.
  ///
  /// In en, this message translates to:
  /// **'Weekends'**
  String get habitScheduleWeekends;

  /// Card line of a habit not due today.
  ///
  /// In en, this message translates to:
  /// **'Not scheduled today · {schedule}'**
  String habitNotScheduledToday(String schedule);

  /// Card line of a habit skipped today.
  ///
  /// In en, this message translates to:
  /// **'Day off today · {schedule}'**
  String habitDayOffToday(String schedule);

  /// How far a counted habit is today.
  ///
  /// In en, this message translates to:
  /// **'Today: {progress}'**
  String habitTodayCount(String progress);

  /// Action that takes back the check of today.
  ///
  /// In en, this message translates to:
  /// **'Uncheck {name} today'**
  String habitUncheckToday(String name);

  /// Action that checks a habit today.
  ///
  /// In en, this message translates to:
  /// **'Mark {name} as done today'**
  String habitCheckToday(String name);

  /// Streak of a habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count}-day streak} other{{count}-day streak}}'**
  String habitStreakSemantics(int count);

  /// Said after adding a step to a counted habit.
  ///
  /// In en, this message translates to:
  /// **'{name} · {progress}'**
  String habitProgressToast(String name, String progress);

  /// Said when a check keeps a streak going.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{name} · {count} day in a row} other{{name} · {count} days in a row}}'**
  String habitStreakToast(String name, int count);

  /// Said when a habit is done for today.
  ///
  /// In en, this message translates to:
  /// **'{name} done for today'**
  String habitDoneToast(String name);

  /// Said after marking a day off.
  ///
  /// In en, this message translates to:
  /// **'Day off marked. The streak goes on.'**
  String get habitDayOffMarked;

  /// Said after removing a day off.
  ///
  /// In en, this message translates to:
  /// **'Day off removed'**
  String get habitDayOffRemoved;

  /// Menu item that takes one step back.
  ///
  /// In en, this message translates to:
  /// **'Undo one step'**
  String get habitUndoStep;

  /// Action that removes the day off.
  ///
  /// In en, this message translates to:
  /// **'Remove day off'**
  String get habitRemoveDayOff;

  /// Action that takes today off.
  ///
  /// In en, this message translates to:
  /// **'Day off today'**
  String get habitDayOff;

  /// Explains what a day off does.
  ///
  /// In en, this message translates to:
  /// **'Does not count and keeps the streak'**
  String get habitDayOffHint;

  /// Menu item that opens a habit.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get habitViewDetails;

  /// State of a habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'day off today'**
  String get habitStateDayOff;

  /// State of a habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'done today'**
  String get habitStateDone;

  /// State of a habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'pending today'**
  String get habitStatePending;

  /// Counted habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{name}, {state}. Tap to add, hold for more options.'**
  String habitCounterSemantics(String name, String state);

  /// Habit done once a day, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{name}, {state}. Tap to toggle, hold for more options.'**
  String habitToggleSemantics(String name, String state);

  /// Title of the habits page with no habit.
  ///
  /// In en, this message translates to:
  /// **'Small steps, every day'**
  String get habitEmptyTitle;

  /// Text of the habits page with no habit.
  ///
  /// In en, this message translates to:
  /// **'Habits build momentum. Start with something simple.'**
  String get habitEmptyMessage;

  /// Button that creates a habit.
  ///
  /// In en, this message translates to:
  /// **'Create habit'**
  String get habitCreate;

  /// Hint of the habit search.
  ///
  /// In en, this message translates to:
  /// **'Search habits'**
  String get habitSearchHint;

  /// Title over the habits a search found.
  ///
  /// In en, this message translates to:
  /// **'Results · {count}'**
  String habitResults(int count);

  /// Title over the habits.
  ///
  /// In en, this message translates to:
  /// **'Your habits'**
  String get habitListTitle;

  /// Button that reorders habits.
  ///
  /// In en, this message translates to:
  /// **'Reorder habits'**
  String get habitReorderTooltip;

  /// No habit matches.
  ///
  /// In en, this message translates to:
  /// **'No habits here'**
  String get habitNoResultsTitle;

  /// What to try when no habit matches.
  ///
  /// In en, this message translates to:
  /// **'Try another search or filter.'**
  String get habitNoResultsMessage;

  /// Title of the sheet that reorders habits.
  ///
  /// In en, this message translates to:
  /// **'Order of the habits'**
  String get habitOrderTitle;

  /// What tapping the summary does.
  ///
  /// In en, this message translates to:
  /// **'Show pending habits'**
  String get habitSummaryShowPending;

  /// Habits due today, after the number done.
  ///
  /// In en, this message translates to:
  /// **'/ {count} today'**
  String habitSummaryOfToday(int count);

  /// Longest running streak, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Best active streak: {count} day} other{Best active streak: {count} days}}'**
  String habitBestActiveStreak(int count);

  /// A number of days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day} other{{count} days}}'**
  String habitDays(int count);

  /// Progress bar of the habits done today.
  ///
  /// In en, this message translates to:
  /// **'Habits done today'**
  String get habitSummaryProgress;

  /// Title of the dialog that deletes a habit.
  ///
  /// In en, this message translates to:
  /// **'Delete habit?'**
  String get habitDeleteTitle;

  /// Text of the dialog that deletes a habit.
  ///
  /// In en, this message translates to:
  /// **'“{name}” leaves your list. You can still undo right after.'**
  String habitDeleteMessage(String name);

  /// What is lost: the days logged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day logged} other{{count} days logged}}'**
  String habitDeleteDays(int count);

  /// What is lost: the running streak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Current streak of {count} day} other{Current streak of {count} days}}'**
  String habitDeleteStreak(int count);

  /// What is lost: the reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder turned off'**
  String get habitDeleteReminder;

  /// Said after deleting a habit.
  ///
  /// In en, this message translates to:
  /// **'Habit “{name}” deleted'**
  String habitDeleted(String name);

  /// Said after checking a day in the history.
  ///
  /// In en, this message translates to:
  /// **'{day} marked as done'**
  String habitDayChecked(String day);

  /// Said after unchecking a day in the history.
  ///
  /// In en, this message translates to:
  /// **'{day} unchecked'**
  String habitDayUnchecked(String day);

  /// Button that edits a habit.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get habitEditTooltip;

  /// Button that deletes a habit.
  ///
  /// In en, this message translates to:
  /// **'Delete habit'**
  String get habitDelete;

  /// Title of the history of a habit.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get habitHistoryTitle;

  /// Title of the chart by weekday.
  ///
  /// In en, this message translates to:
  /// **'By weekday (8 weeks)'**
  String get habitWeekdayTitle;

  /// Words beside the number of the current streak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{day in\na row} other{days in\na row}}'**
  String habitStreakLabel(int count);

  /// Button that restarts the count of today.
  ///
  /// In en, this message translates to:
  /// **'Start over today'**
  String get habitRestartToday;

  /// Button that takes back the check of today.
  ///
  /// In en, this message translates to:
  /// **'Undo today'**
  String get habitUndoToday;

  /// Button that adds a step to a counted habit.
  ///
  /// In en, this message translates to:
  /// **'Add · {progress}'**
  String habitAddStep(String progress);

  /// Button that checks today.
  ///
  /// In en, this message translates to:
  /// **'Mark today'**
  String get habitMarkToday;

  /// Button that takes a step back.
  ///
  /// In en, this message translates to:
  /// **'One less'**
  String get habitOneLess;

  /// Label of the longest streak.
  ///
  /// In en, this message translates to:
  /// **'Record in days'**
  String get habitRecordDays;

  /// Label of the rate of the last 30 days.
  ///
  /// In en, this message translates to:
  /// **'30-day rate'**
  String get habitRate30Days;

  /// How to edit the history.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to fix the history. Hold it to mark a day off.'**
  String get habitHistoryHint;

  /// Chart of completions by weekday, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Completions by weekday'**
  String get habitWeekdayChart;

  /// Said after editing a habit.
  ///
  /// In en, this message translates to:
  /// **'Habit updated'**
  String get habitSaved;

  /// Said after creating a habit.
  ///
  /// In en, this message translates to:
  /// **'Habit “{name}” created'**
  String habitCreated(String name);

  /// Hint of the habit name.
  ///
  /// In en, this message translates to:
  /// **'Habit name'**
  String get habitNameHint;

  /// Title of the icon picker.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get habitIconTitle;

  /// Title of the color picker.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get habitColorTitle;

  /// One color, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Color {number}'**
  String habitColorOption(int number);

  /// Title of the shape picker.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get habitShapeTitle;

  /// One shape, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Shape {number}'**
  String habitShapeOption(int number);

  /// Title of the days of a habit.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get habitFrequencyTitle;

  /// Error when no day is chosen.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one day.'**
  String get habitFrequencyEmpty;

  /// Title of the daily goal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get habitTargetTitle;

  /// Button that lowers the goal.
  ///
  /// In en, this message translates to:
  /// **'Lower the goal'**
  String get habitTargetDecrease;

  /// Button that raises the goal.
  ///
  /// In en, this message translates to:
  /// **'Raise the goal'**
  String get habitTargetIncrease;

  /// Times a day.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Once} other{{count} times}}'**
  String habitTargetTimes(int count);

  /// Hint of the unit of the goal.
  ///
  /// In en, this message translates to:
  /// **'Unit (glasses, pages...)'**
  String get habitUnitHint;

  /// Title of the reminder of a habit.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get habitReminderTitle;

  /// Row that picks the reminder time.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get habitReminderTime;

  /// When the reminder rings.
  ///
  /// In en, this message translates to:
  /// **'On the chosen days'**
  String get habitReminderDays;

  /// No reminder chosen.
  ///
  /// In en, this message translates to:
  /// **'No reminder'**
  String get habitReminderNone;

  /// Button that removes the reminder.
  ///
  /// In en, this message translates to:
  /// **'Remove reminder'**
  String get habitReminderClear;

  /// One icon, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Icon {number}'**
  String habitIconOption(int number);

  /// A done day of the history, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{day}, done'**
  String habitDayDone(String day);

  /// A day off of the history, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{day}, day off'**
  String habitDaySkipped(String day);

  /// A day not done of the history, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{day}, not done'**
  String habitDayOpen(String day);

  /// Name of the milestone habits3.
  ///
  /// In en, this message translates to:
  /// **'Routine set'**
  String get achievementHabits3Title;

  /// What unlocks the milestone habits3.
  ///
  /// In en, this message translates to:
  /// **'Create 3 habits'**
  String get achievementHabits3Description;

  /// Name of the milestone tasks10.
  ///
  /// In en, this message translates to:
  /// **'First steps'**
  String get achievementTasks10Title;

  /// What unlocks the milestone tasks10.
  ///
  /// In en, this message translates to:
  /// **'Complete 10 tasks'**
  String get achievementTasks10Description;

  /// Name of the milestone streak7.
  ///
  /// In en, this message translates to:
  /// **'Solid week'**
  String get achievementStreak7Title;

  /// What unlocks the milestone streak7.
  ///
  /// In en, this message translates to:
  /// **'Keep a habit 7 days in a row'**
  String get achievementStreak7Description;

  /// Name of the milestone perfect1.
  ///
  /// In en, this message translates to:
  /// **'Perfect day'**
  String get achievementPerfect1Title;

  /// What unlocks the milestone perfect1.
  ///
  /// In en, this message translates to:
  /// **'Do every habit of a day'**
  String get achievementPerfect1Description;

  /// Name of the milestone tasks100.
  ///
  /// In en, this message translates to:
  /// **'One hundred'**
  String get achievementTasks100Title;

  /// What unlocks the milestone tasks100.
  ///
  /// In en, this message translates to:
  /// **'Complete 100 tasks'**
  String get achievementTasks100Description;

  /// Name of the milestone streak30.
  ///
  /// In en, this message translates to:
  /// **'A steady month'**
  String get achievementStreak30Title;

  /// What unlocks the milestone streak30.
  ///
  /// In en, this message translates to:
  /// **'Keep a habit 30 days in a row'**
  String get achievementStreak30Description;

  /// Name of the milestone perfect7.
  ///
  /// In en, this message translates to:
  /// **'Seven perfect days'**
  String get achievementPerfect7Title;

  /// What unlocks the milestone perfect7.
  ///
  /// In en, this message translates to:
  /// **'Reach 7 perfect days'**
  String get achievementPerfect7Description;

  /// Name of the milestone streak100.
  ///
  /// In en, this message translates to:
  /// **'One hundred days'**
  String get achievementStreak100Title;

  /// What unlocks the milestone streak100.
  ///
  /// In en, this message translates to:
  /// **'Keep a habit 100 days in a row'**
  String get achievementStreak100Description;

  /// Name of the milestone tasks500.
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get achievementTasks500Title;

  /// What unlocks the milestone tasks500.
  ///
  /// In en, this message translates to:
  /// **'Complete 500 tasks'**
  String get achievementTasks500Description;

  /// A milestone already reached.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get achievementUnlocked;

  /// Progress of a milestone, on its badge.
  ///
  /// In en, this message translates to:
  /// **'{value}/{goal}'**
  String achievementProgress(int value, int goal);

  /// Progress of a milestone, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{value} of {goal}'**
  String achievementProgressSemantics(int value, int goal);

  /// A badge, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{title}, {description}. {state}'**
  String achievementSemantics(String title, String description, String state);

  /// Said when a milestone is reached.
  ///
  /// In en, this message translates to:
  /// **'Achievement: {title}'**
  String achievementToast(String title);

  /// Label under the number of tasks done in a week.
  ///
  /// In en, this message translates to:
  /// **'tasks in\n7 days'**
  String get statsTasksSevenDays;

  /// Label under the longest running streak.
  ///
  /// In en, this message translates to:
  /// **'longest active\nstreak'**
  String get statsBestActiveStreak;

  /// Title over the chart of the week.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get statsThisWeek;

  /// Weekday with the most done this week.
  ///
  /// In en, this message translates to:
  /// **'Best day: {weekday}'**
  String statsBestDay(String weekday);

  /// Most consistent habit of the week.
  ///
  /// In en, this message translates to:
  /// **'Strongest habit: {name} · {percent}%'**
  String statsStrongestHabit(String name, int percent);

  /// Title over the activity calendar.
  ///
  /// In en, this message translates to:
  /// **'Activity ({count} weeks)'**
  String statsActivityTitle(int count);

  /// Weekday on which the most is usually done.
  ///
  /// In en, this message translates to:
  /// **'Your most productive day is usually {weekday}.'**
  String statsBestWeekday(String weekday);

  /// Title over the milestones, with how many were reached.
  ///
  /// In en, this message translates to:
  /// **'Achievements · {done}/{total}'**
  String statsAchievements(int done, int total);

  /// Title over the tasks by category.
  ///
  /// In en, this message translates to:
  /// **'Categories · 30 days'**
  String get statsCategoriesTitle;

  /// Title over the rate of each habit.
  ///
  /// In en, this message translates to:
  /// **'Habit consistency · 30 days'**
  String get statsConsistencyTitle;

  /// Rate of one habit, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Consistency of {name}'**
  String statsConsistencySemantics(String name);

  /// Title of the score of the week.
  ///
  /// In en, this message translates to:
  /// **'Momentum of the week'**
  String get statsMomentumTitle;

  /// Opens, and titles, the explanation of the momentum score.
  ///
  /// In en, this message translates to:
  /// **'What momentum is'**
  String get statsMomentumInfo;

  /// What the momentum score is.
  ///
  /// In en, this message translates to:
  /// **'A score from 0 to 100 for your last 7 days, made of three parts.'**
  String get statsMomentumInfoMessage;

  /// A part of the momentum score and its weight.
  ///
  /// In en, this message translates to:
  /// **'{part} · {percent}%'**
  String statsMomentumPart(String part, int percent);

  /// The habits part of the momentum score.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get statsMomentumHabits;

  /// What the habits part measures.
  ///
  /// In en, this message translates to:
  /// **'How many of the habits due you did'**
  String get statsMomentumHabitsHint;

  /// The tasks part of the momentum score.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get statsMomentumTasks;

  /// What the tasks part measures.
  ///
  /// In en, this message translates to:
  /// **'How many of the tasks due in the week you finished'**
  String get statsMomentumTasksHint;

  /// The consistency part of the momentum score.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get statsMomentumConsistency;

  /// What the consistency part measures.
  ///
  /// In en, this message translates to:
  /// **'On how many days you did something'**
  String get statsMomentumConsistencyHint;

  /// How a part without data is handled.
  ///
  /// In en, this message translates to:
  /// **'A part with nothing to measure in the week is left out, and the others weigh more.'**
  String get statsMomentumInfoNote;

  /// Closes an explanation.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// The categories with nothing done.
  ///
  /// In en, this message translates to:
  /// **'Nothing completed yet'**
  String get statsNoCompletions;

  /// Tasks done, over the categories.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} task completed} other{{count} tasks completed}}'**
  String statsCompletedTotal(int count);

  /// Tasks done on the day picked in the chart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{day}, no task completed} one{{day}, {count} task completed} other{{day}, {count} tasks completed}}'**
  String statsDayCaption(String day, int count);

  /// Chart of tasks by day, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Tasks completed per day'**
  String get statsTasksPerDayChart;

  /// Start of the legend of the activity calendar.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get statsLegendLess;

  /// End of the legend of the activity calendar.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get statsLegendMore;

  /// One day of the activity calendar, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{day}, nothing done} one{{day}, {count} completion} other{{day}, {count} completions}}'**
  String statsDayActivity(String day, int count);

  /// Title of the theme section.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeTitle;

  /// Title of the accent colors.
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get settingsAccentTitle;

  /// One accent color, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'{color} color'**
  String settingsColorOption(String color);

  /// Title of the palette styles.
  ///
  /// In en, this message translates to:
  /// **'Palette style'**
  String get settingsPaletteStyle;

  /// Switch that follows the colors of the device.
  ///
  /// In en, this message translates to:
  /// **'System colors'**
  String get settingsSystemColors;

  /// What the system colors switch does.
  ///
  /// In en, this message translates to:
  /// **'Uses the wallpaper (Android 12+) when available'**
  String get settingsSystemColorsHint;

  /// Title of the motion section.
  ///
  /// In en, this message translates to:
  /// **'Motion and touch'**
  String get settingsMotionTitle;

  /// Switch that reduces animations.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// What reducing motion does.
  ///
  /// In en, this message translates to:
  /// **'Replaces springs and shape morphing with direct changes'**
  String get settingsReduceMotionHint;

  /// Switch of the haptic feedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get settingsHaptics;

  /// What haptic feedback does.
  ///
  /// In en, this message translates to:
  /// **'Subtle vibrations when completing items'**
  String get settingsHapticsHint;

  /// Title of the notifications section.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsTitle;

  /// Switch of the reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// What the reminders are.
  ///
  /// In en, this message translates to:
  /// **'Habit and task alerts at the chosen times'**
  String get settingsRemindersHint;

  /// Switch of the weekly summary.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary'**
  String get settingsWeeklySummary;

  /// When the weekly summary comes.
  ///
  /// In en, this message translates to:
  /// **'Sundays at 19:00, with your week'**
  String get settingsWeeklySummaryHint;

  /// Warning that notifications are blocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked by the system'**
  String get settingsNotificationsBlocked;

  /// Blocked warning that opens the system settings.
  ///
  /// In en, this message translates to:
  /// **'Reminders will not show. Tap to open the settings.'**
  String get settingsNotificationsOpenSettings;

  /// Blocked warning that asks for permission.
  ///
  /// In en, this message translates to:
  /// **'Reminders will not show. Tap to allow.'**
  String get settingsNotificationsAllow;

  /// Title of the backup section.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackupTitle;

  /// Row that saves a backup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get settingsExport;

  /// What exporting does.
  ///
  /// In en, this message translates to:
  /// **'Saves tasks and habits to a JSON file'**
  String get settingsExportHint;

  /// Row that restores a backup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get settingsImport;

  /// What importing does.
  ///
  /// In en, this message translates to:
  /// **'Replaces the current data with the file’s'**
  String get settingsImportHint;

  /// Title of the data section.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsDataTitle;

  /// Row that adds the example data.
  ///
  /// In en, this message translates to:
  /// **'Load example data'**
  String get settingsSample;

  /// What the example data is.
  ///
  /// In en, this message translates to:
  /// **'Adds tasks and habits with history'**
  String get settingsSampleHint;

  /// Said after adding the example data.
  ///
  /// In en, this message translates to:
  /// **'Example data added'**
  String get settingsSampleAdded;

  /// Row that erases everything.
  ///
  /// In en, this message translates to:
  /// **'Erase all data'**
  String get settingsErase;

  /// What erasing removes.
  ///
  /// In en, this message translates to:
  /// **'Removes tasks, habits and history'**
  String get settingsEraseHint;

  /// Title of the dialog that erases everything.
  ///
  /// In en, this message translates to:
  /// **'Erase all data?'**
  String get settingsEraseTitle;

  /// Text of the dialog that erases everything.
  ///
  /// In en, this message translates to:
  /// **'Everything is removed from this device. This cannot be undone.'**
  String get settingsEraseMessage;

  /// Button that erases everything.
  ///
  /// In en, this message translates to:
  /// **'Erase all'**
  String get settingsEraseConfirm;

  /// Said after erasing everything.
  ///
  /// In en, this message translates to:
  /// **'All data was erased'**
  String get settingsErased;

  /// Number of tasks in a dialog.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} task} other{{count} tasks}}'**
  String settingsTasksCount(int count);

  /// Number of habits in a dialog.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} habit} other{{count} habits}}'**
  String settingsHabitsCount(int count);

  /// Habits erased with their history.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} habit and its history} other{{count} habits and their history}}'**
  String settingsHabitsHistoryCount(int count);

  /// Said after saving a backup.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSaved;

  /// The backup could not be saved.
  ///
  /// In en, this message translates to:
  /// **'Could not save the backup'**
  String get backupSaveFailed;

  /// The file could not be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file'**
  String get backupOpenFailed;

  /// Title of the system dialog that saves.
  ///
  /// In en, this message translates to:
  /// **'Save backup'**
  String get backupSaveDialogTitle;

  /// Title of the system dialog that opens.
  ///
  /// In en, this message translates to:
  /// **'Open backup'**
  String get backupOpenDialogTitle;

  /// Title of the dialog that restores a backup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get backupRestoreTitle;

  /// Text of the dialog that restores a backup.
  ///
  /// In en, this message translates to:
  /// **'The backup of {date} replaces the current data.'**
  String backupRestoreMessage(String date);

  /// Button that restores a backup.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// Said after restoring a backup.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// The file is not a backup of this app.
  ///
  /// In en, this message translates to:
  /// **'The file is not a Momentum backup.'**
  String get backupErrorNotMomentum;

  /// The backup is from a newer app.
  ///
  /// In en, this message translates to:
  /// **'Backup made by a newer version of the app.'**
  String get backupErrorVersion;

  /// The file is not readable.
  ///
  /// In en, this message translates to:
  /// **'The file is corrupted or not valid JSON.'**
  String get backupErrorMalformed;

  /// The file is over the size limit.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 10 MB.'**
  String get backupErrorTooLarge;

  /// Name and version at the end of the settings.
  ///
  /// In en, this message translates to:
  /// **'Momentum {version}'**
  String settingsVersion(String version);

  /// Where the data is kept.
  ///
  /// In en, this message translates to:
  /// **'Data saved only on this device'**
  String get settingsDataLocal;

  /// Title of the sheet that asks to send reminders.
  ///
  /// In en, this message translates to:
  /// **'Get reminders?'**
  String get reminderPromptTitle;

  /// Why the notification permission is asked.
  ///
  /// In en, this message translates to:
  /// **'Momentum lets you know at the time of your habits, on the due date of your tasks and with the summary of the week. Nothing leaves your device.'**
  String get reminderPromptMessage;

  /// Said when the permission is refused.
  ///
  /// In en, this message translates to:
  /// **'Without permission, reminders will not show'**
  String get reminderDeniedToast;

  /// Title of the dialog about blocked notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked'**
  String get reminderBlockedTitle;

  /// How to allow blocked notifications.
  ///
  /// In en, this message translates to:
  /// **'To get reminders, allow notifications in the app settings. They are turned on when you come back.'**
  String get reminderBlockedMessage;

  /// Button that opens the system settings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get reminderOpenSettings;

  /// Said when reminders are turned on.
  ///
  /// In en, this message translates to:
  /// **'Notifications turned on'**
  String get reminderEnabled;

  /// Said when the user comes back without allowing.
  ///
  /// In en, this message translates to:
  /// **'Notifications are still blocked'**
  String get reminderStillBlocked;

  /// Name of the notification channel of reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get notificationChannelName;

  /// What the reminders channel sends.
  ///
  /// In en, this message translates to:
  /// **'Reminders of habits and tasks'**
  String get notificationChannelDescription;

  /// Name of the notification channel of the weekly summary.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary'**
  String get notificationSummaryChannelName;

  /// What the summary channel sends.
  ///
  /// In en, this message translates to:
  /// **'The summary of your week'**
  String get notificationSummaryChannelDescription;

  /// Body of the reminder of a counted habit.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal: {goal}'**
  String notificationHabitGoal(String goal);

  /// Body of the reminder of a habit.
  ///
  /// In en, this message translates to:
  /// **'Time to look after this habit'**
  String get notificationHabitBody;

  /// Body of the reminder of a task without a time.
  ///
  /// In en, this message translates to:
  /// **'Task for today'**
  String get notificationTaskToday;

  /// Body of the reminder of a task at its time.
  ///
  /// In en, this message translates to:
  /// **'Task due now'**
  String get notificationTaskNow;

  /// Title of the weekly summary notification.
  ///
  /// In en, this message translates to:
  /// **'Your week on Momentum'**
  String get notificationSummaryTitle;

  /// Body of the weekly summary notification.
  ///
  /// In en, this message translates to:
  /// **'See your score, your best day and your strongest habit.'**
  String get notificationSummaryBody;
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
      <String>['en', 'es', 'pt', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
