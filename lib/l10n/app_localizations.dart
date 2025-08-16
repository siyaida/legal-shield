import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @generalErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get generalErrorTitle;

  /// No description provided for @generalErrorBody.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again later or contact support.'**
  String get generalErrorBody;

  /// No description provided for @connectionErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection Error'**
  String get connectionErrorTitle;

  /// No description provided for @connectionErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach the server. Please check your internet connection and try again.'**
  String get connectionErrorBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @serverErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Unavailable'**
  String get serverErrorTitle;

  /// No description provided for @serverErrorBody.
  ///
  /// In en, this message translates to:
  /// **'We\'re currently having trouble retrieving data from the server. Please try again later.'**
  String get serverErrorBody;

  /// No description provided for @generalError.
  ///
  /// In en, this message translates to:
  /// **'Oops, Something went wrong !'**
  String get generalError;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Internet Connection Error'**
  String get networkError;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @welcomeGuest.
  ///
  /// In en, this message translates to:
  /// **'Welcome guest'**
  String get welcomeGuest;

  /// No description provided for @helloAndWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hello and welcome'**
  String get helloAndWelcome;

  /// No description provided for @joinUsButTellUsWhoYou.
  ///
  /// In en, this message translates to:
  /// **'Please join us, but tell us who you are?'**
  String get joinUsButTellUsWhoYou;

  /// No description provided for @yourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Your phone number'**
  String get yourPhoneNumber;

  /// No description provided for @yourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get yourPassword;

  /// No description provided for @enterYourPasswordHere.
  ///
  /// In en, this message translates to:
  /// **'Enter your password here'**
  String get enterYourPasswordHere;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotYourPassword;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t you have an account?'**
  String get dontHaveAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @orPleaseLogThrough.
  ///
  /// In en, this message translates to:
  /// **'Or please log in through'**
  String get orPleaseLogThrough;

  /// No description provided for @searchCountryOrCode.
  ///
  /// In en, this message translates to:
  /// **'Search for the country name or dial code'**
  String get searchCountryOrCode;

  /// No description provided for @phoneNum.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNum;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidNumber;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'password Does not Match'**
  String get passwordNotMatch;

  /// No description provided for @helloDear.
  ///
  /// In en, this message translates to:
  /// **'Hello, dear'**
  String get helloDear;

  /// No description provided for @whatAreYouLooking.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get whatAreYouLooking;

  /// No description provided for @officialSponsors.
  ///
  /// In en, this message translates to:
  /// **'Official sponsors'**
  String get officialSponsors;

  /// No description provided for @whatDoWehave.
  ///
  /// In en, this message translates to:
  /// **'What do we have?'**
  String get whatDoWehave;

  /// No description provided for @nashmi.
  ///
  /// In en, this message translates to:
  /// **'dear'**
  String get nashmi;

  /// No description provided for @fillForm.
  ///
  /// In en, this message translates to:
  /// **'Please fill out the following form to create your own account'**
  String get fillForm;

  /// No description provided for @whatYourName.
  ///
  /// In en, this message translates to:
  /// **'What is your name?'**
  String get whatYourName;

  /// No description provided for @nameHintText.
  ///
  /// In en, this message translates to:
  /// **'Enter your name here'**
  String get nameHintText;

  /// No description provided for @maleOrFemale.
  ///
  /// In en, this message translates to:
  /// **'Male or female'**
  String get maleOrFemale;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @doYouAgree.
  ///
  /// In en, this message translates to:
  /// **'Do you agree to the'**
  String get doYouAgree;

  /// No description provided for @termsAndPolicy.
  ///
  /// In en, this message translates to:
  /// **'terms and conditions and privacy policy?'**
  String get termsAndPolicy;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @receivedCodeOnYourPhone.
  ///
  /// In en, this message translates to:
  /// **'You have received the code on your phone, please fill it in the following field'**
  String get receivedCodeOnYourPhone;

  /// No description provided for @codeHintText.
  ///
  /// In en, this message translates to:
  /// **'Enter your code here'**
  String get codeHintText;

  /// No description provided for @didntReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code? You can resend the code again after '**
  String get didntReceiveCode;

  /// No description provided for @enterTheCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get enterTheCode;

  /// No description provided for @welcomeNashmi.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeNashmi;

  /// No description provided for @helloHello.
  ///
  /// In en, this message translates to:
  /// **'Hello, welcome'**
  String get helloHello;

  /// No description provided for @thanksFollowing.
  ///
  /// In en, this message translates to:
  /// **'Thank you for following. From now on, you can do anything with us in Nashmi Market however you want. Don’t forget to see what happens to us on Nashmi Day.'**
  String get thanksFollowing;

  /// No description provided for @cont.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get cont;

  /// No description provided for @dontCare.
  ///
  /// In en, this message translates to:
  /// **'Don\'t care '**
  String get dontCare;

  /// No description provided for @yaNashmi.
  ///
  /// In en, this message translates to:
  /// **'dear'**
  String get yaNashmi;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number in the following field to identify you. We will send you a code to your phone'**
  String get enterYourPhoneNumber;

  /// No description provided for @sendTheCode.
  ///
  /// In en, this message translates to:
  /// **'Send the code'**
  String get sendTheCode;

  /// No description provided for @like.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// No description provided for @addYourRating.
  ///
  /// In en, this message translates to:
  /// **'Add your rating'**
  String get addYourRating;

  /// No description provided for @viewRatings.
  ///
  /// In en, this message translates to:
  /// **'View ratings'**
  String get viewRatings;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @addressAndLocation.
  ///
  /// In en, this message translates to:
  /// **'Address and location'**
  String get addressAndLocation;

  /// No description provided for @callDirectly.
  ///
  /// In en, this message translates to:
  /// **'Call directly'**
  String get callDirectly;

  /// No description provided for @mostRated.
  ///
  /// In en, this message translates to:
  /// **'Most rated'**
  String get mostRated;

  /// No description provided for @mostLikes.
  ///
  /// In en, this message translates to:
  /// **'Most likes'**
  String get mostLikes;

  /// No description provided for @nearestDistance.
  ///
  /// In en, this message translates to:
  /// **'Nearest distance'**
  String get nearestDistance;

  /// No description provided for @favoritesList.
  ///
  /// In en, this message translates to:
  /// **'Favorites list'**
  String get favoritesList;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @getKnowUs.
  ///
  /// In en, this message translates to:
  /// **'Get to know us'**
  String get getKnowUs;

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @talkToNashmi.
  ///
  /// In en, this message translates to:
  /// **'Talk to Nashmi'**
  String get talkToNashmi;

  /// No description provided for @advertiseWithUs.
  ///
  /// In en, this message translates to:
  /// **'Advertise with us'**
  String get advertiseWithUs;

  /// No description provided for @complaintsAndSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Complaints and suggestions'**
  String get complaintsAndSuggestions;

  /// No description provided for @participateNashmiMarket.
  ///
  /// In en, this message translates to:
  /// **'Participate in Nashmi Market'**
  String get participateNashmiMarket;

  /// No description provided for @editAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get editAccount;

  /// No description provided for @yourCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Your current password'**
  String get yourCurrentPassword;

  /// No description provided for @yourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Your new password'**
  String get yourNewPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @saveModifications.
  ///
  /// In en, this message translates to:
  /// **'Save modifications'**
  String get saveModifications;

  /// No description provided for @editImage.
  ///
  /// In en, this message translates to:
  /// **'Edit image'**
  String get editImage;

  /// No description provided for @toContactNashmiMarket.
  ///
  /// In en, this message translates to:
  /// **'To contact Nashmi Market management'**
  String get toContactNashmiMarket;

  /// No description provided for @joinNashmiTitle.
  ///
  /// In en, this message translates to:
  /// **'Join the directory of service and product providers in Nashmi Market'**
  String get joinNashmiTitle;

  /// No description provided for @joinNashmiBody.
  ///
  /// In en, this message translates to:
  /// **'Fill in your information here and we will contact you as soon as possible.'**
  String get joinNashmiBody;

  /// No description provided for @joinNashmi.
  ///
  /// In en, this message translates to:
  /// **'Join {appName}'**
  String joinNashmi(Object appName);

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Legal Shield'**
  String get appName;

  /// No description provided for @fillInfoToContactYou.
  ///
  /// In en, this message translates to:
  /// **'Fill in your information and we will contact you as soon as possible'**
  String get fillInfoToContactYou;

  /// No description provided for @forComplaints.
  ///
  /// In en, this message translates to:
  /// **'For complaints and suggestions'**
  String get forComplaints;

  /// No description provided for @fillComplaintToContactYou.
  ///
  /// In en, this message translates to:
  /// **'Fill out your complaint or suggestion here and we will contact you as soon as possible'**
  String get fillComplaintToContactYou;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @yourMessage.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get yourMessage;

  /// No description provided for @messageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message title'**
  String get messageTitle;

  /// No description provided for @writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write us your message here'**
  String get writeYourMessageHere;

  /// No description provided for @yourComplaintOrSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Your complaint or suggestion'**
  String get yourComplaintOrSuggestion;

  /// No description provided for @attachPicturesOrFiles.
  ///
  /// In en, this message translates to:
  /// **'Attach pictures or files'**
  String get attachPicturesOrFiles;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @nashmiDay.
  ///
  /// In en, this message translates to:
  /// **'Nashmi day'**
  String get nashmiDay;

  /// No description provided for @luxuriousOffers.
  ///
  /// In en, this message translates to:
  /// **'Luxurious offers'**
  String get luxuriousOffers;

  /// No description provided for @remainingTimeOffers.
  ///
  /// In en, this message translates to:
  /// **'Remaining time for offers'**
  String get remainingTimeOffers;

  /// No description provided for @offerDetails.
  ///
  /// In en, this message translates to:
  /// **'Offer details'**
  String get offerDetails;

  /// No description provided for @watchItNow.
  ///
  /// In en, this message translates to:
  /// **'Watch it now'**
  String get watchItNow;

  /// No description provided for @scanQR.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code to take the offer'**
  String get scanQR;

  /// No description provided for @sold.
  ///
  /// In en, this message translates to:
  /// **'sold'**
  String get sold;

  /// No description provided for @ofe.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get ofe;

  /// No description provided for @catchUpBeforeOfferOver.
  ///
  /// In en, this message translates to:
  /// **'Catch up before the offer is over'**
  String get catchUpBeforeOfferOver;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @catchOffer.
  ///
  /// In en, this message translates to:
  /// **'Let\'s catch the offer'**
  String get catchOffer;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to '**
  String get welcomeTo;

  /// No description provided for @nashmiMarket.
  ///
  /// In en, this message translates to:
  /// **'Nashmi Market'**
  String get nashmiMarket;

  /// No description provided for @commercialAndServiceFacilities.
  ///
  /// In en, this message translates to:
  /// **'Commercial and service facilities in '**
  String get commercialAndServiceFacilities;

  /// No description provided for @allRegionsAndGovernorates.
  ///
  /// In en, this message translates to:
  /// **'In all regions and governorates It is '**
  String get allRegionsAndGovernorates;

  /// No description provided for @present.
  ///
  /// In en, this message translates to:
  /// **'present'**
  String get present;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @introDes0.
  ///
  /// In en, this message translates to:
  /// **'Get ready for an ideal experience in seeking services from professionals And technicians simply with the click of a button.Browse professionals by ratings and check expertise And the skills and evaluations of each professional that he obtained through us'**
  String get introDes0;

  /// No description provided for @introDes1.
  ///
  /// In en, this message translates to:
  /// **'Restaurants, stores, commercial and service facilities can all be found here Only one place, Nashmi Market.Simply search and browse by departments and regions'**
  String get introDes1;

  /// No description provided for @introDes2.
  ///
  /// In en, this message translates to:
  /// **'Search from anywhere in the Hashemite Kingdom of Jordan for any A service or facility you need within the Hashemite Kingdom of Jordan simply.'**
  String get introDes2;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials'**
  String get invalidCredentials;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @requireRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'This operation is sensitive and requires recent authentication. Log in again before retrying this request.'**
  String get requireRecentLogin;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted successfully.'**
  String get deleteAccountSuccess;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Authorization Failed'**
  String get authFailed;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @reviewSubmittedMsg.
  ///
  /// In en, this message translates to:
  /// **'Your review has been submitted successfully'**
  String get reviewSubmittedMsg;

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @termsMsg.
  ///
  /// In en, this message translates to:
  /// **'to continue, must agree to terms and conditions'**
  String get termsMsg;

  /// No description provided for @genderMsg.
  ///
  /// In en, this message translates to:
  /// **'Select your gender'**
  String get genderMsg;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter pin code'**
  String get enterOtp;

  /// No description provided for @startAfter.
  ///
  /// In en, this message translates to:
  /// **'Start After'**
  String get startAfter;

  /// No description provided for @endAfter.
  ///
  /// In en, this message translates to:
  /// **'End After'**
  String get endAfter;

  /// No description provided for @offerPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Only {offerPrice} {currency}'**
  String offerPriceLabel(Object currency, Object offerPrice);

  /// No description provided for @purchaseLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'For the first {limit} buyers only'**
  String purchaseLimitLabel(Object limit);

  /// No description provided for @onlyWith.
  ///
  /// In en, this message translates to:
  /// **'only'**
  String get onlyWith;

  /// No description provided for @insteadOf.
  ///
  /// In en, this message translates to:
  /// **'instead of'**
  String get insteadOf;

  /// No description provided for @offerEndedLabel.
  ///
  /// In en, this message translates to:
  /// **'You can\'t scan QR Code, Offer ended.'**
  String get offerEndedLabel;

  /// No description provided for @successScanMsg.
  ///
  /// In en, this message translates to:
  /// **'Scanned Successfully'**
  String get successScanMsg;

  /// No description provided for @outOfStockText.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStockText;

  /// No description provided for @purchasedText.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get purchasedText;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @successfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Successfully Updated'**
  String get successfullyUpdated;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @locationAccess.
  ///
  /// In en, this message translates to:
  /// **'Location Access'**
  String get locationAccess;

  /// No description provided for @locationAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Allow location access so that we can display the stores closest to you'**
  String get locationAccessBody;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled in your device'**
  String get locationServiceDisabled;

  /// No description provided for @states.
  ///
  /// In en, this message translates to:
  /// **'States'**
  String get states;

  /// No description provided for @cities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get cities;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @offerEndedMsg.
  ///
  /// In en, this message translates to:
  /// **'Offer Ended'**
  String get offerEndedMsg;

  /// No description provided for @sentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Sent Successfully'**
  String get sentSuccessfully;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account ?\nAll of your data will be erased.'**
  String get deleteAccountBody;

  /// No description provided for @belNashmi.
  ///
  /// In en, this message translates to:
  /// **'Nashmi'**
  String get belNashmi;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @after.
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get after;

  /// No description provided for @otpResendMsg.
  ///
  /// In en, this message translates to:
  /// **'OTP code has been resent'**
  String get otpResendMsg;

  /// No description provided for @selectState.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get selectState;

  /// No description provided for @selectCity.
  ///
  /// In en, this message translates to:
  /// **'Select City'**
  String get selectCity;

  /// No description provided for @tellUsAboutYou.
  ///
  /// In en, this message translates to:
  /// **'Tell us about yourself'**
  String get tellUsAboutYou;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYou;

  /// No description provided for @determineArea.
  ///
  /// In en, this message translates to:
  /// **'Determine Area'**
  String get determineArea;

  /// No description provided for @cross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get cross;

  /// No description provided for @licensedCompanies.
  ///
  /// In en, this message translates to:
  /// **'Licensed Companies'**
  String get licensedCompanies;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @requestLegalProtection.
  ///
  /// In en, this message translates to:
  /// **'Request legal protection'**
  String get requestLegalProtection;

  /// No description provided for @lawsAndRegulations.
  ///
  /// In en, this message translates to:
  /// **'Laws and regulations'**
  String get lawsAndRegulations;

  /// No description provided for @doYouHaveALegalQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you have a legal question? Ask me.'**
  String get doYouHaveALegalQuestion;

  /// No description provided for @salam.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get salam;

  /// No description provided for @mapLocation.
  ///
  /// In en, this message translates to:
  /// **'Map Location'**
  String get mapLocation;

  /// No description provided for @moreCompanies.
  ///
  /// In en, this message translates to:
  /// **'More Companies'**
  String get moreCompanies;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @companyVlog.
  ///
  /// In en, this message translates to:
  /// **'Company Vlog'**
  String get companyVlog;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQS'**
  String get faqs;

  /// No description provided for @personalProfile.
  ///
  /// In en, this message translates to:
  /// **'Personal Profile'**
  String get personalProfile;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @startNow.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get startNow;

  /// No description provided for @startNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Start your journey with confidence and security with {appName}.'**
  String startNowLabel(Object appName);

  /// No description provided for @orYouCan.
  ///
  /// In en, this message translates to:
  /// **'Or you can'**
  String get orYouCan;

  /// No description provided for @browseAsGuest.
  ///
  /// In en, this message translates to:
  /// **'browse as guest.'**
  String get browseAsGuest;

  /// No description provided for @checkYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Check your messages'**
  String get checkYourPhone;

  /// No description provided for @checkPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'An OTP verification code has been sent to your phone via WhatsApp. Please enter the received code to log in.'**
  String get checkPhoneLabel;

  /// No description provided for @congrats.
  ///
  /// In en, this message translates to:
  /// **'Congrats'**
  String get congrats;

  /// No description provided for @congratsText.
  ///
  /// In en, this message translates to:
  /// **'The account has been successfully activated, you can now browse the application and use all the features without limits.'**
  String get congratsText;

  /// No description provided for @providerName.
  ///
  /// In en, this message translates to:
  /// **'Whats your name?'**
  String get providerName;

  /// No description provided for @assistanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Your Legal Assistant'**
  String get assistanceTitle;

  /// No description provided for @assistanceBody.
  ///
  /// In en, this message translates to:
  /// **'I am here to assist you with any legal questions or concerns. Start a conversation to get the help you need!'**
  String get assistanceBody;

  /// No description provided for @intro1Title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Legal Shield'**
  String get intro1Title;

  /// No description provided for @intro1Body.
  ///
  /// In en, this message translates to:
  /// **'Your comprehensive legal guide for Hajj and Umrah, ensuring you a safe and secure journey.'**
  String get intro1Body;

  /// No description provided for @intro2Title.
  ///
  /// In en, this message translates to:
  /// **'Learn About Laws and Regulations'**
  String get intro2Title;

  /// No description provided for @intro2Body.
  ///
  /// In en, this message translates to:
  /// **'Easily discover all the laws and regulations governing Hajj and Umrah in one place.'**
  String get intro2Body;

  /// No description provided for @intro3Title.
  ///
  /// In en, this message translates to:
  /// **'Get Legal Insurance'**
  String get intro3Title;

  /// No description provided for @intro3Body.
  ///
  /// In en, this message translates to:
  /// **'Request legal insurance tailored to protect your rights during Hajj and Umrah.'**
  String get intro3Body;

  /// No description provided for @intro4Title.
  ///
  /// In en, this message translates to:
  /// **'Your Legal Inquiries in One Step'**
  String get intro4Title;

  /// No description provided for @intro4Body.
  ///
  /// In en, this message translates to:
  /// **'Connect with AI designed to provide accurate and instant answers to your legal questions about Hajj and Umrah.'**
  String get intro4Body;

  /// No description provided for @intro5Title.
  ///
  /// In en, this message translates to:
  /// **'Choose Wisely'**
  String get intro5Title;

  /// No description provided for @intro5Body.
  ///
  /// In en, this message translates to:
  /// **'Learn about officially approved companies offering reliable Hajj and Umrah services. Start your journey with confidence and security through Legal Shield.'**
  String get intro5Body;

  /// No description provided for @aiHint.
  ///
  /// In en, this message translates to:
  /// **'Message you legal helper..'**
  String get aiHint;

  /// No description provided for @ourGuest.
  ///
  /// In en, this message translates to:
  /// **'Our Guest,'**
  String get ourGuest;

  /// No description provided for @emptyMsgPrompt1.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get emptyMsgPrompt1;

  /// No description provided for @emptyMsgResponse1.
  ///
  /// In en, this message translates to:
  /// **'I am your smart legal assistant. I am here to help you with any legal questions.'**
  String get emptyMsgResponse1;

  /// No description provided for @emptyMsgPrompt2.
  ///
  /// In en, this message translates to:
  /// **'I lost my passport, what should I do?'**
  String get emptyMsgPrompt2;

  /// No description provided for @emptyMsgResponse2.
  ///
  /// In en, this message translates to:
  /// **'You should go to the nearest security unit located in all areas and facilities of the premises, and report it immediately.'**
  String get emptyMsgResponse2;

  /// No description provided for @selectStateAndCity.
  ///
  /// In en, this message translates to:
  /// **'Select state an city'**
  String get selectStateAndCity;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @governmentServices.
  ///
  /// In en, this message translates to:
  /// **'Government Services'**
  String get governmentServices;

  /// No description provided for @hajjAndUmrah.
  ///
  /// In en, this message translates to:
  /// **'Hajj and Umrah'**
  String get hajjAndUmrah;

  /// No description provided for @saudiVisitors.
  ///
  /// In en, this message translates to:
  /// **'Saudi Visitors'**
  String get saudiVisitors;

  /// No description provided for @hajAndOmraRituals.
  ///
  /// In en, this message translates to:
  /// **'Haj And Omra Rituals'**
  String get hajAndOmraRituals;

  /// No description provided for @legalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Legal Advice'**
  String get legalAdvice;

  /// No description provided for @legalQuestions.
  ///
  /// In en, this message translates to:
  /// **'Legal Questions'**
  String get legalQuestions;

  /// No description provided for @smartGuide.
  ///
  /// In en, this message translates to:
  /// **'My Smart Guide'**
  String get smartGuide;

  /// No description provided for @immediateLegalConsultation.
  ///
  /// In en, this message translates to:
  /// **'Immediate legal consultation with a lawyer'**
  String get immediateLegalConsultation;

  /// No description provided for @consultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get consultation;

  /// No description provided for @hajRituals.
  ///
  /// In en, this message translates to:
  /// **'Haj Rituals'**
  String get hajRituals;

  /// No description provided for @omraRituals.
  ///
  /// In en, this message translates to:
  /// **'Omra Rituals'**
  String get omraRituals;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next Step'**
  String get nextStep;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @subscribeNowText.
  ///
  /// In en, this message translates to:
  /// **'Subscribe now in {appName}'**
  String subscribeNowText(Object appName);

  /// No description provided for @proShieldFeatures.
  ///
  /// In en, this message translates to:
  /// **'Pro Shield Features'**
  String get proShieldFeatures;

  /// No description provided for @bookLawyerAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book an appointment with a legal lawyer to answer all your inquiries.'**
  String get bookLawyerAppointment;

  /// No description provided for @chatWithLawyer.
  ///
  /// In en, this message translates to:
  /// **'Chat directly with a specialized lawyer anytime without limits, 24/7.'**
  String get chatWithLawyer;

  /// No description provided for @currentSubscription.
  ///
  /// In en, this message translates to:
  /// **'Your Current Subscription'**
  String get currentSubscription;

  /// No description provided for @subscriptionActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'Your current subscription is active until {date}.'**
  String subscriptionActiveUntil(Object date);

  /// No description provided for @noActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'You do not have an active subscription. Enter the subscription code you received from the company managing your campaign to activate your subscription.'**
  String get noActiveSubscription;

  /// No description provided for @provideIdToActivate.
  ///
  /// In en, this message translates to:
  /// **'Please provide your residency number to activate the subscription.'**
  String get provideIdToActivate;

  /// No description provided for @activationCode.
  ///
  /// In en, this message translates to:
  /// **'Activation Code'**
  String get activationCode;

  /// No description provided for @activateSubscription.
  ///
  /// In en, this message translates to:
  /// **'Activate Subscription'**
  String get activateSubscription;

  /// No description provided for @codeAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'The entered code has already been used. Please enter a valid activation code.'**
  String get codeAlreadyUsed;

  /// No description provided for @codeError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid activation code.'**
  String get codeError;

  /// No description provided for @contactCustomerService.
  ///
  /// In en, this message translates to:
  /// **'Contact Customer Service'**
  String get contactCustomerService;

  /// No description provided for @subscriptionSuccessMsg.
  ///
  /// In en, this message translates to:
  /// **'You have been subscribed successfully'**
  String get subscriptionSuccessMsg;

  /// No description provided for @haj.
  ///
  /// In en, this message translates to:
  /// **'Haj'**
  String get haj;

  /// No description provided for @omra.
  ///
  /// In en, this message translates to:
  /// **'Omra'**
  String get omra;

  /// No description provided for @hajAndOmra.
  ///
  /// In en, this message translates to:
  /// **'Haj And Omra'**
  String get hajAndOmra;

  /// No description provided for @licensedTravelAgencies.
  ///
  /// In en, this message translates to:
  /// **'Licensed travel agencies'**
  String get licensedTravelAgencies;

  /// No description provided for @noSubscriptionText.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any active subscription yet'**
  String get noSubscriptionText;

  /// No description provided for @subscribeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscribe now'**
  String get subscribeNow;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @contactUsOnWhatsAppText.
  ///
  /// In en, this message translates to:
  /// **'Contact customer service via WhatsApp'**
  String get contactUsOnWhatsAppText;

  /// No description provided for @tourism.
  ///
  /// In en, this message translates to:
  /// **'Tourism'**
  String get tourism;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
