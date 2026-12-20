import 'package:easy_localization/easy_localization.dart';

/// A class defined for strings in the app
class ManagerStrings {
  /// Config Strings
  static String get noRouteFound => tr('noRouteFound');

  static String get success => tr('success');

  static String get skip => tr('skip');

  static String get add => tr('add');

  static String get question => tr('question');

  static String get noContent => tr('noContent');

  static String get second => tr('second');

  static String get score => tr('yourScore');

  static String get badRequest => tr('badRequest');

  static String get forbidden => tr('forbidden');

  static String get unAuthorized => tr('unAuthorized');

  static String get notFound => tr('notFound');

  static String get internalServerError => tr('internalServerError');

  static String get invalidEmptyName => tr('invalidEmptyName');

  static String get nameShouldNotContainNumbers =>
      tr('nameShouldNotContainNumbers');

  static String get invalidName => tr('invalidName');

  static String get connectTimeOut => tr('connectTimeOut');

  static String get cancel => tr('cancel');

  static String get receiveTimeOut => tr('receiveTimeOut');

  static String get sendTimeOut => tr('sendTimeOut');

  static String get cacheError => tr('cacheError');

  static String get noInternetConnection => tr('noInternetConnection');

  static String get unknown => tr('unknown');

  static String get sessionFinished => tr('sessionFinished');

  static String get invalidEmptyEmail => tr('invalidEmptyEmail');

  static String get invalidEmail => tr('invalidEmail');

  static String get appointments => tr('totalAppointments');

  static String get doYouWantToChangeIt => tr('doYouWantToChangeIt');

  static String get invalidPasswordLength => tr('invalidEmptyPassword');

  static String get invalidPasswordUpper => tr('invalidPasswordUpper');

  static String get invalidPasswordSymbol => tr('invalidPasswordSymbol');

  static String get fullName => tr('fullName');

  static String get letsPlayQuiz => tr('letsPlayQuiz');

  static String get letsStartQuiz => tr('letsStartQuiz');

  static String get enterYourInformation => tr('enterYourInformation');

  /// Errors
  static String get sendMessageError => tr(' Failed to send the message');

  static String get timeoutError => tr(' Timeout reached, message not sent');

  static String get serverResponseError =>
      tr(' Failed to send the message, try again');

  /// Success
  static String get messageSent => tr('Message sent successfully');

  /// General
  static String get serverResponse => tr('Server response: ');

  static String get retrySending => tr('Failed to send the message');

  static String get tryAgain => tr('Error!');

  static String get messageToInstructor => tr('messageToInstructor');

  static String get chatHere => tr('chatHere');

  static String get howDoYouWantToMessageTheInstructor =>
      tr('howDoYouWantToMessageTheInstructor');

  static String get messageViaWhatsapp => tr('messageViaWhatsapp');

  static String get messageViaInstagram => tr('messageViaInstagram');

  static String get messageViaEmail => tr('messageViaEmail');

  static String get doctorHunt => tr('doctorHunt');

  static String get home => tr('home');

  static String get chat => tr('chat');

  static String get viewAppointments => tr('viewAppointments');

  static String get availableTimes => tr('availableTimes');

  static String get patientsData => tr('patientsData');

  static String get settings => tr('settings');

  static String get overView => tr('overView');

  static String get search => tr('search');

  static String get nearestAppointments => tr('nearestAppointments');

  static String get noUpcomingAppointmentsYet =>
      tr('noUpcomingAppointmentsYet');

  static String get patientsWhoBooked => tr('patientsWhoBooked');

  static String get patientsWithUpcomingAppointments =>
      tr('patientsWithUpcomingAppointments');

  static String get patientsWhoMessagedDoctor =>
      tr('patientsWhoMessagedDoctor');

  static String get appointmentDetails => tr('appointmentDetails');

  static String get contactNumber => tr('contactNumber');

  static String get status => tr('status');

  static String get appointmentTime => tr('appointmentTime');

  static String get addNewDate => tr('addNewDate');


  static String get noAvailableTimes => tr('noAvailableTimes');

  static String get close => tr('close');

  static String get addTime => tr('addTime');

  static String get enterTime => tr('enterTime');
  static String get more => tr('more');


  static String get addNewTime => tr('addNewTime');

  static String get timeRemovedSuccessfully => tr('timeRemovedSuccessfully');

  static String get errorOccurred => tr('errorOccurred');
  static String get timeAddedSuccessfully => tr('timeAddedSuccessfully');
  static String get confirmDeletion => tr('confirmDeletion');
  static String get areYouSureDeleteDateAppointments => tr('areYouSureDeleteDateAppointments');
  static String get confirm => tr('confirm');
  static String get selectDate => tr('selectDate');
  static String get pickDate => tr('pickDate');
  static String get addTimes => tr('addTimes');
  static String get save => tr('save');
  static String get selectDateAndTime => tr('selectDateAndTime');
  static String get manageYourAvailability => tr('manageYourAvailability');

  static String get addYourFirstDate => tr('addYourFirstDate');
  static String get times => tr('times');

