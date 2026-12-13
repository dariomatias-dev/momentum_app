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