  static String get patientsDetails => tr('patientsDetails');
  static String get patientName => tr('patientName');
  static String get hereWhereAllYourPatientsDetailsWillBeDisplayed => tr('hereWhereAllYourPatientsDetailsWillBeDisplayed');
  static String get patients => tr('patients');
  static String get patientDetails => tr('patientDetails');
  static String get medicalRecords => tr('medicalRecords');
  static String get noRecordsFound => tr('noRecordsFound');
  static String get login => tr('login');
  static String get enterYourId => tr('enterYourId');
  static String get enterYourPhone => tr('enterYourPhone');
  static String get invalidPhoneOrId => tr('invalidPhoneOrId');

  /// Appointment statuses and consultation types
  static String get statusPending => tr('statusPending');
  static String get statusConfirmed => tr('statusConfirmed');
  static String get statusDone => tr('statusDone');
  static String get statusCancelled => tr('statusCancelled');
  static String get consultationType => tr('consultationType');
  static String get paidConsultation => tr('paidConsultation');
  static String get supportedConsultation => tr('supportedConsultation');
  static String get supportedAppointments => tr('supportedAppointments');
  static String get supportStatus => tr('supportStatus');
  static String get supportNotRequired => tr('supportNotRequired');
  static String get supportPending => tr('supportPending');
  static String get supportApproved => tr('supportApproved');
  static String get supportRejected => tr('supportRejected');

  /// Support workflow
  static String get supportRequests => tr('supportRequests');
  static String get approve => tr('approve');
  static String get reject => tr('reject');
  static String get markDone => tr('markDone');
  static String get confirmAppointment => tr('confirmAppointment');
  static String get cancelAppointment => tr('cancelAppointment');
  static String get statusUpdatedSuccessfully => tr('statusUpdatedSuccessfully');
  static String get statusUpdateFailed => tr('statusUpdateFailed');
  static String get supportUpdatedSuccessfully => tr('supportUpdatedSuccessfully');
  static String get viewProof => tr('viewProof');
  static String get noSupportRequests => tr('noSupportRequests');

  /// Reviews
  static String get noReviewsYet => tr('noReviewsYet');
  static String get reviews => tr('reviews');
  static String get patientReviews => tr('patientReviews');
  static String get rating => tr('rating');
  static String get averageRating => tr('averageRating');
  static String get noComment => tr('noComment');
  static String get reviewedOn => tr('reviewedOn');
  static String get totalReviews => tr('totalReviews');

  /// Overview and filters
  static String get totalAppointments => tr('totalAppointments');
  static String get completedAppointments => tr('completedAppointments');
  static String get upcomingAppointments => tr('upcomingAppointments');
  static String get pendingSupport => tr('pendingSupport');
  static String get supportedSlots => tr('supportedSlots');
  static String get paidSlots => tr('paidSlots');
  static String get addSupportedTime => tr('addSupportedTime');
  static String get supportedTimeAdded => tr('supportedTimeAdded');
  static String get supportedTimeRemoved => tr('supportedTimeRemoved');
  static String get filterAll => tr('filterAll');
  static String get filterUpcoming => tr('filterUpcoming');
  static String get filterCompleted => tr('filterCompleted');
  static String get filterCancelled => tr('filterCancelled');
  static String get filterSupported => tr('filterSupported');
  static String get filterPast => tr('filterPast');
  static String get noAppointmentsToShow => tr('noAppointmentsToShow');
  static String get searchPatient => tr('searchPatient');

  /// Shell
  static String get language => tr('language');
  static String get logout => tr('logout');
  static String get doctorCode => tr('doctorCode');
  static String get doctorPhone => tr('doctorPhone');
  static String get viewAll => tr('viewAll');
  static String get actions => tr('actions');
  static String get edit => tr('edit');
  static String get view => tr('view');
  static String get delete => tr('delete');
  static String get welcomeDoctor => tr('welcomeDoctor');
  static String get appointmentUpdated => tr('appointmentUpdated');
  static String get comingSoon => tr('comingSoon');
  static String get supportBalance => tr('supportBalance');
  static String get allocatedHours => tr('allocatedHours');
  static String get usedHours => tr('usedHours');
  static String get remainingHours => tr('remainingHours');
  static String get noSupportAllocation => tr('noSupportAllocation');
  static String get byDoctor => tr('byDoctor');
  static String get medicines => tr('medicines');

  /// Support funding details
  static String get supportFund => tr('supportFund');
  static String get sponsor => tr('sponsor');
  static String get allocatedAmount => tr('allocatedAmount');
  static String get usedAmount => tr('usedAmount');
  static String get remainingAmount => tr('remainingAmount');
  static String get supportSlotsLimitReached => tr('supportSlotsLimitReached');
  static String get noFundInfo => tr('noFundInfo');
  static String get currency => tr('currency');
  static String get supportRequestDetails => tr('supportRequestDetails');
  static String get refresh => tr('refresh');
  static String get supportHours => tr('supportHours');
  static String get viewDetails => tr('viewDetails');
  static String get copyLink => tr('copyLink');
  static String get typeMessage => tr('typeMessage');
  static String get noMessagesYet => tr('noMessagesYet');
  static String get chatSubtitle => tr('chatSubtitle');
  static String get chatIdMissing => tr('chatIdMissing');
  static String get messageTooLong => tr('messageTooLong');
  static String get proofPreview => tr('proofPreview');
  static String get linkCopied => tr('linkCopied');
  static String get proofLoadError => tr('proofLoadError');
}
