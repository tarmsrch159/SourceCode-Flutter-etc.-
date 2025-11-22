/// Generated file. Do not edit.
///
/// Original: assets/i18n
/// To regenerate, run: `dart run slang`
///
/// Locales: 6
/// Strings: 1164 (194 per locale)
///
/// Built on 2024-02-17 at 03:47 UTC

// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:flutter/widgets.dart';
import 'package:slang/builder/model/node.dart';
import 'package:slang_flutter/slang_flutter.dart';
export 'package:slang_flutter/slang_flutter.dart';

const AppLocale _baseLocale = AppLocale.en;

/// Supported locales, see extension methods below.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.en) // set locale
/// - Locale locale = AppLocale.en.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.en) // locale check
enum AppLocale with BaseAppLocale<AppLocale, Translations> {
	en(languageCode: 'en', build: Translations.build),
	cb(languageCode: 'cb', build: _StringsCb.build),
	lo(languageCode: 'lo', build: _StringsLo.build),
	mm(languageCode: 'mm', build: _StringsMm.build),
	th(languageCode: 'th', build: _StringsTh.build),
	vn(languageCode: 'vn', build: _StringsVn.build);

	const AppLocale({required this.languageCode, this.scriptCode, this.countryCode, required this.build}); // ignore: unused_element

	@override final String languageCode;
	@override final String? scriptCode;
	@override final String? countryCode;
	@override final TranslationBuilder<AppLocale, Translations> build;

	/// Gets current instance managed by [LocaleSettings].
	Translations get translations => LocaleSettings.instance.translationMap[this]!;
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of t).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = t.someKey.anotherKey;
/// String b = t['someKey.anotherKey']; // Only for edge cases!
Translations get t => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final t = Translations.of(context); // Get t variable.
/// String a = t.someKey.anotherKey; // Use t variable.
/// String b = t['someKey.anotherKey']; // Only for edge cases!
class TranslationProvider extends BaseTranslationProvider<AppLocale, Translations> {
	TranslationProvider({required super.child}) : super(settings: LocaleSettings.instance);

	static InheritedLocaleData<AppLocale, Translations> of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.t.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
	Translations get t => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings extends BaseFlutterLocaleSettings<AppLocale, Translations> {
	LocaleSettings._() : super(utils: AppLocaleUtils.instance);

	static final instance = LocaleSettings._();

	// static aliases (checkout base methods for documentation)
	static AppLocale get currentLocale => instance.currentLocale;
	static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
	static AppLocale setLocale(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale setLocaleRaw(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRaw(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale useDeviceLocale() => instance.useDeviceLocale();
	@Deprecated('Use [AppLocaleUtils.supportedLocales]') static List<Locale> get supportedLocales => instance.supportedLocales;
	@Deprecated('Use [AppLocaleUtils.supportedLocalesRaw]') static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
	static void setPluralResolver({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolver(
		language: language,
		locale: locale,
		cardinalResolver: cardinalResolver,
		ordinalResolver: ordinalResolver,
	);
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, Translations> {
	AppLocaleUtils._() : super(baseLocale: _baseLocale, locales: AppLocale.values);

	static final instance = AppLocaleUtils._();

	// static aliases (checkout base methods for documentation)
	static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
	static AppLocale parseLocaleParts({required String languageCode, String? scriptCode, String? countryCode}) => instance.parseLocaleParts(languageCode: languageCode, scriptCode: scriptCode, countryCode: countryCode);
	static AppLocale findDeviceLocale() => instance.findDeviceLocale();
	static List<Locale> get supportedLocales => instance.supportedLocales;
	static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// translations

// Path: <root>
class Translations implements BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	// Translations
	String get loginToYourAccount => 'Login to your Account';
	String get username => 'Username';
	String get password => 'Password';
	String get login => 'Login';
	String get home => 'Home';
	String get leaveOnline => 'Leave Online';
	String get forgotAttendance => 'Forgot Attendance';
	String get travelAllowance => 'Travel / Allowance';
	String get epaySlip => 'E-Pay Slip';
	String get attendance => 'Attendance';
	String get role => 'Role';
	String get pms => 'PMS';
	String get performance => 'Performance';
	String get taskList => 'TaskList';
	String get viewAll => 'ViewAll';
	String get todo => 'TODO';
	String get doing => 'DOING';
	String get done => 'DONE';
	String get personal => 'Personal';
	String get personalInfo => 'Personal Info';
	String get roleAndResponsible => 'Role and Responsible';
	String get attendanceSummary => 'Attendance Summary';
	String get potential => 'Potential';
	String get nineBox => '9 Box';
	String get workingDetail => 'WorkingDetail';
	String get actualAbsentDay => 'Actual Absent Day';
	String get actualLeaveDay => 'Actual Leave Day';
	String get actualLateDay => 'Actual Late Day';
	String get actualWorkingDay => 'Actual Working Day';
	String get totalWorkingDay => 'Total Working Day';
	String get kpiType => 'KPIs Type';
	String get kpiAssessmentProportion => 'KPIs Assessment Proportion';
	String get competencyType => 'Competency Type';
	String get competencyList => 'Competency List';
	String get performanceAndPotential => 'Performance &  Potential';
	String get humanResource => 'Human Resource';
	String get timeAttendance => 'Time Attendance';
	String get leaveOnlineList => 'Leave Online List';
	String get to => 'to';
	String get remark => 'Remark';
	String get filter => 'Filter';
	String get createDate => 'Create Date';
	String get status => 'Status';
	String get leaveType => 'Leave Type';
	String get leaveDetail => 'Leave Detail';
	String get dateTime => 'DateTime';
	String get viewLeaveRemain => 'View Leave Remain';
	String get shiftName => 'Shift Name';
	String get leaveFormat => 'Leave Format';
	String get startTimeAndEndTime => 'Start Time/End Time';
	String get hour => 'Hour';
	String get minute => 'minutes';
	String get timeHour => 'Time (Hour)';
	String get totalTimeDay => 'Total Time (Day)';
	String get attachFIle => 'Attach FIle';
	String get submit => 'Submit';
	String get annualleave => 'Annual leave';
	String get leaveOverview => 'Leave Overview';
	String get month => 'Month';
	String get requestDate => 'Request Date';
	String get leaveDate => 'Leave Date';
	String get approval => 'Approval';
	String get monthPeriod => 'Month Period';
	String get actual => 'Actual';
	String get working => 'Working';
	String get day => 'Day';
	String get taskType => 'Task Type';
	String get all => 'All';
	String get leave => 'Leave';
	String get recieveDate => 'Receive Date';
	String get approve => 'Approve';
	String get notApprove => 'Not Approve';
	String get setting => 'Setting';
	String get changeLanguage => 'Change Language';
	String get personalInformation => 'Personal Information';
	String get picture => 'Picture';
	String get position => 'Position';
	String get bod => 'BOD';
	String get division => 'Division';
	String get department => 'Department';
	String get function => 'Function';
	String get subFunction => 'Sub Function';
	String get jobLevel => 'JobLevel';
	String get serviceYear => 'Service Year (Y:M:D)';
	String get menuHome => 'Home';
	String get menuPersonal => 'Personal';
	String get menuHr => 'HR';
	String get menuEFrom => 'E-Form';
	String get menuTask => 'Task';
	String get potentialAndPerformance => 'Potential & Performance';
	String get approveTask => 'Approve Task';
	String get dataNotFound => 'Data not found';
	String get loginSuccessful => 'Login successful';
	String get invalidLogin => 'Invalid login';
	String get usernameAndPasswordWereNotEntered => 'Username and password were not entered';
	String get loadingData => 'Loading data';
	String get submittingApproval => 'Submitting approval';
	String get wantToSubmitSpproval => 'Want to submit approval?';
	String get confirm => 'Confirm';
	String get cancel => 'Cancel';
	String get addAnAttachment => 'Add an attachment';
	String get addAnAttachmentDocument => 'Add an attachment document';
	String get addAnAttachmentPicture => 'Add an attachment picture';
	String get alreadyApproved => 'Already approved';
	String get notApproved => 'Not approved';
	String get approvedOrNot => 'Approved or not?';
	String get failedToSendApproval => 'Failed to send approval';
	String get approvalHasBeenSent => 'Approval has been sent';
	String get theFileSizeIsTooLarge => 'The file size is too large';
	String get downloadDocument => 'Download document';
	String get iAgreeToTheConditions => 'I agree to the conditions';
	String get chooseUpload => 'Choose Upload';
	String get takePhoto => 'Take Photo';
	String get document => 'Document';
	String get gallery => 'Gallery';
	String get createPINcode => 'Create PIN code';
	String get enterPINCode => 'Please enter your pin code ';
	String get confirmPINCode => 'Confirm PIN code';
	String get pINCodeNotMatchPleaseTryAgain => 'PIN code not match. Please try again';
	String get doYouIntendToUseThisPINCode => 'Do you intend to use this PIN code?';
	String get employeeDetails => 'Employee Details';
	String get back => 'Back';
	String get pleaseFillInYourInformationCorrectly => 'Please fill in your information correctly';
	String get incorrectInformation => 'Incorrect information';
	String get employeeId => 'Employee Code';
	String get enterEmployeeID => 'Enter Employee Code';
	String get workStartDate => 'Work start date';
	String get iDCardNumber => 'ID card number';
	String get enterIDCardNumber => 'Enter ID card number';
	String get dayMonthYear => 'Birthday';
	String get iDcard => 'ID Card';
	String get birthday => 'Birthday';
	String get oTPConfirm => 'OTP Confirm';
	String get pleaseEnterYourVerificationCode => 'The OTP code has been sent to';
	String get pleaseEnterTheInternalCode => 'Your OTP code is valid for';
	String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'Time expired. Please get a new code';
	String get youDidNotReceiveAnOTPcode => 'Didnt receive OTP code?';
	String get resendOTP => 'Re-send OTP';
	String get pINCode => 'PIN code';
	String get pinCodeIncorrectPleaseTryAgain => 'PIN code is incorrect. Please try again';
	String get changePincode => 'Change PIN code';
	String get changePassword => 'Change Password';
	String get enterCurrentPINCODE => 'Current PIN code';
	String get enterNewPINCODE => 'New PIN code';
	String get enterTheNewPINCODEAgain => 'Confirm new PIN code';
	String get notification => 'Notification';
	String get usernameNotFound => 'Username not found';
	String get employeeCode => 'Employee Code';
	String get idKyc => 'ID Card';
	String get yes => 'Yes';
	String get no => 'No';
	String get doYouHaveToDeleteIt => 'Do you have to delete it?';
	String get workDetail => 'Work Detail';
	String get workingDay => 'Working day';
	String get timeOffWork => 'Time off work';
	String get workingRange => 'Working range';
	String get forgotAttendanceDetail => 'Forgot Attendance Detail';
	String get requestDetail => 'Request Detail';
	String get doYouWantToSaveIt => 'Do you want to save it?';
	String get doYouWantToDisapprove => 'Do you want to disapprove?';
	String get save => 'Save';
	String get writeSignatureToConfirm => 'Write a signature to confirm';
	String get recommend => 'Recommend';
	String get reject => 'Reject';
	String get dateOfDepartureAndReturn => 'Date of departure and return';
	String get numberOfDays => 'Number of days';
	String get allowanceDay => 'Allowance/Day';
	String get days => 'days';
	String get placeToWork => 'Place to work';
	String get baht => 'Baht';
	String get travelExpenseRequestForm => 'Travel expense request form';
	String get successfullyChangedPINCode => 'Successfully changed PIN code';
	String get close => 'Close';
	String get inspection => 'Inspection';
	String get kYCDescription => 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
	String get oTPInvalid => 'OTP invalid';
	String get setPINcode => 'Set PIN code';
	String get anErrorWasFound => 'An error was found';
	String get requestHeader => 'Request Header';
	String get dateTxt => 'Date';
	String get purposeOfTravel => 'Purpose of travel';
	String get listText => 'List';
	String get chooseWorkplace => 'Choose a workplace';
	String get travelExpenseDisbursementList => 'Travel expense disbursement list';
	String get chooseAnotherLocation => 'Choose another location';
	String get departureDate => 'Departure date';
	String get returnDate => 'Return date';
	String get requestList => 'Request List';
	String get submitApprove => 'Submit';
	String get workingPeriod => 'Working period';
	String get chooseWorkingPeriod => 'Choose working period';
	String get doYouWantToSendItBack => 'Do you want to send it back';
	String get doYouWantToSubmitApproval => 'Do you want to submit approval?';
	String get pleaseAddInformation => 'Please add information';
}

// Path: <root>
class _StringsCb extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsCb.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.cb,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <cb>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsCb _root = this; // ignore: unused_field

	// Translations
	@override String get loginToYourAccount => 'Login to your Account';
	@override String get username => 'Username';
	@override String get password => 'Password';
	@override String get login => 'Login';
	@override String get home => 'Home';
	@override String get leaveOnline => 'Leave Online';
	@override String get forgotAttendance => 'Forgot Attendance';
	@override String get travelAllowance => 'Travel / Allowance';
	@override String get epaySlip => 'E-Pay Slip';
	@override String get attendance => 'Attendance';
	@override String get role => 'Role';
	@override String get pms => 'PMS';
	@override String get performance => 'Performance';
	@override String get taskList => 'TaskList';
	@override String get viewAll => 'ViewAll';
	@override String get todo => 'TODO';
	@override String get doing => 'DOING';
	@override String get done => 'DONE';
	@override String get personal => 'Personal';
	@override String get personalInfo => 'Personal Info';
	@override String get roleAndResponsible => 'Role and Responsible';
	@override String get attendanceSummary => 'Attendance Summary';
	@override String get potential => 'Potential';
	@override String get nineBox => '9 Box';
	@override String get workingDetail => 'WorkingDetail';
	@override String get actualAbsentDay => 'Actual Absent Day';
	@override String get actualLeaveDay => 'Actual Leave Day';
	@override String get actualLateDay => 'Actual Late Day';
	@override String get actualWorkingDay => 'Actual Working Day';
	@override String get totalWorkingDay => 'Total Working Day';
	@override String get kpiType => 'KPIs Type';
	@override String get kpiAssessmentProportion => 'KPIs Assessment Proportion';
	@override String get competencyType => 'Competency Type';
	@override String get competencyList => 'Competency List';
	@override String get performanceAndPotential => 'Performance &  Potential';
	@override String get humanResource => 'Human Resource';
	@override String get timeAttendance => 'Time Attendance';
	@override String get leaveOnlineList => 'Leave Online List';
	@override String get to => 'to';
	@override String get remark => 'Remark';
	@override String get filter => 'Filter';
	@override String get createDate => 'Create Date';
	@override String get status => 'Status';
	@override String get leaveType => 'Leave Type';
	@override String get leaveDetail => 'Leave Detail';
	@override String get dateTime => 'DateTime';
	@override String get viewLeaveRemain => 'View Leave Remain';
	@override String get shiftName => 'Shift Name';
	@override String get leaveFormat => 'Leave Format';
	@override String get startTimeAndEndTime => 'Start Time/End Time';
	@override String get hour => 'Hour';
	@override String get minute => 'minutes';
	@override String get timeHour => 'Time (Hour)';
	@override String get totalTimeDay => 'Total Time (Day)';
	@override String get attachFIle => 'Attach FIle';
	@override String get submit => 'Submit';
	@override String get annualleave => 'Annual leave';
	@override String get leaveOverview => 'Leave Overview';
	@override String get month => 'Month';
	@override String get requestDate => 'Request Date';
	@override String get leaveDate => 'Leave Date';
	@override String get approval => 'Approval';
	@override String get monthPeriod => 'Month Period';
	@override String get actual => 'Actual';
	@override String get working => 'Working';
	@override String get day => 'Day';
	@override String get taskType => 'Task Type';
	@override String get all => 'All';
	@override String get leave => 'Leave';
	@override String get recieveDate => 'Receive Date';
	@override String get approve => 'Approve';
	@override String get notApprove => 'Not Approve';
	@override String get setting => 'Setting';
	@override String get changeLanguage => 'Change Language';
	@override String get personalInformation => 'Personal Information';
	@override String get picture => 'Picture';
	@override String get position => 'Position';
	@override String get bod => 'BOD';
	@override String get division => 'Division';
	@override String get department => 'Department';
	@override String get function => 'Function';
	@override String get subFunction => 'Sub Function';
	@override String get jobLevel => 'JobLevel';
	@override String get serviceYear => 'Service Year (Y:M:D)';
	@override String get menuHome => 'Home';
	@override String get menuPersonal => 'Personal';
	@override String get menuHr => 'HR';
	@override String get menuEFrom => 'E-Form';
	@override String get menuTask => 'Task';
	@override String get potentialAndPerformance => 'Potential & Performance';
	@override String get approveTask => 'Approve Task';
	@override String get dataNotFound => 'Data not found';
	@override String get loginSuccessful => 'Login successful';
	@override String get invalidLogin => 'Invalid login';
	@override String get usernameAndPasswordWereNotEntered => 'Username and password were not entered';
	@override String get loadingData => 'Loading data';
	@override String get submittingApproval => 'Submitting approval';
	@override String get wantToSubmitSpproval => 'Want to submit approval?';
	@override String get confirm => 'Confirm';
	@override String get cancel => 'Cancel';
	@override String get addAnAttachment => 'Add an attachment';
	@override String get addAnAttachmentDocument => 'Add an attachment document';
	@override String get addAnAttachmentPicture => 'Add an attachment picture';
	@override String get alreadyApproved => 'Already approved';
	@override String get notApproved => 'Not approved';
	@override String get approvedOrNot => 'Approved or not?';
	@override String get failedToSendApproval => 'Failed to send approval';
	@override String get approvalHasBeenSent => 'Approval has been sent';
	@override String get theFileSizeIsTooLarge => 'The file size is too large';
	@override String get downloadDocument => 'Download document';
	@override String get iAgreeToTheConditions => 'I agree to the conditions';
	@override String get chooseUpload => 'Choose Upload';
	@override String get takePhoto => 'Take Photo';
	@override String get document => 'Document';
	@override String get gallery => 'Gallery';
	@override String get createPINcode => 'Create PIN code';
	@override String get enterPINCode => 'Please enter your pin code';
	@override String get confirmPINCode => 'Confirm PIN code';
	@override String get pINCodeNotMatchPleaseTryAgain => 'PIN code not match. Please try again';
	@override String get doYouIntendToUseThisPINCode => 'Do you intend to use this PIN code?';
	@override String get employeeDetails => 'Employee Details';
	@override String get back => 'Back';
	@override String get pleaseFillInYourInformationCorrectly => 'Please fill in your information correctly';
	@override String get incorrectInformation => 'Incorrect information';
	@override String get employeeId => 'Employee Code';
	@override String get enterEmployeeID => 'Enter Employee Code';
	@override String get workStartDate => 'Work start date';
	@override String get iDCardNumber => 'ID card number';
	@override String get enterIDCardNumber => 'Enter ID card number';
	@override String get dayMonthYear => 'Birthday';
	@override String get iDcard => 'ID Card';
	@override String get birthday => 'Birthday';
	@override String get oTPConfirm => 'OTP Confirm';
	@override String get pleaseEnterYourVerificationCode => 'The OTP code has been sent to';
	@override String get pleaseEnterTheInternalCode => 'Your OTP code is valid for';
	@override String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'Time expired. Please get a new code';
	@override String get youDidNotReceiveAnOTPcode => 'Didnt receive OTP code?';
	@override String get resendOTP => 'Re-send OTP';
	@override String get pINCode => 'PIN code';
	@override String get pinCodeIncorrectPleaseTryAgain => 'PIN code is incorrect. Please try again';
	@override String get changePincode => 'Change PIN code';
	@override String get changePassword => 'Change Password';
	@override String get enterCurrentPINCODE => 'Current PIN code';
	@override String get enterNewPINCODE => 'New PIN code';
	@override String get enterTheNewPINCODEAgain => 'Confirm new PIN code';
	@override String get notification => 'Notification';
	@override String get usernameNotFound => 'Username not found';
	@override String get employeeCode => 'Employee Code';
	@override String get idKyc => 'ID Card';
	@override String get yes => 'Yes';
	@override String get no => 'No';
	@override String get doYouHaveToDeleteIt => 'Do you have to delete it?';
	@override String get workDetail => 'Work Detail';
	@override String get workingDay => 'Working day';
	@override String get timeOffWork => 'Time off work';
	@override String get workingRange => 'Working range';
	@override String get forgotAttendanceDetail => 'Forgot Attendance Detail';
	@override String get requestDetail => 'Request Detail';
	@override String get doYouWantToSaveIt => 'Do you want to save it?';
	@override String get doYouWantToDisapprove => 'Do you want to disapprove?';
	@override String get save => 'Save';
	@override String get writeSignatureToConfirm => 'Write a signature to confirm';
	@override String get recommend => 'Recommend';
	@override String get reject => 'Reject';
	@override String get dateOfDepartureAndReturn => 'Date of departure and return';
	@override String get numberOfDays => 'Number of days';
	@override String get allowanceDay => 'Allowance/Day';
	@override String get days => 'days';
	@override String get placeToWork => 'Place to work';
	@override String get baht => 'Baht';
	@override String get travelExpenseRequestForm => 'Travel expense request form';
	@override String get successfullyChangedPINCode => 'Successfully changed PIN code';
	@override String get close => 'Close';
	@override String get inspection => 'Inspection';
	@override String get kYCDescription => 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
	@override String get oTPInvalid => 'OTP invalid';
	@override String get setPINcode => 'Set PIN code';
	@override String get anErrorWasFound => 'An error was found';
	@override String get requestHeader => 'Request Header';
	@override String get dateTxt => 'Date';
	@override String get purposeOfTravel => 'Purpose of travel';
	@override String get listText => 'List';
	@override String get chooseWorkplace => 'Choose a workplace';
	@override String get travelExpenseDisbursementList => 'Travel expense disbursement list';
	@override String get chooseAnotherLocation => 'Choose another location';
	@override String get departureDate => 'Departure date';
	@override String get returnDate => 'Return date';
	@override String get requestList => 'Request List';
	@override String get submitApprove => 'Submit';
	@override String get workingPeriod => 'Working period';
	@override String get chooseWorkingPeriod => 'Choose working period';
	@override String get doYouWantToSendItBack => 'Do you want to send it back';
	@override String get doYouWantToSubmitApproval => 'Do you want to submit approval?';
	@override String get pleaseAddInformation => 'Please add information';
}

// Path: <root>
class _StringsLo extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsLo.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.lo,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <lo>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsLo _root = this; // ignore: unused_field

	// Translations
	@override String get loginToYourAccount => 'ເຂົ້າ​ສູ່​ລະ​ບົບ​';
	@override String get username => 'ຊື່ຜູ້ໃຊ້';
	@override String get password => 'ລະຫັດຜ່ານ';
	@override String get login => 'ເຂົ້າ​ສູ່​ລະ​ບົບ';
	@override String get home => 'ຫນ້າທໍາອິດ';
	@override String get leaveOnline => 'ອອກຈາກລະບົບ';
	@override String get forgotAttendance => 'ລືມຮູດບັດ';
	@override String get travelAllowance => 'ການເດີນທາງ/ເງິນອຸດໜູນ';
	@override String get epaySlip => 'ໃບປະກາດເງິນເດືອນ';
	@override String get attendance => 'ເວລາເຮັດວຽກ';
	@override String get role => 'ວຽກງານທີ່ຮັບຜິດຊອບ';
	@override String get pms => 'ຜົນການປະເມີນຜົນ';
	@override String get performance => 'ປະສິດທິພາບ';
	@override String get taskList => 'ວຽກທີ່ຕ້ອງເຮັດ';
	@override String get viewAll => 'ເບິ່ງ​ທັງ​ຫມົດ';
	@override String get todo => 'TODO';
	@override String get doing => 'DOING';
	@override String get done => 'DONE';
	@override String get personal => 'ລູກ​ຈ້າງ';
	@override String get personalInfo => 'ຂໍ້ມູນພະນັກງານ';
	@override String get roleAndResponsible => 'ຄວາມຮັບຜິດຊອບ';
	@override String get attendanceSummary => 'ສະຫຼຸບມື້ເຮັດວຽກ';
	@override String get potential => 'ຄວາມອາດສາມາດ';
	@override String get nineBox => '9 Box';
	@override String get workingDetail => 'ລາຍລະອຽດການເຂົ້າຮ່ວມ';
	@override String get actualAbsentDay => 'ຈຳນວນມື້ທີ່ຂາດວຽກ';
	@override String get actualLeaveDay => 'ຈຳນວນມື້ອອກ';
	@override String get actualLateDay => 'ຈຳນວນມື້ຊ້າ';
	@override String get actualWorkingDay => 'ຈໍານວນມື້ເຮັດວຽກຕົວຈິງ';
	@override String get totalWorkingDay => 'ຈໍານວນມື້ທີ່ຈະເຮັດວຽກ';
	@override String get kpiType => 'ປະເພດເມຕຣິກ';
	@override String get kpiAssessmentProportion => 'ອັດຕາສ່ວນຂອງຕົວຊີ້ວັດການປະເມີນຜົນ';
	@override String get competencyType => 'ປະເພດການປະຕິບັດ';
	@override String get competencyList => 'ລາຍການປະສິດທິພາບ';
	@override String get performanceAndPotential => 'ປະສິດທິພາບ & ປະສິດທິພາບ';
	@override String get humanResource => 'ພະແນກຊັບພະຍາກອນມະນຸດ';
	@override String get timeAttendance => 'ສະແຕມເວລາ';
	@override String get leaveOnlineList => 'ອອກຈາກລາຍການ';
	@override String get to => 'ກັບ';
	@override String get remark => 'ຫມາຍ​ເຫດ​';
	@override String get filter => 'ການກັ່ນຕອງ';
	@override String get createDate => 'ວັນທີສ້າງ';
	@override String get status => 'ສະຖານະ';
	@override String get leaveType => 'ອອກຈາກປະເພດ';
	@override String get leaveDetail => 'ອອກຈາກລາຍລະອຽດ';
	@override String get dateTime => 'ວັນທີແລະເວລາ';
	@override String get viewLeaveRemain => 'ເບິ່ງວັນອອກເດີນທາງທີ່ຍັງເຫຼືອທັງໝົດ';
	@override String get shiftName => 'ປ່ຽນວຽກ';
	@override String get leaveFormat => 'ອອກຈາກສະຖານະ';
	@override String get startTimeAndEndTime => 'ເວລາເລີ່ມຕົ້ນສົດ/ເວລາສິ້ນສຸດ';
	@override String get hour => 'ສັງເກດເບິ່ງ.';
	@override String get minute => 'minutes';
	@override String get timeHour => 'ເວລາ (ຊົ່ວໂມງ)';
	@override String get totalTimeDay => 'ເວລາທັງໝົດ (ມື້)';
	@override String get attachFIle => 'ແນບໄຟລ໌';
	@override String get submit => 'ສົ່ງການອະນຸມັດ';
	@override String get annualleave => 'ພັກຜ່ອນປະຈຳປີ';
	@override String get leaveOverview => 'ອອກຈາກພາບລວມ';
	@override String get month => 'ເດືອນ';
	@override String get requestDate => 'ວັນທີຮ້ອງຂໍ';
	@override String get leaveDate => 'ອອກວັນທີ';
	@override String get approval => 'ຜູ້ອະນຸມັດ';
	@override String get monthPeriod => 'ໃນລະຫວ່າງເດືອນ';
	@override String get actual => 'ຈໍານວນຄົນທີ່ເຮັດວຽກຕົວຈິງ';
	@override String get working => 'ຈໍານວນການເຮັດວຽກ';
	@override String get day => 'ມື້';
	@override String get taskType => 'ປະເພດຂອງການເຮັດວຽກ';
	@override String get all => 'ທັງໝົດ';
	@override String get leave => 'ຝາກຈົດໝາຍ';
	@override String get recieveDate => 'ວັນທີຮັບວຽກ';
	@override String get approve => 'ອະນຸມັດ';
	@override String get notApprove => 'ບໍ່ໄດ້ຮັບການອະນຸມັດ';
	@override String get setting => 'ຕັ້ງ​ຄ່າ';
	@override String get changeLanguage => 'ປ່ຽນ​ພາ​ສາ';
	@override String get personalInformation => 'ຂໍ້​ມູນ​ສ່ວນ​ຕົວ';
	@override String get picture => 'ຮູບ';
	@override String get position => 'ຕໍາແໜ່ງວຽກ';
	@override String get bod => 'ຜູ້ບໍລິຫານ';
	@override String get division => 'ພະແນກ';
	@override String get department => 'ຝ້າຍ';
	@override String get function => 'ພະແນກ';
	@override String get subFunction => 'ພັນທະມິດ';
	@override String get jobLevel => 'ລະດັບພະນັກງານ';
	@override String get serviceYear => 'ປີຮັບໃຊ້ (ປີ: ເດືອນ: ມື້)';
	@override String get menuHome => 'Home';
	@override String get menuPersonal => 'Personal';
	@override String get menuHr => 'HR';
	@override String get menuEFrom => 'E-Form';
	@override String get menuTask => 'Task';
	@override String get potentialAndPerformance => 'ປະສິດທິພາບ & ປະສິດທິພາບ';
	@override String get approveTask => 'ອະນຸມັດໜ້າວຽກ';
	@override String get dataNotFound => 'Data not found';
	@override String get loginSuccessful => 'Login successful';
	@override String get invalidLogin => 'Invalid login';
	@override String get usernameAndPasswordWereNotEntered => 'Username and password were not entered';
	@override String get loadingData => 'Loading data';
	@override String get submittingApproval => 'Submitting approval';
	@override String get wantToSubmitSpproval => 'Want to submit approval?';
	@override String get confirm => 'Confirm';
	@override String get cancel => 'Cancel';
	@override String get addAnAttachment => 'Add an attachment';
	@override String get addAnAttachmentDocument => 'Add an attachment document';
	@override String get addAnAttachmentPicture => 'Add an attachment picture';
	@override String get alreadyApproved => 'Already approved';
	@override String get notApproved => 'Not approved';
	@override String get approvedOrNot => 'Approved or not?';
	@override String get failedToSendApproval => 'Failed to send approval';
	@override String get approvalHasBeenSent => 'Approval has been sent';
	@override String get theFileSizeIsTooLarge => 'The file size is too large';
	@override String get downloadDocument => 'Download document';
	@override String get iAgreeToTheConditions => 'I agree to the conditions';
	@override String get chooseUpload => 'Choose Upload';
	@override String get takePhoto => 'Take Photo';
	@override String get document => 'Document';
	@override String get gallery => 'Gallery';
	@override String get createPINcode => 'Create PIN code';
	@override String get enterPINCode => 'Please enter your pin code';
	@override String get confirmPINCode => 'Confirm PIN code';
	@override String get pINCodeNotMatchPleaseTryAgain => 'PIN code not match. Please try again';
	@override String get doYouIntendToUseThisPINCode => 'Do you intend to use this PIN code?';
	@override String get employeeDetails => 'Employee Details';
	@override String get back => 'Back';
	@override String get pleaseFillInYourInformationCorrectly => 'Please fill in your information correctly';
	@override String get incorrectInformation => 'Incorrect information';
	@override String get employeeId => 'Employee Code';
	@override String get enterEmployeeID => 'Enter Employee Code';
	@override String get workStartDate => 'Work start date';
	@override String get iDCardNumber => 'ID card number';
	@override String get enterIDCardNumber => 'Enter ID card number';
	@override String get dayMonthYear => 'Birthday';
	@override String get iDcard => 'ID Card';
	@override String get birthday => 'Birthday';
	@override String get oTPConfirm => 'OTP Confirm';
	@override String get pleaseEnterYourVerificationCode => 'The OTP code has been sent to';
	@override String get pleaseEnterTheInternalCode => 'Your OTP code is valid for';
	@override String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'Time expired. Please get a new code';
	@override String get youDidNotReceiveAnOTPcode => 'Didnt receive OTP code?';
	@override String get resendOTP => 'Re-send OTP';
	@override String get pINCode => 'PIN code';
	@override String get pinCodeIncorrectPleaseTryAgain => 'PIN code is incorrect. Please try again';
	@override String get changePincode => 'Change PIN code';
	@override String get changePassword => 'Change Password';
	@override String get enterCurrentPINCODE => 'Current PIN code';
	@override String get enterNewPINCODE => 'New PIN code';
	@override String get enterTheNewPINCODEAgain => 'Confirm new PIN code';
	@override String get notification => 'Notification';
	@override String get usernameNotFound => 'Username not found';
	@override String get employeeCode => 'Employee Code';
	@override String get idKyc => 'ID Card';
	@override String get yes => 'Yes';
	@override String get no => 'No';
	@override String get doYouHaveToDeleteIt => 'Do you have to delete it?';
	@override String get workDetail => 'Work Detail';
	@override String get workingDay => 'Working day';
	@override String get timeOffWork => 'Time off work';
	@override String get workingRange => 'Working range';
	@override String get forgotAttendanceDetail => 'Forgot Attendance Detail';
	@override String get requestDetail => 'Request Detail';
	@override String get doYouWantToSaveIt => 'Do you want to save it?';
	@override String get doYouWantToDisapprove => 'Do you want to disapprove?';
	@override String get save => 'Save';
	@override String get writeSignatureToConfirm => 'Write a signature to confirm';
	@override String get recommend => 'Recommend';
	@override String get reject => 'Reject';
	@override String get dateOfDepartureAndReturn => 'Date of departure and return';
	@override String get numberOfDays => 'Number of days';
	@override String get allowanceDay => 'Allowance/Day';
	@override String get days => 'days';
	@override String get placeToWork => 'Place to work';
	@override String get baht => 'Baht';
	@override String get travelExpenseRequestForm => 'Travel expense request form';
	@override String get successfullyChangedPINCode => 'Successfully changed PIN code';
	@override String get close => 'Close';
	@override String get inspection => 'Inspection';
	@override String get kYCDescription => 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
	@override String get oTPInvalid => 'OTP invalid';
	@override String get setPINcode => 'Set PIN code';
	@override String get anErrorWasFound => 'An error was found';
	@override String get requestHeader => 'Request Header';
	@override String get dateTxt => 'Date';
	@override String get purposeOfTravel => 'Purpose of travel';
	@override String get listText => 'List';
	@override String get chooseWorkplace => 'Choose a workplace';
	@override String get travelExpenseDisbursementList => 'Travel expense disbursement list';
	@override String get chooseAnotherLocation => 'Choose another location';
	@override String get departureDate => 'Departure date';
	@override String get returnDate => 'Return date';
	@override String get requestList => 'Request List';
	@override String get submitApprove => 'Submit';
	@override String get workingPeriod => 'Working period';
	@override String get chooseWorkingPeriod => 'Choose working period';
	@override String get doYouWantToSendItBack => 'Do you want to send it back';
	@override String get doYouWantToSubmitApproval => 'Do you want to submit approval?';
	@override String get pleaseAddInformation => 'Please add information';
}

// Path: <root>
class _StringsMm extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsMm.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.mm,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <mm>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsMm _root = this; // ignore: unused_field

	// Translations
	@override String get loginToYourAccount => 'Login to your Account';
	@override String get username => 'Username';
	@override String get password => 'Password';
	@override String get login => 'Login';
	@override String get home => 'Home';
	@override String get leaveOnline => 'Leave Online';
	@override String get forgotAttendance => 'Forgot Attendance';
	@override String get travelAllowance => 'Travel / Allowance';
	@override String get epaySlip => 'E-Pay Slip';
	@override String get attendance => 'Attendance';
	@override String get role => 'Role';
	@override String get pms => 'PMS';
	@override String get performance => 'Performance';
	@override String get taskList => 'TaskList';
	@override String get viewAll => 'ViewAll';
	@override String get todo => 'TODO';
	@override String get doing => 'DOING';
	@override String get done => 'DONE';
	@override String get personal => 'Personal';
	@override String get personalInfo => 'Personal Info';
	@override String get roleAndResponsible => 'Role and Responsible';
	@override String get attendanceSummary => 'Attendance Summary';
	@override String get potential => 'Potential';
	@override String get nineBox => '9 Box';
	@override String get workingDetail => 'WorkingDetail';
	@override String get actualAbsentDay => 'Actual Absent Day';
	@override String get actualLeaveDay => 'Actual Leave Day';
	@override String get actualLateDay => 'Actual Late Day';
	@override String get actualWorkingDay => 'Actual Working Day';
	@override String get totalWorkingDay => 'Total Working Day';
	@override String get kpiType => 'KPIs Type';
	@override String get kpiAssessmentProportion => 'KPIs Assessment Proportion';
	@override String get competencyType => 'Competency Type';
	@override String get competencyList => 'Competency List';
	@override String get performanceAndPotential => 'Performance &  Potential';
	@override String get humanResource => 'Human Resource';
	@override String get timeAttendance => 'Time Attendance';
	@override String get leaveOnlineList => 'Leave Online List';
	@override String get to => 'to';
	@override String get remark => 'Remark';
	@override String get filter => 'Filter';
	@override String get createDate => 'Create Date';
	@override String get status => 'Status';
	@override String get leaveType => 'Leave Type';
	@override String get leaveDetail => 'Leave Detail';
	@override String get dateTime => 'DateTime';
	@override String get viewLeaveRemain => 'View Leave Remain';
	@override String get shiftName => 'Shift Name';
	@override String get leaveFormat => 'Leave Format';
	@override String get startTimeAndEndTime => 'Start Time/End Time';
	@override String get hour => 'Hour';
	@override String get minute => 'minutes';
	@override String get timeHour => 'Time (Hour)';
	@override String get totalTimeDay => 'Total Time (Day)';
	@override String get attachFIle => 'Attach FIle';
	@override String get submit => 'Submit';
	@override String get annualleave => 'Annual leave';
	@override String get leaveOverview => 'Leave Overview';
	@override String get month => 'Month';
	@override String get requestDate => 'Request Date';
	@override String get leaveDate => 'Leave Date';
	@override String get approval => 'Approval';
	@override String get monthPeriod => 'Month Period';
	@override String get actual => 'Actual';
	@override String get working => 'Working';
	@override String get day => 'Day';
	@override String get taskType => 'Task Type';
	@override String get all => 'All';
	@override String get leave => 'Leave';
	@override String get recieveDate => 'Receive Date';
	@override String get approve => 'Approve';
	@override String get notApprove => 'Not Approve';
	@override String get setting => 'Setting';
	@override String get changeLanguage => 'Change Language';
	@override String get personalInformation => 'Personal Information';
	@override String get picture => 'Picture';
	@override String get position => 'Position';
	@override String get bod => 'BOD';
	@override String get division => 'Division';
	@override String get department => 'Department';
	@override String get function => 'Function';
	@override String get subFunction => 'Sub Function';
	@override String get jobLevel => 'JobLevel';
	@override String get serviceYear => 'Service Year (Y:M:D)';
	@override String get menuHome => 'Home';
	@override String get menuPersonal => 'Personal';
	@override String get menuHr => 'HR';
	@override String get menuEFrom => 'E-Form';
	@override String get menuTask => 'Task';
	@override String get potentialAndPerformance => 'Potential & Performance';
	@override String get approveTask => 'Approve Task';
	@override String get dataNotFound => 'Data not found';
	@override String get loginSuccessful => 'Login successful';
	@override String get invalidLogin => 'Invalid login';
	@override String get usernameAndPasswordWereNotEntered => 'Username and password were not entered';
	@override String get loadingData => 'Loading data';
	@override String get submittingApproval => 'Submitting approval';
	@override String get wantToSubmitSpproval => 'Want to submit approval?';
	@override String get confirm => 'Confirm';
	@override String get cancel => 'Cancel';
	@override String get addAnAttachment => 'Add an attachment';
	@override String get addAnAttachmentDocument => 'Add an attachment document';
	@override String get addAnAttachmentPicture => 'Add an attachment picture';
	@override String get alreadyApproved => 'Already approved';
	@override String get notApproved => 'Not approved';
	@override String get approvedOrNot => 'Approved or not?';
	@override String get failedToSendApproval => 'Failed to send approval';
	@override String get approvalHasBeenSent => 'Approval has been sent';
	@override String get theFileSizeIsTooLarge => 'The file size is too large';
	@override String get downloadDocument => 'Download document';
	@override String get iAgreeToTheConditions => 'I agree to the conditions';
	@override String get chooseUpload => 'Choose Upload';
	@override String get takePhoto => 'Take Photo';
	@override String get document => 'Document';
	@override String get gallery => 'Gallery';
	@override String get createPINcode => 'Create PIN code';
	@override String get enterPINCode => 'Please enter your pin code';
	@override String get confirmPINCode => 'Confirm PIN code';
	@override String get pINCodeNotMatchPleaseTryAgain => 'PIN code not match. Please try again';
	@override String get doYouIntendToUseThisPINCode => 'Do you intend to use this PIN code?';
	@override String get employeeDetails => 'Employee Details';
	@override String get back => 'Back';
	@override String get pleaseFillInYourInformationCorrectly => 'Please fill in your information correctly';
	@override String get incorrectInformation => 'Incorrect information';
	@override String get employeeId => 'Employee Code';
	@override String get enterEmployeeID => 'Enter Employee Code';
	@override String get workStartDate => 'Work start date';
	@override String get iDCardNumber => 'ID card number';
	@override String get enterIDCardNumber => 'Enter ID card number';
	@override String get dayMonthYear => 'Birthday';
	@override String get iDcard => 'ID Card';
	@override String get birthday => 'Birthday';
	@override String get oTPConfirm => 'OTP Confirm';
	@override String get pleaseEnterYourVerificationCode => 'The OTP code has been sent to';
	@override String get pleaseEnterTheInternalCode => 'Your OTP code is valid for';
	@override String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'Time expired. Please get a new code';
	@override String get youDidNotReceiveAnOTPcode => 'Didnt receive OTP code?';
	@override String get resendOTP => 'Re-send OTP';
	@override String get pINCode => 'PIN code';
	@override String get pinCodeIncorrectPleaseTryAgain => 'PIN code is incorrect. Please try again';
	@override String get changePincode => 'Change PIN code';
	@override String get changePassword => 'Change Password';
	@override String get enterCurrentPINCODE => 'Current PIN code';
	@override String get enterNewPINCODE => 'New PIN code';
	@override String get enterTheNewPINCODEAgain => 'Confirm new PIN code';
	@override String get notification => 'Notification';
	@override String get usernameNotFound => 'Username not found';
	@override String get employeeCode => 'Employee Code';
	@override String get idKyc => 'ID Card';
	@override String get yes => 'Yes';
	@override String get no => 'No';
	@override String get doYouHaveToDeleteIt => 'Do you have to delete it?';
	@override String get workDetail => 'Work Detail';
	@override String get workingDay => 'Working day';
	@override String get timeOffWork => 'Time off work';
	@override String get workingRange => 'Working range';
	@override String get forgotAttendanceDetail => 'Forgot Attendance Detail';
	@override String get requestDetail => 'Request Detail';
	@override String get doYouWantToSaveIt => 'Do you want to save it?';
	@override String get doYouWantToDisapprove => 'Do you want to disapprove?';
	@override String get save => 'Save';
	@override String get writeSignatureToConfirm => 'Write a signature to confirm';
	@override String get recommend => 'Recommend';
	@override String get reject => 'Reject';
	@override String get dateOfDepartureAndReturn => 'Date of departure and return';
	@override String get numberOfDays => 'Number of days';
	@override String get allowanceDay => 'Allowance/Day';
	@override String get days => 'days';
	@override String get placeToWork => 'Place to work';
	@override String get baht => 'Baht';
	@override String get travelExpenseRequestForm => 'Travel expense request form';
	@override String get successfullyChangedPINCode => 'Successfully changed PIN code';
	@override String get close => 'Close';
	@override String get inspection => 'Inspection';
	@override String get kYCDescription => 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
	@override String get oTPInvalid => 'OTP invalid';
	@override String get setPINcode => 'Set PIN code';
	@override String get anErrorWasFound => 'An error was found';
	@override String get requestHeader => 'Request Header';
	@override String get dateTxt => 'Date';
	@override String get purposeOfTravel => 'Purpose of travel';
	@override String get listText => 'List';
	@override String get chooseWorkplace => 'Choose a workplace';
	@override String get travelExpenseDisbursementList => 'Travel expense disbursement list';
	@override String get chooseAnotherLocation => 'Choose another location';
	@override String get departureDate => 'Departure date';
	@override String get returnDate => 'Return date';
	@override String get requestList => 'Request List';
	@override String get submitApprove => 'Submit';
	@override String get workingPeriod => 'Working period';
	@override String get chooseWorkingPeriod => 'Choose working period';
	@override String get doYouWantToSendItBack => 'Do you want to send it back';
	@override String get doYouWantToSubmitApproval => 'Do you want to submit approval?';
	@override String get pleaseAddInformation => 'Please add information';
}

// Path: <root>
class _StringsTh extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsTh.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.th,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <th>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsTh _root = this; // ignore: unused_field

	// Translations
	@override String get loginToYourAccount => 'ลงชื่อเข้าใช้ระบบ';
	@override String get username => 'ชื่อผู้ใช้';
	@override String get password => 'รหัสผ่าน';
	@override String get login => 'เข้าสู่ระบบ';
	@override String get home => 'หน้าหลัก';
	@override String get leaveOnline => 'ระบบลา';
	@override String get forgotAttendance => 'ใบลืมรูดบัตร';
	@override String get travelAllowance => 'เดินทาง/เบี้ยเลี้ยง';
	@override String get epaySlip => 'สลิปเงินเดือน';
	@override String get attendance => 'เวลาเข้างาน';
	@override String get role => 'งานที่รับผิดชอบ';
	@override String get pms => 'ผลประเมิน';
	@override String get performance => 'ประสิทธิภาพ';
	@override String get taskList => 'งานที่ต้องทำ';
	@override String get viewAll => 'ดูทั้งหมด';
	@override String get todo => 'TODO';
	@override String get doing => 'DOING';
	@override String get done => 'DONE';
	@override String get personal => 'พนักงาน';
	@override String get personalInfo => 'ข้อมูลพนักงาน';
	@override String get roleAndResponsible => 'หน้าที่ความรับผิดชอบ';
	@override String get attendanceSummary => 'สรุปวันทำงาน';
	@override String get potential => 'สมรรถนะ';
	@override String get nineBox => '9 Box';
	@override String get workingDetail => 'รายละเอียดการเข้างาน';
	@override String get actualAbsentDay => 'จำนวนวันที่ขาดงาน';
	@override String get actualLeaveDay => 'จำนวนวันที่ลา';
	@override String get actualLateDay => 'จำนวนวันที่สาย';
	@override String get actualWorkingDay => 'จำนวนวันที่ทำงานจริง';
	@override String get totalWorkingDay => 'จำนวนวันที่ต้องทำงาน';
	@override String get kpiType => 'ประเภทตัวชี้วัด';
	@override String get kpiAssessmentProportion => 'สัดส่วนการประเมินผลตัวชี้วัด';
	@override String get competencyType => 'ประเภทสมรรถนะ';
	@override String get competencyList => 'รายการสมรรถนะ';
	@override String get performanceAndPotential => 'ประสิทธิภาพ &  สมรรถนะ';
	@override String get humanResource => 'ฝ่ายบุคคล';
	@override String get timeAttendance => 'การลงเวลา';
	@override String get leaveOnlineList => 'รายการที่ลา';
	@override String get to => 'ถึง';
	@override String get remark => 'หมายเหตุ';
	@override String get filter => 'ตัวกรอง';
	@override String get createDate => 'วันที่สร้าง';
	@override String get status => 'สถานะ';
	@override String get leaveType => 'ประเภทการลา';
	@override String get leaveDetail => 'รายละเอียดการลา';
	@override String get dateTime => 'วันเวลา';
	@override String get viewLeaveRemain => 'ดูวันลาคงเหลือทั้งหมด';
	@override String get shiftName => 'กะการทำงาน';
	@override String get leaveFormat => 'สถานะการลา';
	@override String get startTimeAndEndTime => 'เวลาเริ่มต้น / เวลาสิ้นสด';
	@override String get hour => 'ช.ม.';
	@override String get minute => 'นาที';
	@override String get timeHour => 'เวลา (ช.ม.)';
	@override String get totalTimeDay => 'เวลารวม (วัน)';
	@override String get attachFIle => 'แนบไฟล์';
	@override String get submit => 'ส่งอนุมัติ';
	@override String get annualleave => 'ลาพักร้อน';
	@override String get leaveOverview => 'ภาพรวมการลา';
	@override String get month => 'เดือน';
	@override String get requestDate => 'วันที่ร้องขอ';
	@override String get leaveDate => 'วันที่ลา';
	@override String get approval => 'ผู้อนุมัติ';
	@override String get monthPeriod => 'ช่วงเดือน';
	@override String get actual => 'จำนวนที่ทำงานจริง';
	@override String get working => 'จำนวนที่ต้องทำงาน';
	@override String get day => 'วัน';
	@override String get taskType => 'ประเภทงาน';
	@override String get all => 'ทั้งหมด';
	@override String get leave => 'ใบลา';
	@override String get recieveDate => 'วันที่รับงาน';
	@override String get approve => 'อนุมัติ';
	@override String get notApprove => 'ไม่อนุมัติ';
	@override String get setting => 'ตั้งค่า';
	@override String get changeLanguage => 'เปลี่ยนภาษา';
	@override String get personalInformation => 'ข้อมูลส่วนตัว';
	@override String get picture => 'รูปภาพ';
	@override String get position => 'ตำแหน่งงาน';
	@override String get bod => 'ผู้บริหาร';
	@override String get division => 'ส่วนงาน';
	@override String get department => 'ฝ่าย';
	@override String get function => 'แผนก';
	@override String get subFunction => 'สังกัด';
	@override String get jobLevel => 'ระดับพนักงาน';
	@override String get serviceYear => 'อายุงาน (ปี:เดือน:วัน)';
	@override String get menuHome => 'Home';
	@override String get menuPersonal => 'Personal';
	@override String get menuHr => 'HR';
	@override String get menuEFrom => 'E-Form';
	@override String get menuTask => 'Task';
	@override String get potentialAndPerformance => 'สมรรถนะ & ประสิทธิภาพ ';
	@override String get approveTask => 'อนุมัติงาน';
	@override String get dataNotFound => 'ไม่พบข้อมูล';
	@override String get loginSuccessful => 'เข้าสู่ระบบสำเร็จ';
	@override String get invalidLogin => 'การเข้าสู่ระบบไม่ถูกต้อง';
	@override String get usernameAndPasswordWereNotEntered => 'ไม่ได้ป้อนชื่อผู้ใช้และรหัสผ่าน';
	@override String get loadingData => 'กำลังโหลดข้อมูล';
	@override String get submittingApproval => 'กำลังส่งการอนุมัติ';
	@override String get wantToSubmitSpproval => 'ต้องการส่งการอนุมัติหรือไม่?';
	@override String get confirm => 'ยืนยัน';
	@override String get cancel => 'ยกเลิก';
	@override String get addAnAttachment => 'เพิ่มไฟล์แนบ';
	@override String get addAnAttachmentDocument => 'เพิ่มไฟล์แนบเอกสาร';
	@override String get addAnAttachmentPicture => 'เพิ่มไฟล์แนบรูปภาพ';
	@override String get alreadyApproved => 'อนุมัติเรียบร้อย';
	@override String get notApproved => 'ไม่อนุมัติ';
	@override String get approvedOrNot => 'ต้องการอนุมัติหรือไม่';
	@override String get failedToSendApproval => 'ส่งอนุมัติไม่สำเร็จ';
	@override String get approvalHasBeenSent => 'ส่งการอนุมัติเรียบร้อยแล้ว';
	@override String get theFileSizeIsTooLarge => 'ขนาดไฟล์ใหญ่เกินไป';
	@override String get downloadDocument => 'ดาวน์โหลดเอกสาร';
	@override String get iAgreeToTheConditions => 'ฉันยินยอมตามเงื่อนไข';
	@override String get chooseUpload => 'เลือกอัปโหลด';
	@override String get takePhoto => 'ถ่ายรูป';
	@override String get document => 'เอกสาร';
	@override String get gallery => 'แกลเลอรี่';
	@override String get createPINcode => 'สร้างรหัสผ่าน';
	@override String get enterPINCode => 'กรุณาใส่รหัสผ่าน';
	@override String get confirmPINCode => 'ยืนยันรหัสผ่าน';
	@override String get pINCodeNotMatchPleaseTryAgain => 'รหัสผ่านไม่ตรงกัน โปรดลองอีกครั้ง';
	@override String get doYouIntendToUseThisPINCode => 'ท่านยืนรหัสผ่านนี้ใช่หรือไม่';
	@override String get employeeDetails => 'รายละเอียดพนักงาน';
	@override String get back => 'กลับไป';
	@override String get pleaseFillInYourInformationCorrectly => 'กรุณากรอกข้อมูลให้ครบถ้วน';
	@override String get incorrectInformation => 'ข้อมูลไม่ถูกต้อง';
	@override String get employeeId => 'รหัสพนักงาน';
	@override String get enterEmployeeID => 'กรอกรหัสพนักงาน';
	@override String get workStartDate => 'วันที่เริ่มทำงาน';
	@override String get iDCardNumber => 'เลขบัตรประชาชน';
	@override String get enterIDCardNumber => 'กรอกเลขบัตรประชาชน';
	@override String get dayMonthYear => 'วันเกิด';
	@override String get iDcard => 'ปชช';
	@override String get birthday => 'วันเกิด';
	@override String get oTPConfirm => 'ยืนยันรหัส OTP';
	@override String get pleaseEnterYourVerificationCode => 'รหัส OTP ถูกส่งไปยังหมายเลข';
	@override String get pleaseEnterTheInternalCode => 'รหัส OTP ของคุณมีอายุ';
	@override String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'หมดเวลาที่กำหนด โปรดรับรหัสใหม่';
	@override String get youDidNotReceiveAnOTPcode => 'ไม่ได้รับรหัส OTP?';
	@override String get resendOTP => 'ขอรหัส OTP ใหม่';
	@override String get pINCode => 'รหัสผ่าน';
	@override String get pinCodeIncorrectPleaseTryAgain => 'รหัสผ่านไม่ถูกต้อง กรุณาลองใหม่';
	@override String get changePincode => 'เปลี่ยนรหัสผ่าน';
	@override String get changePassword => 'เปลี่ยนรหัสผ่าน';
	@override String get enterCurrentPINCODE => 'ใส่รหัสผ่านปัจจุบัน';
	@override String get enterNewPINCODE => 'ใส่รหัสผ่านใหม่';
	@override String get enterTheNewPINCODEAgain => 'ใส่รหัสผ่านใหม่อีกครั้ง';
	@override String get notification => 'การแจ้งเตือน';
	@override String get usernameNotFound => 'ข้อมูลไม่ถูกต้อง';
	@override String get employeeCode => 'รหัสพนักงาน';
	@override String get idKyc => 'ปชช';
	@override String get yes => 'ใช่';
	@override String get no => 'ไม่ใช่';
	@override String get doYouHaveToDeleteIt => 'คุณต้องการลบหรือไม่';
	@override String get workDetail => 'รายละเอียดงาน';
	@override String get workingDay => 'วันที่ทำงาน';
	@override String get timeOffWork => 'เวลาออกงาน';
	@override String get workingRange => 'ช่วงการทำงาน';
	@override String get forgotAttendanceDetail => 'รายละเอียดใบลืมรูดบัตร';
	@override String get requestDetail => 'ขอรายละเอียด';
	@override String get doYouWantToSaveIt => 'คุณต้องการบันทึกหรือไม่';
	@override String get doYouWantToDisapprove => 'คุณต้องการไม่อนุมัติหรือไม่';
	@override String get save => 'บันทึก';
	@override String get writeSignatureToConfirm => 'เขียนลายเซ็นเพื่อยืนยัน';
	@override String get recommend => 'แนะนำ';
	@override String get reject => 'ส่งกลับ';
	@override String get dateOfDepartureAndReturn => 'วันที่ไปและกลับ';
	@override String get numberOfDays => 'จำนวนวัน';
	@override String get allowanceDay => 'ค่าเบี้ยเลี้ยง/วัน';
	@override String get days => 'วัน';
	@override String get placeToWork => 'สถานที่ไปทำงาน';
	@override String get baht => 'บาท';
	@override String get travelExpenseRequestForm => 'ใบเบิกค่าเดินทาง';
	@override String get successfullyChangedPINCode => 'เปลี่ยน PIN code สำเร็จ';
	@override String get close => 'ปิด';
	@override String get inspection => 'การตรวจสอบ';
	@override String get kYCDescription => 'กรุณากรอกข้อมูลของท่านให้ครบถ้วนและถูกต้องตามข้อมูลจริงเนื่องจากระบบจะนำข้อมูลในส่วนนี้ใช้ในการยืนยันตัวบุคคลของท่านสำหรับเข้าใช้งานในระบบ';
	@override String get oTPInvalid => 'OTP ไม่ถูกต้อง';
	@override String get setPINcode => 'ตั้งค่ารหัสผ่าน';
	@override String get anErrorWasFound => 'พบข้อผิดพลาด';
	@override String get requestHeader => 'คำร้องขอ';
	@override String get dateTxt => 'วันที่';
	@override String get purposeOfTravel => 'วัตถุประสงค์ในการเดินทาง';
	@override String get listText => 'รายการ';
	@override String get chooseWorkplace => 'เลือกสถานที่ทำงาน';
	@override String get travelExpenseDisbursementList => 'รายการเบิกค่าเดินทาง';
	@override String get chooseAnotherLocation => 'ระบุสถานที่กรณีเป็นเลือกอื่นๆ';
	@override String get departureDate => 'วันที่ไป';
	@override String get returnDate => 'วันที่กลับ';
	@override String get requestList => 'รายการร้องขอ';
	@override String get submitApprove => 'ยืนยัน';
	@override String get workingPeriod => 'ระยะเวลาการทำงาน';
	@override String get chooseWorkingPeriod => 'เลือกช่วงเวลาการทำงาน';
	@override String get doYouWantToSendItBack => 'คุณต้องการส่งกลับหรือไม่';
	@override String get doYouWantToSubmitApproval => 'คุณต้องการส่งอนุมัติหรือไม่';
	@override String get pleaseAddInformation => 'กรุณาเพิ่มข้อมูล';
}

// Path: <root>
class _StringsVn extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsVn.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.vn,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <vn>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsVn _root = this; // ignore: unused_field

	// Translations
	@override String get loginToYourAccount => 'Login to your Account';
	@override String get username => 'Username';
	@override String get password => 'Password';
	@override String get login => 'Login';
	@override String get home => 'Home';
	@override String get leaveOnline => 'Leave Online';
	@override String get forgotAttendance => 'Forgot Attendance';
	@override String get travelAllowance => 'Travel / Allowance';
	@override String get epaySlip => 'E-Pay Slip';
	@override String get attendance => 'Attendance';
	@override String get role => 'Role';
	@override String get pms => 'PMS';
	@override String get performance => 'Performance';
	@override String get taskList => 'TaskList';
	@override String get viewAll => 'ViewAll';
	@override String get todo => 'TODO';
	@override String get doing => 'DOING';
	@override String get done => 'DONE';
	@override String get personal => 'Personal';
	@override String get personalInfo => 'Personal Info';
	@override String get roleAndResponsible => 'Role and Responsible';
	@override String get attendanceSummary => 'Attendance Summary';
	@override String get potential => 'Potential';
	@override String get nineBox => '9 Box';
	@override String get workingDetail => 'WorkingDetail';
	@override String get actualAbsentDay => 'Actual Absent Day';
	@override String get actualLeaveDay => 'Actual Leave Day';
	@override String get actualLateDay => 'Actual Late Day';
	@override String get actualWorkingDay => 'Actual Working Day';
	@override String get totalWorkingDay => 'Total Working Day';
	@override String get kpiType => 'KPIs Type';
	@override String get kpiAssessmentProportion => 'KPIs Assessment Proportion';
	@override String get competencyType => 'Competency Type';
	@override String get competencyList => 'Competency List';
	@override String get performanceAndPotential => 'Performance &  Potential';
	@override String get humanResource => 'Human Resource';
	@override String get timeAttendance => 'Time Attendance';
	@override String get leaveOnlineList => 'Leave Online List';
	@override String get to => 'to';
	@override String get remark => 'Remark';
	@override String get filter => 'Filter';
	@override String get createDate => 'Create Date';
	@override String get status => 'Status';
	@override String get leaveType => 'Leave Type';
	@override String get leaveDetail => 'Leave Detail';
	@override String get dateTime => 'DateTime';
	@override String get viewLeaveRemain => 'View Leave Remain';
	@override String get shiftName => 'Shift Name';
	@override String get leaveFormat => 'Leave Format';
	@override String get startTimeAndEndTime => 'Start Time/End Time';
	@override String get hour => 'Hour';
	@override String get minute => 'minutes';
	@override String get timeHour => 'Time (Hour)';
	@override String get totalTimeDay => 'Total Time (Day)';
	@override String get attachFIle => 'Attach FIle';
	@override String get submit => 'Submit';
	@override String get annualleave => 'Annual leave';
	@override String get leaveOverview => 'Leave Overview';
	@override String get month => 'Month';
	@override String get requestDate => 'Request Date';
	@override String get leaveDate => 'Leave Date';
	@override String get approval => 'Approval';
	@override String get monthPeriod => 'Month Period';
	@override String get actual => 'Actual';
	@override String get working => 'Working';
	@override String get day => 'Day';
	@override String get taskType => 'Task Type';
	@override String get all => 'All';
	@override String get leave => 'Leave';
	@override String get recieveDate => 'Receive Date';
	@override String get approve => 'Approve';
	@override String get notApprove => 'Not Approve';
	@override String get setting => 'Setting';
	@override String get changeLanguage => 'Change Language';
	@override String get personalInformation => 'Personal Information';
	@override String get picture => 'Picture';
	@override String get position => 'Position';
	@override String get bod => 'BOD';
	@override String get division => 'Division';
	@override String get department => 'Department';
	@override String get function => 'Function';
	@override String get subFunction => 'Sub Function';
	@override String get jobLevel => 'JobLevel';
	@override String get serviceYear => 'Service Year (Y:M:D)';
	@override String get menuHome => 'Home';
	@override String get menuPersonal => 'Personal';
	@override String get menuHr => 'HR';
	@override String get menuEFrom => 'E-Form';
	@override String get menuTask => 'Task';
	@override String get potentialAndPerformance => 'Potential & Performance';
	@override String get approveTask => 'Approve Task';
	@override String get dataNotFound => 'Data not found';
	@override String get loginSuccessful => 'Login successful';
	@override String get invalidLogin => 'Invalid login';
	@override String get usernameAndPasswordWereNotEntered => 'Username and password were not entered';
	@override String get loadingData => 'Loading data';
	@override String get submittingApproval => 'Submitting approval';
	@override String get wantToSubmitSpproval => 'Want to submit approval?';
	@override String get confirm => 'Confirm';
	@override String get cancel => 'Cancel';
	@override String get addAnAttachment => 'Add an attachment';
	@override String get addAnAttachmentDocument => 'Add an attachment document';
	@override String get addAnAttachmentPicture => 'Add an attachment picture';
	@override String get alreadyApproved => 'Already approved';
	@override String get notApproved => 'Not approved';
	@override String get approvedOrNot => 'Approved or not?';
	@override String get failedToSendApproval => 'Failed to send approval';
	@override String get approvalHasBeenSent => 'Approval has been sent';
	@override String get theFileSizeIsTooLarge => 'The file size is too large';
	@override String get downloadDocument => 'Download document';
	@override String get iAgreeToTheConditions => 'I agree to the conditions';
	@override String get chooseUpload => 'Choose Upload';
	@override String get takePhoto => 'Take Photo';
	@override String get document => 'Document';
	@override String get gallery => 'Gallery';
	@override String get createPINcode => 'Create PIN code';
	@override String get enterPINCode => 'Please enter your pin code';
	@override String get confirmPINCode => 'Confirm PIN code';
	@override String get pINCodeNotMatchPleaseTryAgain => 'PIN code not match. Please try again';
	@override String get doYouIntendToUseThisPINCode => 'Do you intend to use this PIN code?';
	@override String get employeeDetails => 'Employee Details';
	@override String get back => 'Back';
	@override String get pleaseFillInYourInformationCorrectly => 'Please fill in your information correctly';
	@override String get incorrectInformation => 'Incorrect information';
	@override String get employeeId => 'Employee Code';
	@override String get enterEmployeeID => 'Enter Employee Code';
	@override String get workStartDate => 'Work start date';
	@override String get iDCardNumber => 'ID card number';
	@override String get enterIDCardNumber => 'Enter ID card number';
	@override String get dayMonthYear => 'Birthday';
	@override String get iDcard => 'ID Card';
	@override String get birthday => 'Birthday';
	@override String get oTPConfirm => 'OTP Confirm';
	@override String get pleaseEnterYourVerificationCode => 'The OTP code has been sent to';
	@override String get pleaseEnterTheInternalCode => 'Your OTP code is valid for';
	@override String get theSpecifiedTimeHasExpiredPleaseGetNewCode => 'Time expired. Please get a new code';
	@override String get youDidNotReceiveAnOTPcode => 'Didnt receive OTP code?';
	@override String get resendOTP => 'Re-send OTP';
	@override String get pINCode => 'PIN code';
	@override String get pinCodeIncorrectPleaseTryAgain => 'PIN code is incorrect. Please try again';
	@override String get changePincode => 'Change PIN code';
	@override String get changePassword => 'Change Password';
	@override String get enterCurrentPINCODE => 'Current PIN code';
	@override String get enterNewPINCODE => 'New PIN code';
	@override String get enterTheNewPINCODEAgain => 'Confirm new PIN code';
	@override String get notification => 'Notification';
	@override String get usernameNotFound => 'Username not found';
	@override String get employeeCode => 'Employee Code';
	@override String get idKyc => 'ID Card';
	@override String get yes => 'Yes';
	@override String get no => 'No';
	@override String get doYouHaveToDeleteIt => 'Do you have to delete it?';
	@override String get workDetail => 'Work Detail';
	@override String get workingDay => 'Working day';
	@override String get timeOffWork => 'Time off work';
	@override String get workingRange => 'Working range';
	@override String get forgotAttendanceDetail => 'Forgot Attendance Detail';
	@override String get requestDetail => 'Request Detail';
	@override String get doYouWantToSaveIt => 'Do you want to save it?';
	@override String get doYouWantToDisapprove => 'Do you want to disapprove?';
	@override String get save => 'Save';
	@override String get writeSignatureToConfirm => 'Write a signature to confirm';
	@override String get recommend => 'Recommend';
	@override String get reject => 'Reject';
	@override String get dateOfDepartureAndReturn => 'Date of departure and return';
	@override String get numberOfDays => 'Number of days';
	@override String get allowanceDay => 'Allowance/Day';
	@override String get days => 'days';
	@override String get placeToWork => 'Place to work';
	@override String get baht => 'Baht';
	@override String get travelExpenseRequestForm => 'Travel expense request form';
	@override String get successfullyChangedPINCode => 'Successfully changed PIN code';
	@override String get close => 'Close';
	@override String get inspection => 'Inspection';
	@override String get kYCDescription => 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
	@override String get oTPInvalid => 'OTP invalid';
	@override String get setPINcode => 'Set PIN code';
	@override String get anErrorWasFound => 'An error was found';
	@override String get requestHeader => 'Request Header';
	@override String get dateTxt => 'Date';
	@override String get purposeOfTravel => 'Purpose of travel';
	@override String get listText => 'List';
	@override String get chooseWorkplace => 'Choose a workplace';
	@override String get travelExpenseDisbursementList => 'Travel expense disbursement list';
	@override String get chooseAnotherLocation => 'Choose another location';
	@override String get departureDate => 'Departure date';
	@override String get returnDate => 'Return date';
	@override String get requestList => 'Request List';
	@override String get submitApprove => 'Submit';
	@override String get workingPeriod => 'Working period';
	@override String get chooseWorkingPeriod => 'Choose working period';
	@override String get doYouWantToSendItBack => 'Do you want to send it back';
	@override String get doYouWantToSubmitApproval => 'Do you want to submit approval?';
	@override String get pleaseAddInformation => 'Please add information';
}

/// Flat map(s) containing all translations.
/// Only for edge cases! For simple maps, use the map function of this library.

extension on Translations {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'Login to your Account';
			case 'username': return 'Username';
			case 'password': return 'Password';
			case 'login': return 'Login';
			case 'home': return 'Home';
			case 'leaveOnline': return 'Leave Online';
			case 'forgotAttendance': return 'Forgot Attendance';
			case 'travelAllowance': return 'Travel / Allowance';
			case 'epaySlip': return 'E-Pay Slip';
			case 'attendance': return 'Attendance';
			case 'role': return 'Role';
			case 'pms': return 'PMS';
			case 'performance': return 'Performance';
			case 'taskList': return 'TaskList';
			case 'viewAll': return 'ViewAll';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'Personal';
			case 'personalInfo': return 'Personal Info';
			case 'roleAndResponsible': return 'Role and Responsible';
			case 'attendanceSummary': return 'Attendance Summary';
			case 'potential': return 'Potential';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'WorkingDetail';
			case 'actualAbsentDay': return 'Actual Absent Day';
			case 'actualLeaveDay': return 'Actual Leave Day';
			case 'actualLateDay': return 'Actual Late Day';
			case 'actualWorkingDay': return 'Actual Working Day';
			case 'totalWorkingDay': return 'Total Working Day';
			case 'kpiType': return 'KPIs Type';
			case 'kpiAssessmentProportion': return 'KPIs Assessment Proportion';
			case 'competencyType': return 'Competency Type';
			case 'competencyList': return 'Competency List';
			case 'performanceAndPotential': return 'Performance &  Potential';
			case 'humanResource': return 'Human Resource';
			case 'timeAttendance': return 'Time Attendance';
			case 'leaveOnlineList': return 'Leave Online List';
			case 'to': return 'to';
			case 'remark': return 'Remark';
			case 'filter': return 'Filter';
			case 'createDate': return 'Create Date';
			case 'status': return 'Status';
			case 'leaveType': return 'Leave Type';
			case 'leaveDetail': return 'Leave Detail';
			case 'dateTime': return 'DateTime';
			case 'viewLeaveRemain': return 'View Leave Remain';
			case 'shiftName': return 'Shift Name';
			case 'leaveFormat': return 'Leave Format';
			case 'startTimeAndEndTime': return 'Start Time/End Time';
			case 'hour': return 'Hour';
			case 'minute': return 'minutes';
			case 'timeHour': return 'Time (Hour)';
			case 'totalTimeDay': return 'Total Time (Day)';
			case 'attachFIle': return 'Attach FIle';
			case 'submit': return 'Submit';
			case 'annualleave': return 'Annual leave';
			case 'leaveOverview': return 'Leave Overview';
			case 'month': return 'Month';
			case 'requestDate': return 'Request Date';
			case 'leaveDate': return 'Leave Date';
			case 'approval': return 'Approval';
			case 'monthPeriod': return 'Month Period';
			case 'actual': return 'Actual';
			case 'working': return 'Working';
			case 'day': return 'Day';
			case 'taskType': return 'Task Type';
			case 'all': return 'All';
			case 'leave': return 'Leave';
			case 'recieveDate': return 'Receive Date';
			case 'approve': return 'Approve';
			case 'notApprove': return 'Not Approve';
			case 'setting': return 'Setting';
			case 'changeLanguage': return 'Change Language';
			case 'personalInformation': return 'Personal Information';
			case 'picture': return 'Picture';
			case 'position': return 'Position';
			case 'bod': return 'BOD';
			case 'division': return 'Division';
			case 'department': return 'Department';
			case 'function': return 'Function';
			case 'subFunction': return 'Sub Function';
			case 'jobLevel': return 'JobLevel';
			case 'serviceYear': return 'Service Year (Y:M:D)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'Potential & Performance';
			case 'approveTask': return 'Approve Task';
			case 'dataNotFound': return 'Data not found';
			case 'loginSuccessful': return 'Login successful';
			case 'invalidLogin': return 'Invalid login';
			case 'usernameAndPasswordWereNotEntered': return 'Username and password were not entered';
			case 'loadingData': return 'Loading data';
			case 'submittingApproval': return 'Submitting approval';
			case 'wantToSubmitSpproval': return 'Want to submit approval?';
			case 'confirm': return 'Confirm';
			case 'cancel': return 'Cancel';
			case 'addAnAttachment': return 'Add an attachment';
			case 'addAnAttachmentDocument': return 'Add an attachment document';
			case 'addAnAttachmentPicture': return 'Add an attachment picture';
			case 'alreadyApproved': return 'Already approved';
			case 'notApproved': return 'Not approved';
			case 'approvedOrNot': return 'Approved or not?';
			case 'failedToSendApproval': return 'Failed to send approval';
			case 'approvalHasBeenSent': return 'Approval has been sent';
			case 'theFileSizeIsTooLarge': return 'The file size is too large';
			case 'downloadDocument': return 'Download document';
			case 'iAgreeToTheConditions': return 'I agree to the conditions';
			case 'chooseUpload': return 'Choose Upload';
			case 'takePhoto': return 'Take Photo';
			case 'document': return 'Document';
			case 'gallery': return 'Gallery';
			case 'createPINcode': return 'Create PIN code';
			case 'enterPINCode': return 'Please enter your pin code ';
			case 'confirmPINCode': return 'Confirm PIN code';
			case 'pINCodeNotMatchPleaseTryAgain': return 'PIN code not match. Please try again';
			case 'doYouIntendToUseThisPINCode': return 'Do you intend to use this PIN code?';
			case 'employeeDetails': return 'Employee Details';
			case 'back': return 'Back';
			case 'pleaseFillInYourInformationCorrectly': return 'Please fill in your information correctly';
			case 'incorrectInformation': return 'Incorrect information';
			case 'employeeId': return 'Employee Code';
			case 'enterEmployeeID': return 'Enter Employee Code';
			case 'workStartDate': return 'Work start date';
			case 'iDCardNumber': return 'ID card number';
			case 'enterIDCardNumber': return 'Enter ID card number';
			case 'dayMonthYear': return 'Birthday';
			case 'iDcard': return 'ID Card';
			case 'birthday': return 'Birthday';
			case 'oTPConfirm': return 'OTP Confirm';
			case 'pleaseEnterYourVerificationCode': return 'The OTP code has been sent to';
			case 'pleaseEnterTheInternalCode': return 'Your OTP code is valid for';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'Time expired. Please get a new code';
			case 'youDidNotReceiveAnOTPcode': return 'Didnt receive OTP code?';
			case 'resendOTP': return 'Re-send OTP';
			case 'pINCode': return 'PIN code';
			case 'pinCodeIncorrectPleaseTryAgain': return 'PIN code is incorrect. Please try again';
			case 'changePincode': return 'Change PIN code';
			case 'changePassword': return 'Change Password';
			case 'enterCurrentPINCODE': return 'Current PIN code';
			case 'enterNewPINCODE': return 'New PIN code';
			case 'enterTheNewPINCODEAgain': return 'Confirm new PIN code';
			case 'notification': return 'Notification';
			case 'usernameNotFound': return 'Username not found';
			case 'employeeCode': return 'Employee Code';
			case 'idKyc': return 'ID Card';
			case 'yes': return 'Yes';
			case 'no': return 'No';
			case 'doYouHaveToDeleteIt': return 'Do you have to delete it?';
			case 'workDetail': return 'Work Detail';
			case 'workingDay': return 'Working day';
			case 'timeOffWork': return 'Time off work';
			case 'workingRange': return 'Working range';
			case 'forgotAttendanceDetail': return 'Forgot Attendance Detail';
			case 'requestDetail': return 'Request Detail';
			case 'doYouWantToSaveIt': return 'Do you want to save it?';
			case 'doYouWantToDisapprove': return 'Do you want to disapprove?';
			case 'save': return 'Save';
			case 'writeSignatureToConfirm': return 'Write a signature to confirm';
			case 'recommend': return 'Recommend';
			case 'reject': return 'Reject';
			case 'dateOfDepartureAndReturn': return 'Date of departure and return';
			case 'numberOfDays': return 'Number of days';
			case 'allowanceDay': return 'Allowance/Day';
			case 'days': return 'days';
			case 'placeToWork': return 'Place to work';
			case 'baht': return 'Baht';
			case 'travelExpenseRequestForm': return 'Travel expense request form';
			case 'successfullyChangedPINCode': return 'Successfully changed PIN code';
			case 'close': return 'Close';
			case 'inspection': return 'Inspection';
			case 'kYCDescription': return 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
			case 'oTPInvalid': return 'OTP invalid';
			case 'setPINcode': return 'Set PIN code';
			case 'anErrorWasFound': return 'An error was found';
			case 'requestHeader': return 'Request Header';
			case 'dateTxt': return 'Date';
			case 'purposeOfTravel': return 'Purpose of travel';
			case 'listText': return 'List';
			case 'chooseWorkplace': return 'Choose a workplace';
			case 'travelExpenseDisbursementList': return 'Travel expense disbursement list';
			case 'chooseAnotherLocation': return 'Choose another location';
			case 'departureDate': return 'Departure date';
			case 'returnDate': return 'Return date';
			case 'requestList': return 'Request List';
			case 'submitApprove': return 'Submit';
			case 'workingPeriod': return 'Working period';
			case 'chooseWorkingPeriod': return 'Choose working period';
			case 'doYouWantToSendItBack': return 'Do you want to send it back';
			case 'doYouWantToSubmitApproval': return 'Do you want to submit approval?';
			case 'pleaseAddInformation': return 'Please add information';
			default: return null;
		}
	}
}

extension on _StringsCb {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'Login to your Account';
			case 'username': return 'Username';
			case 'password': return 'Password';
			case 'login': return 'Login';
			case 'home': return 'Home';
			case 'leaveOnline': return 'Leave Online';
			case 'forgotAttendance': return 'Forgot Attendance';
			case 'travelAllowance': return 'Travel / Allowance';
			case 'epaySlip': return 'E-Pay Slip';
			case 'attendance': return 'Attendance';
			case 'role': return 'Role';
			case 'pms': return 'PMS';
			case 'performance': return 'Performance';
			case 'taskList': return 'TaskList';
			case 'viewAll': return 'ViewAll';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'Personal';
			case 'personalInfo': return 'Personal Info';
			case 'roleAndResponsible': return 'Role and Responsible';
			case 'attendanceSummary': return 'Attendance Summary';
			case 'potential': return 'Potential';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'WorkingDetail';
			case 'actualAbsentDay': return 'Actual Absent Day';
			case 'actualLeaveDay': return 'Actual Leave Day';
			case 'actualLateDay': return 'Actual Late Day';
			case 'actualWorkingDay': return 'Actual Working Day';
			case 'totalWorkingDay': return 'Total Working Day';
			case 'kpiType': return 'KPIs Type';
			case 'kpiAssessmentProportion': return 'KPIs Assessment Proportion';
			case 'competencyType': return 'Competency Type';
			case 'competencyList': return 'Competency List';
			case 'performanceAndPotential': return 'Performance &  Potential';
			case 'humanResource': return 'Human Resource';
			case 'timeAttendance': return 'Time Attendance';
			case 'leaveOnlineList': return 'Leave Online List';
			case 'to': return 'to';
			case 'remark': return 'Remark';
			case 'filter': return 'Filter';
			case 'createDate': return 'Create Date';
			case 'status': return 'Status';
			case 'leaveType': return 'Leave Type';
			case 'leaveDetail': return 'Leave Detail';
			case 'dateTime': return 'DateTime';
			case 'viewLeaveRemain': return 'View Leave Remain';
			case 'shiftName': return 'Shift Name';
			case 'leaveFormat': return 'Leave Format';
			case 'startTimeAndEndTime': return 'Start Time/End Time';
			case 'hour': return 'Hour';
			case 'minute': return 'minutes';
			case 'timeHour': return 'Time (Hour)';
			case 'totalTimeDay': return 'Total Time (Day)';
			case 'attachFIle': return 'Attach FIle';
			case 'submit': return 'Submit';
			case 'annualleave': return 'Annual leave';
			case 'leaveOverview': return 'Leave Overview';
			case 'month': return 'Month';
			case 'requestDate': return 'Request Date';
			case 'leaveDate': return 'Leave Date';
			case 'approval': return 'Approval';
			case 'monthPeriod': return 'Month Period';
			case 'actual': return 'Actual';
			case 'working': return 'Working';
			case 'day': return 'Day';
			case 'taskType': return 'Task Type';
			case 'all': return 'All';
			case 'leave': return 'Leave';
			case 'recieveDate': return 'Receive Date';
			case 'approve': return 'Approve';
			case 'notApprove': return 'Not Approve';
			case 'setting': return 'Setting';
			case 'changeLanguage': return 'Change Language';
			case 'personalInformation': return 'Personal Information';
			case 'picture': return 'Picture';
			case 'position': return 'Position';
			case 'bod': return 'BOD';
			case 'division': return 'Division';
			case 'department': return 'Department';
			case 'function': return 'Function';
			case 'subFunction': return 'Sub Function';
			case 'jobLevel': return 'JobLevel';
			case 'serviceYear': return 'Service Year (Y:M:D)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'Potential & Performance';
			case 'approveTask': return 'Approve Task';
			case 'dataNotFound': return 'Data not found';
			case 'loginSuccessful': return 'Login successful';
			case 'invalidLogin': return 'Invalid login';
			case 'usernameAndPasswordWereNotEntered': return 'Username and password were not entered';
			case 'loadingData': return 'Loading data';
			case 'submittingApproval': return 'Submitting approval';
			case 'wantToSubmitSpproval': return 'Want to submit approval?';
			case 'confirm': return 'Confirm';
			case 'cancel': return 'Cancel';
			case 'addAnAttachment': return 'Add an attachment';
			case 'addAnAttachmentDocument': return 'Add an attachment document';
			case 'addAnAttachmentPicture': return 'Add an attachment picture';
			case 'alreadyApproved': return 'Already approved';
			case 'notApproved': return 'Not approved';
			case 'approvedOrNot': return 'Approved or not?';
			case 'failedToSendApproval': return 'Failed to send approval';
			case 'approvalHasBeenSent': return 'Approval has been sent';
			case 'theFileSizeIsTooLarge': return 'The file size is too large';
			case 'downloadDocument': return 'Download document';
			case 'iAgreeToTheConditions': return 'I agree to the conditions';
			case 'chooseUpload': return 'Choose Upload';
			case 'takePhoto': return 'Take Photo';
			case 'document': return 'Document';
			case 'gallery': return 'Gallery';
			case 'createPINcode': return 'Create PIN code';
			case 'enterPINCode': return 'Please enter your pin code';
			case 'confirmPINCode': return 'Confirm PIN code';
			case 'pINCodeNotMatchPleaseTryAgain': return 'PIN code not match. Please try again';
			case 'doYouIntendToUseThisPINCode': return 'Do you intend to use this PIN code?';
			case 'employeeDetails': return 'Employee Details';
			case 'back': return 'Back';
			case 'pleaseFillInYourInformationCorrectly': return 'Please fill in your information correctly';
			case 'incorrectInformation': return 'Incorrect information';
			case 'employeeId': return 'Employee Code';
			case 'enterEmployeeID': return 'Enter Employee Code';
			case 'workStartDate': return 'Work start date';
			case 'iDCardNumber': return 'ID card number';
			case 'enterIDCardNumber': return 'Enter ID card number';
			case 'dayMonthYear': return 'Birthday';
			case 'iDcard': return 'ID Card';
			case 'birthday': return 'Birthday';
			case 'oTPConfirm': return 'OTP Confirm';
			case 'pleaseEnterYourVerificationCode': return 'The OTP code has been sent to';
			case 'pleaseEnterTheInternalCode': return 'Your OTP code is valid for';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'Time expired. Please get a new code';
			case 'youDidNotReceiveAnOTPcode': return 'Didnt receive OTP code?';
			case 'resendOTP': return 'Re-send OTP';
			case 'pINCode': return 'PIN code';
			case 'pinCodeIncorrectPleaseTryAgain': return 'PIN code is incorrect. Please try again';
			case 'changePincode': return 'Change PIN code';
			case 'changePassword': return 'Change Password';
			case 'enterCurrentPINCODE': return 'Current PIN code';
			case 'enterNewPINCODE': return 'New PIN code';
			case 'enterTheNewPINCODEAgain': return 'Confirm new PIN code';
			case 'notification': return 'Notification';
			case 'usernameNotFound': return 'Username not found';
			case 'employeeCode': return 'Employee Code';
			case 'idKyc': return 'ID Card';
			case 'yes': return 'Yes';
			case 'no': return 'No';
			case 'doYouHaveToDeleteIt': return 'Do you have to delete it?';
			case 'workDetail': return 'Work Detail';
			case 'workingDay': return 'Working day';
			case 'timeOffWork': return 'Time off work';
			case 'workingRange': return 'Working range';
			case 'forgotAttendanceDetail': return 'Forgot Attendance Detail';
			case 'requestDetail': return 'Request Detail';
			case 'doYouWantToSaveIt': return 'Do you want to save it?';
			case 'doYouWantToDisapprove': return 'Do you want to disapprove?';
			case 'save': return 'Save';
			case 'writeSignatureToConfirm': return 'Write a signature to confirm';
			case 'recommend': return 'Recommend';
			case 'reject': return 'Reject';
			case 'dateOfDepartureAndReturn': return 'Date of departure and return';
			case 'numberOfDays': return 'Number of days';
			case 'allowanceDay': return 'Allowance/Day';
			case 'days': return 'days';
			case 'placeToWork': return 'Place to work';
			case 'baht': return 'Baht';
			case 'travelExpenseRequestForm': return 'Travel expense request form';
			case 'successfullyChangedPINCode': return 'Successfully changed PIN code';
			case 'close': return 'Close';
			case 'inspection': return 'Inspection';
			case 'kYCDescription': return 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
			case 'oTPInvalid': return 'OTP invalid';
			case 'setPINcode': return 'Set PIN code';
			case 'anErrorWasFound': return 'An error was found';
			case 'requestHeader': return 'Request Header';
			case 'dateTxt': return 'Date';
			case 'purposeOfTravel': return 'Purpose of travel';
			case 'listText': return 'List';
			case 'chooseWorkplace': return 'Choose a workplace';
			case 'travelExpenseDisbursementList': return 'Travel expense disbursement list';
			case 'chooseAnotherLocation': return 'Choose another location';
			case 'departureDate': return 'Departure date';
			case 'returnDate': return 'Return date';
			case 'requestList': return 'Request List';
			case 'submitApprove': return 'Submit';
			case 'workingPeriod': return 'Working period';
			case 'chooseWorkingPeriod': return 'Choose working period';
			case 'doYouWantToSendItBack': return 'Do you want to send it back';
			case 'doYouWantToSubmitApproval': return 'Do you want to submit approval?';
			case 'pleaseAddInformation': return 'Please add information';
			default: return null;
		}
	}
}

extension on _StringsLo {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'ເຂົ້າ​ສູ່​ລະ​ບົບ​';
			case 'username': return 'ຊື່ຜູ້ໃຊ້';
			case 'password': return 'ລະຫັດຜ່ານ';
			case 'login': return 'ເຂົ້າ​ສູ່​ລະ​ບົບ';
			case 'home': return 'ຫນ້າທໍາອິດ';
			case 'leaveOnline': return 'ອອກຈາກລະບົບ';
			case 'forgotAttendance': return 'ລືມຮູດບັດ';
			case 'travelAllowance': return 'ການເດີນທາງ/ເງິນອຸດໜູນ';
			case 'epaySlip': return 'ໃບປະກາດເງິນເດືອນ';
			case 'attendance': return 'ເວລາເຮັດວຽກ';
			case 'role': return 'ວຽກງານທີ່ຮັບຜິດຊອບ';
			case 'pms': return 'ຜົນການປະເມີນຜົນ';
			case 'performance': return 'ປະສິດທິພາບ';
			case 'taskList': return 'ວຽກທີ່ຕ້ອງເຮັດ';
			case 'viewAll': return 'ເບິ່ງ​ທັງ​ຫມົດ';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'ລູກ​ຈ້າງ';
			case 'personalInfo': return 'ຂໍ້ມູນພະນັກງານ';
			case 'roleAndResponsible': return 'ຄວາມຮັບຜິດຊອບ';
			case 'attendanceSummary': return 'ສະຫຼຸບມື້ເຮັດວຽກ';
			case 'potential': return 'ຄວາມອາດສາມາດ';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'ລາຍລະອຽດການເຂົ້າຮ່ວມ';
			case 'actualAbsentDay': return 'ຈຳນວນມື້ທີ່ຂາດວຽກ';
			case 'actualLeaveDay': return 'ຈຳນວນມື້ອອກ';
			case 'actualLateDay': return 'ຈຳນວນມື້ຊ້າ';
			case 'actualWorkingDay': return 'ຈໍານວນມື້ເຮັດວຽກຕົວຈິງ';
			case 'totalWorkingDay': return 'ຈໍານວນມື້ທີ່ຈະເຮັດວຽກ';
			case 'kpiType': return 'ປະເພດເມຕຣິກ';
			case 'kpiAssessmentProportion': return 'ອັດຕາສ່ວນຂອງຕົວຊີ້ວັດການປະເມີນຜົນ';
			case 'competencyType': return 'ປະເພດການປະຕິບັດ';
			case 'competencyList': return 'ລາຍການປະສິດທິພາບ';
			case 'performanceAndPotential': return 'ປະສິດທິພາບ & ປະສິດທິພາບ';
			case 'humanResource': return 'ພະແນກຊັບພະຍາກອນມະນຸດ';
			case 'timeAttendance': return 'ສະແຕມເວລາ';
			case 'leaveOnlineList': return 'ອອກຈາກລາຍການ';
			case 'to': return 'ກັບ';
			case 'remark': return 'ຫມາຍ​ເຫດ​';
			case 'filter': return 'ການກັ່ນຕອງ';
			case 'createDate': return 'ວັນທີສ້າງ';
			case 'status': return 'ສະຖານະ';
			case 'leaveType': return 'ອອກຈາກປະເພດ';
			case 'leaveDetail': return 'ອອກຈາກລາຍລະອຽດ';
			case 'dateTime': return 'ວັນທີແລະເວລາ';
			case 'viewLeaveRemain': return 'ເບິ່ງວັນອອກເດີນທາງທີ່ຍັງເຫຼືອທັງໝົດ';
			case 'shiftName': return 'ປ່ຽນວຽກ';
			case 'leaveFormat': return 'ອອກຈາກສະຖານະ';
			case 'startTimeAndEndTime': return 'ເວລາເລີ່ມຕົ້ນສົດ/ເວລາສິ້ນສຸດ';
			case 'hour': return 'ສັງເກດເບິ່ງ.';
			case 'minute': return 'minutes';
			case 'timeHour': return 'ເວລາ (ຊົ່ວໂມງ)';
			case 'totalTimeDay': return 'ເວລາທັງໝົດ (ມື້)';
			case 'attachFIle': return 'ແນບໄຟລ໌';
			case 'submit': return 'ສົ່ງການອະນຸມັດ';
			case 'annualleave': return 'ພັກຜ່ອນປະຈຳປີ';
			case 'leaveOverview': return 'ອອກຈາກພາບລວມ';
			case 'month': return 'ເດືອນ';
			case 'requestDate': return 'ວັນທີຮ້ອງຂໍ';
			case 'leaveDate': return 'ອອກວັນທີ';
			case 'approval': return 'ຜູ້ອະນຸມັດ';
			case 'monthPeriod': return 'ໃນລະຫວ່າງເດືອນ';
			case 'actual': return 'ຈໍານວນຄົນທີ່ເຮັດວຽກຕົວຈິງ';
			case 'working': return 'ຈໍານວນການເຮັດວຽກ';
			case 'day': return 'ມື້';
			case 'taskType': return 'ປະເພດຂອງການເຮັດວຽກ';
			case 'all': return 'ທັງໝົດ';
			case 'leave': return 'ຝາກຈົດໝາຍ';
			case 'recieveDate': return 'ວັນທີຮັບວຽກ';
			case 'approve': return 'ອະນຸມັດ';
			case 'notApprove': return 'ບໍ່ໄດ້ຮັບການອະນຸມັດ';
			case 'setting': return 'ຕັ້ງ​ຄ່າ';
			case 'changeLanguage': return 'ປ່ຽນ​ພາ​ສາ';
			case 'personalInformation': return 'ຂໍ້​ມູນ​ສ່ວນ​ຕົວ';
			case 'picture': return 'ຮູບ';
			case 'position': return 'ຕໍາແໜ່ງວຽກ';
			case 'bod': return 'ຜູ້ບໍລິຫານ';
			case 'division': return 'ພະແນກ';
			case 'department': return 'ຝ້າຍ';
			case 'function': return 'ພະແນກ';
			case 'subFunction': return 'ພັນທະມິດ';
			case 'jobLevel': return 'ລະດັບພະນັກງານ';
			case 'serviceYear': return 'ປີຮັບໃຊ້ (ປີ: ເດືອນ: ມື້)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'ປະສິດທິພາບ & ປະສິດທິພາບ';
			case 'approveTask': return 'ອະນຸມັດໜ້າວຽກ';
			case 'dataNotFound': return 'Data not found';
			case 'loginSuccessful': return 'Login successful';
			case 'invalidLogin': return 'Invalid login';
			case 'usernameAndPasswordWereNotEntered': return 'Username and password were not entered';
			case 'loadingData': return 'Loading data';
			case 'submittingApproval': return 'Submitting approval';
			case 'wantToSubmitSpproval': return 'Want to submit approval?';
			case 'confirm': return 'Confirm';
			case 'cancel': return 'Cancel';
			case 'addAnAttachment': return 'Add an attachment';
			case 'addAnAttachmentDocument': return 'Add an attachment document';
			case 'addAnAttachmentPicture': return 'Add an attachment picture';
			case 'alreadyApproved': return 'Already approved';
			case 'notApproved': return 'Not approved';
			case 'approvedOrNot': return 'Approved or not?';
			case 'failedToSendApproval': return 'Failed to send approval';
			case 'approvalHasBeenSent': return 'Approval has been sent';
			case 'theFileSizeIsTooLarge': return 'The file size is too large';
			case 'downloadDocument': return 'Download document';
			case 'iAgreeToTheConditions': return 'I agree to the conditions';
			case 'chooseUpload': return 'Choose Upload';
			case 'takePhoto': return 'Take Photo';
			case 'document': return 'Document';
			case 'gallery': return 'Gallery';
			case 'createPINcode': return 'Create PIN code';
			case 'enterPINCode': return 'Please enter your pin code';
			case 'confirmPINCode': return 'Confirm PIN code';
			case 'pINCodeNotMatchPleaseTryAgain': return 'PIN code not match. Please try again';
			case 'doYouIntendToUseThisPINCode': return 'Do you intend to use this PIN code?';
			case 'employeeDetails': return 'Employee Details';
			case 'back': return 'Back';
			case 'pleaseFillInYourInformationCorrectly': return 'Please fill in your information correctly';
			case 'incorrectInformation': return 'Incorrect information';
			case 'employeeId': return 'Employee Code';
			case 'enterEmployeeID': return 'Enter Employee Code';
			case 'workStartDate': return 'Work start date';
			case 'iDCardNumber': return 'ID card number';
			case 'enterIDCardNumber': return 'Enter ID card number';
			case 'dayMonthYear': return 'Birthday';
			case 'iDcard': return 'ID Card';
			case 'birthday': return 'Birthday';
			case 'oTPConfirm': return 'OTP Confirm';
			case 'pleaseEnterYourVerificationCode': return 'The OTP code has been sent to';
			case 'pleaseEnterTheInternalCode': return 'Your OTP code is valid for';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'Time expired. Please get a new code';
			case 'youDidNotReceiveAnOTPcode': return 'Didnt receive OTP code?';
			case 'resendOTP': return 'Re-send OTP';
			case 'pINCode': return 'PIN code';
			case 'pinCodeIncorrectPleaseTryAgain': return 'PIN code is incorrect. Please try again';
			case 'changePincode': return 'Change PIN code';
			case 'changePassword': return 'Change Password';
			case 'enterCurrentPINCODE': return 'Current PIN code';
			case 'enterNewPINCODE': return 'New PIN code';
			case 'enterTheNewPINCODEAgain': return 'Confirm new PIN code';
			case 'notification': return 'Notification';
			case 'usernameNotFound': return 'Username not found';
			case 'employeeCode': return 'Employee Code';
			case 'idKyc': return 'ID Card';
			case 'yes': return 'Yes';
			case 'no': return 'No';
			case 'doYouHaveToDeleteIt': return 'Do you have to delete it?';
			case 'workDetail': return 'Work Detail';
			case 'workingDay': return 'Working day';
			case 'timeOffWork': return 'Time off work';
			case 'workingRange': return 'Working range';
			case 'forgotAttendanceDetail': return 'Forgot Attendance Detail';
			case 'requestDetail': return 'Request Detail';
			case 'doYouWantToSaveIt': return 'Do you want to save it?';
			case 'doYouWantToDisapprove': return 'Do you want to disapprove?';
			case 'save': return 'Save';
			case 'writeSignatureToConfirm': return 'Write a signature to confirm';
			case 'recommend': return 'Recommend';
			case 'reject': return 'Reject';
			case 'dateOfDepartureAndReturn': return 'Date of departure and return';
			case 'numberOfDays': return 'Number of days';
			case 'allowanceDay': return 'Allowance/Day';
			case 'days': return 'days';
			case 'placeToWork': return 'Place to work';
			case 'baht': return 'Baht';
			case 'travelExpenseRequestForm': return 'Travel expense request form';
			case 'successfullyChangedPINCode': return 'Successfully changed PIN code';
			case 'close': return 'Close';
			case 'inspection': return 'Inspection';
			case 'kYCDescription': return 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
			case 'oTPInvalid': return 'OTP invalid';
			case 'setPINcode': return 'Set PIN code';
			case 'anErrorWasFound': return 'An error was found';
			case 'requestHeader': return 'Request Header';
			case 'dateTxt': return 'Date';
			case 'purposeOfTravel': return 'Purpose of travel';
			case 'listText': return 'List';
			case 'chooseWorkplace': return 'Choose a workplace';
			case 'travelExpenseDisbursementList': return 'Travel expense disbursement list';
			case 'chooseAnotherLocation': return 'Choose another location';
			case 'departureDate': return 'Departure date';
			case 'returnDate': return 'Return date';
			case 'requestList': return 'Request List';
			case 'submitApprove': return 'Submit';
			case 'workingPeriod': return 'Working period';
			case 'chooseWorkingPeriod': return 'Choose working period';
			case 'doYouWantToSendItBack': return 'Do you want to send it back';
			case 'doYouWantToSubmitApproval': return 'Do you want to submit approval?';
			case 'pleaseAddInformation': return 'Please add information';
			default: return null;
		}
	}
}

extension on _StringsMm {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'Login to your Account';
			case 'username': return 'Username';
			case 'password': return 'Password';
			case 'login': return 'Login';
			case 'home': return 'Home';
			case 'leaveOnline': return 'Leave Online';
			case 'forgotAttendance': return 'Forgot Attendance';
			case 'travelAllowance': return 'Travel / Allowance';
			case 'epaySlip': return 'E-Pay Slip';
			case 'attendance': return 'Attendance';
			case 'role': return 'Role';
			case 'pms': return 'PMS';
			case 'performance': return 'Performance';
			case 'taskList': return 'TaskList';
			case 'viewAll': return 'ViewAll';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'Personal';
			case 'personalInfo': return 'Personal Info';
			case 'roleAndResponsible': return 'Role and Responsible';
			case 'attendanceSummary': return 'Attendance Summary';
			case 'potential': return 'Potential';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'WorkingDetail';
			case 'actualAbsentDay': return 'Actual Absent Day';
			case 'actualLeaveDay': return 'Actual Leave Day';
			case 'actualLateDay': return 'Actual Late Day';
			case 'actualWorkingDay': return 'Actual Working Day';
			case 'totalWorkingDay': return 'Total Working Day';
			case 'kpiType': return 'KPIs Type';
			case 'kpiAssessmentProportion': return 'KPIs Assessment Proportion';
			case 'competencyType': return 'Competency Type';
			case 'competencyList': return 'Competency List';
			case 'performanceAndPotential': return 'Performance &  Potential';
			case 'humanResource': return 'Human Resource';
			case 'timeAttendance': return 'Time Attendance';
			case 'leaveOnlineList': return 'Leave Online List';
			case 'to': return 'to';
			case 'remark': return 'Remark';
			case 'filter': return 'Filter';
			case 'createDate': return 'Create Date';
			case 'status': return 'Status';
			case 'leaveType': return 'Leave Type';
			case 'leaveDetail': return 'Leave Detail';
			case 'dateTime': return 'DateTime';
			case 'viewLeaveRemain': return 'View Leave Remain';
			case 'shiftName': return 'Shift Name';
			case 'leaveFormat': return 'Leave Format';
			case 'startTimeAndEndTime': return 'Start Time/End Time';
			case 'hour': return 'Hour';
			case 'minute': return 'minutes';
			case 'timeHour': return 'Time (Hour)';
			case 'totalTimeDay': return 'Total Time (Day)';
			case 'attachFIle': return 'Attach FIle';
			case 'submit': return 'Submit';
			case 'annualleave': return 'Annual leave';
			case 'leaveOverview': return 'Leave Overview';
			case 'month': return 'Month';
			case 'requestDate': return 'Request Date';
			case 'leaveDate': return 'Leave Date';
			case 'approval': return 'Approval';
			case 'monthPeriod': return 'Month Period';
			case 'actual': return 'Actual';
			case 'working': return 'Working';
			case 'day': return 'Day';
			case 'taskType': return 'Task Type';
			case 'all': return 'All';
			case 'leave': return 'Leave';
			case 'recieveDate': return 'Receive Date';
			case 'approve': return 'Approve';
			case 'notApprove': return 'Not Approve';
			case 'setting': return 'Setting';
			case 'changeLanguage': return 'Change Language';
			case 'personalInformation': return 'Personal Information';
			case 'picture': return 'Picture';
			case 'position': return 'Position';
			case 'bod': return 'BOD';
			case 'division': return 'Division';
			case 'department': return 'Department';
			case 'function': return 'Function';
			case 'subFunction': return 'Sub Function';
			case 'jobLevel': return 'JobLevel';
			case 'serviceYear': return 'Service Year (Y:M:D)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'Potential & Performance';
			case 'approveTask': return 'Approve Task';
			case 'dataNotFound': return 'Data not found';
			case 'loginSuccessful': return 'Login successful';
			case 'invalidLogin': return 'Invalid login';
			case 'usernameAndPasswordWereNotEntered': return 'Username and password were not entered';
			case 'loadingData': return 'Loading data';
			case 'submittingApproval': return 'Submitting approval';
			case 'wantToSubmitSpproval': return 'Want to submit approval?';
			case 'confirm': return 'Confirm';
			case 'cancel': return 'Cancel';
			case 'addAnAttachment': return 'Add an attachment';
			case 'addAnAttachmentDocument': return 'Add an attachment document';
			case 'addAnAttachmentPicture': return 'Add an attachment picture';
			case 'alreadyApproved': return 'Already approved';
			case 'notApproved': return 'Not approved';
			case 'approvedOrNot': return 'Approved or not?';
			case 'failedToSendApproval': return 'Failed to send approval';
			case 'approvalHasBeenSent': return 'Approval has been sent';
			case 'theFileSizeIsTooLarge': return 'The file size is too large';
			case 'downloadDocument': return 'Download document';
			case 'iAgreeToTheConditions': return 'I agree to the conditions';
			case 'chooseUpload': return 'Choose Upload';
			case 'takePhoto': return 'Take Photo';
			case 'document': return 'Document';
			case 'gallery': return 'Gallery';
			case 'createPINcode': return 'Create PIN code';
			case 'enterPINCode': return 'Please enter your pin code';
			case 'confirmPINCode': return 'Confirm PIN code';
			case 'pINCodeNotMatchPleaseTryAgain': return 'PIN code not match. Please try again';
			case 'doYouIntendToUseThisPINCode': return 'Do you intend to use this PIN code?';
			case 'employeeDetails': return 'Employee Details';
			case 'back': return 'Back';
			case 'pleaseFillInYourInformationCorrectly': return 'Please fill in your information correctly';
			case 'incorrectInformation': return 'Incorrect information';
			case 'employeeId': return 'Employee Code';
			case 'enterEmployeeID': return 'Enter Employee Code';
			case 'workStartDate': return 'Work start date';
			case 'iDCardNumber': return 'ID card number';
			case 'enterIDCardNumber': return 'Enter ID card number';
			case 'dayMonthYear': return 'Birthday';
			case 'iDcard': return 'ID Card';
			case 'birthday': return 'Birthday';
			case 'oTPConfirm': return 'OTP Confirm';
			case 'pleaseEnterYourVerificationCode': return 'The OTP code has been sent to';
			case 'pleaseEnterTheInternalCode': return 'Your OTP code is valid for';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'Time expired. Please get a new code';
			case 'youDidNotReceiveAnOTPcode': return 'Didnt receive OTP code?';
			case 'resendOTP': return 'Re-send OTP';
			case 'pINCode': return 'PIN code';
			case 'pinCodeIncorrectPleaseTryAgain': return 'PIN code is incorrect. Please try again';
			case 'changePincode': return 'Change PIN code';
			case 'changePassword': return 'Change Password';
			case 'enterCurrentPINCODE': return 'Current PIN code';
			case 'enterNewPINCODE': return 'New PIN code';
			case 'enterTheNewPINCODEAgain': return 'Confirm new PIN code';
			case 'notification': return 'Notification';
			case 'usernameNotFound': return 'Username not found';
			case 'employeeCode': return 'Employee Code';
			case 'idKyc': return 'ID Card';
			case 'yes': return 'Yes';
			case 'no': return 'No';
			case 'doYouHaveToDeleteIt': return 'Do you have to delete it?';
			case 'workDetail': return 'Work Detail';
			case 'workingDay': return 'Working day';
			case 'timeOffWork': return 'Time off work';
			case 'workingRange': return 'Working range';
			case 'forgotAttendanceDetail': return 'Forgot Attendance Detail';
			case 'requestDetail': return 'Request Detail';
			case 'doYouWantToSaveIt': return 'Do you want to save it?';
			case 'doYouWantToDisapprove': return 'Do you want to disapprove?';
			case 'save': return 'Save';
			case 'writeSignatureToConfirm': return 'Write a signature to confirm';
			case 'recommend': return 'Recommend';
			case 'reject': return 'Reject';
			case 'dateOfDepartureAndReturn': return 'Date of departure and return';
			case 'numberOfDays': return 'Number of days';
			case 'allowanceDay': return 'Allowance/Day';
			case 'days': return 'days';
			case 'placeToWork': return 'Place to work';
			case 'baht': return 'Baht';
			case 'travelExpenseRequestForm': return 'Travel expense request form';
			case 'successfullyChangedPINCode': return 'Successfully changed PIN code';
			case 'close': return 'Close';
			case 'inspection': return 'Inspection';
			case 'kYCDescription': return 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
			case 'oTPInvalid': return 'OTP invalid';
			case 'setPINcode': return 'Set PIN code';
			case 'anErrorWasFound': return 'An error was found';
			case 'requestHeader': return 'Request Header';
			case 'dateTxt': return 'Date';
			case 'purposeOfTravel': return 'Purpose of travel';
			case 'listText': return 'List';
			case 'chooseWorkplace': return 'Choose a workplace';
			case 'travelExpenseDisbursementList': return 'Travel expense disbursement list';
			case 'chooseAnotherLocation': return 'Choose another location';
			case 'departureDate': return 'Departure date';
			case 'returnDate': return 'Return date';
			case 'requestList': return 'Request List';
			case 'submitApprove': return 'Submit';
			case 'workingPeriod': return 'Working period';
			case 'chooseWorkingPeriod': return 'Choose working period';
			case 'doYouWantToSendItBack': return 'Do you want to send it back';
			case 'doYouWantToSubmitApproval': return 'Do you want to submit approval?';
			case 'pleaseAddInformation': return 'Please add information';
			default: return null;
		}
	}
}

extension on _StringsTh {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'ลงชื่อเข้าใช้ระบบ';
			case 'username': return 'ชื่อผู้ใช้';
			case 'password': return 'รหัสผ่าน';
			case 'login': return 'เข้าสู่ระบบ';
			case 'home': return 'หน้าหลัก';
			case 'leaveOnline': return 'ระบบลา';
			case 'forgotAttendance': return 'ใบลืมรูดบัตร';
			case 'travelAllowance': return 'เดินทาง/เบี้ยเลี้ยง';
			case 'epaySlip': return 'สลิปเงินเดือน';
			case 'attendance': return 'เวลาเข้างาน';
			case 'role': return 'งานที่รับผิดชอบ';
			case 'pms': return 'ผลประเมิน';
			case 'performance': return 'ประสิทธิภาพ';
			case 'taskList': return 'งานที่ต้องทำ';
			case 'viewAll': return 'ดูทั้งหมด';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'พนักงาน';
			case 'personalInfo': return 'ข้อมูลพนักงาน';
			case 'roleAndResponsible': return 'หน้าที่ความรับผิดชอบ';
			case 'attendanceSummary': return 'สรุปวันทำงาน';
			case 'potential': return 'สมรรถนะ';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'รายละเอียดการเข้างาน';
			case 'actualAbsentDay': return 'จำนวนวันที่ขาดงาน';
			case 'actualLeaveDay': return 'จำนวนวันที่ลา';
			case 'actualLateDay': return 'จำนวนวันที่สาย';
			case 'actualWorkingDay': return 'จำนวนวันที่ทำงานจริง';
			case 'totalWorkingDay': return 'จำนวนวันที่ต้องทำงาน';
			case 'kpiType': return 'ประเภทตัวชี้วัด';
			case 'kpiAssessmentProportion': return 'สัดส่วนการประเมินผลตัวชี้วัด';
			case 'competencyType': return 'ประเภทสมรรถนะ';
			case 'competencyList': return 'รายการสมรรถนะ';
			case 'performanceAndPotential': return 'ประสิทธิภาพ &  สมรรถนะ';
			case 'humanResource': return 'ฝ่ายบุคคล';
			case 'timeAttendance': return 'การลงเวลา';
			case 'leaveOnlineList': return 'รายการที่ลา';
			case 'to': return 'ถึง';
			case 'remark': return 'หมายเหตุ';
			case 'filter': return 'ตัวกรอง';
			case 'createDate': return 'วันที่สร้าง';
			case 'status': return 'สถานะ';
			case 'leaveType': return 'ประเภทการลา';
			case 'leaveDetail': return 'รายละเอียดการลา';
			case 'dateTime': return 'วันเวลา';
			case 'viewLeaveRemain': return 'ดูวันลาคงเหลือทั้งหมด';
			case 'shiftName': return 'กะการทำงาน';
			case 'leaveFormat': return 'สถานะการลา';
			case 'startTimeAndEndTime': return 'เวลาเริ่มต้น / เวลาสิ้นสด';
			case 'hour': return 'ช.ม.';
			case 'minute': return 'นาที';
			case 'timeHour': return 'เวลา (ช.ม.)';
			case 'totalTimeDay': return 'เวลารวม (วัน)';
			case 'attachFIle': return 'แนบไฟล์';
			case 'submit': return 'ส่งอนุมัติ';
			case 'annualleave': return 'ลาพักร้อน';
			case 'leaveOverview': return 'ภาพรวมการลา';
			case 'month': return 'เดือน';
			case 'requestDate': return 'วันที่ร้องขอ';
			case 'leaveDate': return 'วันที่ลา';
			case 'approval': return 'ผู้อนุมัติ';
			case 'monthPeriod': return 'ช่วงเดือน';
			case 'actual': return 'จำนวนที่ทำงานจริง';
			case 'working': return 'จำนวนที่ต้องทำงาน';
			case 'day': return 'วัน';
			case 'taskType': return 'ประเภทงาน';
			case 'all': return 'ทั้งหมด';
			case 'leave': return 'ใบลา';
			case 'recieveDate': return 'วันที่รับงาน';
			case 'approve': return 'อนุมัติ';
			case 'notApprove': return 'ไม่อนุมัติ';
			case 'setting': return 'ตั้งค่า';
			case 'changeLanguage': return 'เปลี่ยนภาษา';
			case 'personalInformation': return 'ข้อมูลส่วนตัว';
			case 'picture': return 'รูปภาพ';
			case 'position': return 'ตำแหน่งงาน';
			case 'bod': return 'ผู้บริหาร';
			case 'division': return 'ส่วนงาน';
			case 'department': return 'ฝ่าย';
			case 'function': return 'แผนก';
			case 'subFunction': return 'สังกัด';
			case 'jobLevel': return 'ระดับพนักงาน';
			case 'serviceYear': return 'อายุงาน (ปี:เดือน:วัน)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'สมรรถนะ & ประสิทธิภาพ ';
			case 'approveTask': return 'อนุมัติงาน';
			case 'dataNotFound': return 'ไม่พบข้อมูล';
			case 'loginSuccessful': return 'เข้าสู่ระบบสำเร็จ';
			case 'invalidLogin': return 'การเข้าสู่ระบบไม่ถูกต้อง';
			case 'usernameAndPasswordWereNotEntered': return 'ไม่ได้ป้อนชื่อผู้ใช้และรหัสผ่าน';
			case 'loadingData': return 'กำลังโหลดข้อมูล';
			case 'submittingApproval': return 'กำลังส่งการอนุมัติ';
			case 'wantToSubmitSpproval': return 'ต้องการส่งการอนุมัติหรือไม่?';
			case 'confirm': return 'ยืนยัน';
			case 'cancel': return 'ยกเลิก';
			case 'addAnAttachment': return 'เพิ่มไฟล์แนบ';
			case 'addAnAttachmentDocument': return 'เพิ่มไฟล์แนบเอกสาร';
			case 'addAnAttachmentPicture': return 'เพิ่มไฟล์แนบรูปภาพ';
			case 'alreadyApproved': return 'อนุมัติเรียบร้อย';
			case 'notApproved': return 'ไม่อนุมัติ';
			case 'approvedOrNot': return 'ต้องการอนุมัติหรือไม่';
			case 'failedToSendApproval': return 'ส่งอนุมัติไม่สำเร็จ';
			case 'approvalHasBeenSent': return 'ส่งการอนุมัติเรียบร้อยแล้ว';
			case 'theFileSizeIsTooLarge': return 'ขนาดไฟล์ใหญ่เกินไป';
			case 'downloadDocument': return 'ดาวน์โหลดเอกสาร';
			case 'iAgreeToTheConditions': return 'ฉันยินยอมตามเงื่อนไข';
			case 'chooseUpload': return 'เลือกอัปโหลด';
			case 'takePhoto': return 'ถ่ายรูป';
			case 'document': return 'เอกสาร';
			case 'gallery': return 'แกลเลอรี่';
			case 'createPINcode': return 'สร้างรหัสผ่าน';
			case 'enterPINCode': return 'กรุณาใส่รหัสผ่าน';
			case 'confirmPINCode': return 'ยืนยันรหัสผ่าน';
			case 'pINCodeNotMatchPleaseTryAgain': return 'รหัสผ่านไม่ตรงกัน โปรดลองอีกครั้ง';
			case 'doYouIntendToUseThisPINCode': return 'ท่านยืนรหัสผ่านนี้ใช่หรือไม่';
			case 'employeeDetails': return 'รายละเอียดพนักงาน';
			case 'back': return 'กลับไป';
			case 'pleaseFillInYourInformationCorrectly': return 'กรุณากรอกข้อมูลให้ครบถ้วน';
			case 'incorrectInformation': return 'ข้อมูลไม่ถูกต้อง';
			case 'employeeId': return 'รหัสพนักงาน';
			case 'enterEmployeeID': return 'กรอกรหัสพนักงาน';
			case 'workStartDate': return 'วันที่เริ่มทำงาน';
			case 'iDCardNumber': return 'เลขบัตรประชาชน';
			case 'enterIDCardNumber': return 'กรอกเลขบัตรประชาชน';
			case 'dayMonthYear': return 'วันเกิด';
			case 'iDcard': return 'ปชช';
			case 'birthday': return 'วันเกิด';
			case 'oTPConfirm': return 'ยืนยันรหัส OTP';
			case 'pleaseEnterYourVerificationCode': return 'รหัส OTP ถูกส่งไปยังหมายเลข';
			case 'pleaseEnterTheInternalCode': return 'รหัส OTP ของคุณมีอายุ';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'หมดเวลาที่กำหนด โปรดรับรหัสใหม่';
			case 'youDidNotReceiveAnOTPcode': return 'ไม่ได้รับรหัส OTP?';
			case 'resendOTP': return 'ขอรหัส OTP ใหม่';
			case 'pINCode': return 'รหัสผ่าน';
			case 'pinCodeIncorrectPleaseTryAgain': return 'รหัสผ่านไม่ถูกต้อง กรุณาลองใหม่';
			case 'changePincode': return 'เปลี่ยนรหัสผ่าน';
			case 'changePassword': return 'เปลี่ยนรหัสผ่าน';
			case 'enterCurrentPINCODE': return 'ใส่รหัสผ่านปัจจุบัน';
			case 'enterNewPINCODE': return 'ใส่รหัสผ่านใหม่';
			case 'enterTheNewPINCODEAgain': return 'ใส่รหัสผ่านใหม่อีกครั้ง';
			case 'notification': return 'การแจ้งเตือน';
			case 'usernameNotFound': return 'ข้อมูลไม่ถูกต้อง';
			case 'employeeCode': return 'รหัสพนักงาน';
			case 'idKyc': return 'ปชช';
			case 'yes': return 'ใช่';
			case 'no': return 'ไม่ใช่';
			case 'doYouHaveToDeleteIt': return 'คุณต้องการลบหรือไม่';
			case 'workDetail': return 'รายละเอียดงาน';
			case 'workingDay': return 'วันที่ทำงาน';
			case 'timeOffWork': return 'เวลาออกงาน';
			case 'workingRange': return 'ช่วงการทำงาน';
			case 'forgotAttendanceDetail': return 'รายละเอียดใบลืมรูดบัตร';
			case 'requestDetail': return 'ขอรายละเอียด';
			case 'doYouWantToSaveIt': return 'คุณต้องการบันทึกหรือไม่';
			case 'doYouWantToDisapprove': return 'คุณต้องการไม่อนุมัติหรือไม่';
			case 'save': return 'บันทึก';
			case 'writeSignatureToConfirm': return 'เขียนลายเซ็นเพื่อยืนยัน';
			case 'recommend': return 'แนะนำ';
			case 'reject': return 'ส่งกลับ';
			case 'dateOfDepartureAndReturn': return 'วันที่ไปและกลับ';
			case 'numberOfDays': return 'จำนวนวัน';
			case 'allowanceDay': return 'ค่าเบี้ยเลี้ยง/วัน';
			case 'days': return 'วัน';
			case 'placeToWork': return 'สถานที่ไปทำงาน';
			case 'baht': return 'บาท';
			case 'travelExpenseRequestForm': return 'ใบเบิกค่าเดินทาง';
			case 'successfullyChangedPINCode': return 'เปลี่ยน PIN code สำเร็จ';
			case 'close': return 'ปิด';
			case 'inspection': return 'การตรวจสอบ';
			case 'kYCDescription': return 'กรุณากรอกข้อมูลของท่านให้ครบถ้วนและถูกต้องตามข้อมูลจริงเนื่องจากระบบจะนำข้อมูลในส่วนนี้ใช้ในการยืนยันตัวบุคคลของท่านสำหรับเข้าใช้งานในระบบ';
			case 'oTPInvalid': return 'OTP ไม่ถูกต้อง';
			case 'setPINcode': return 'ตั้งค่ารหัสผ่าน';
			case 'anErrorWasFound': return 'พบข้อผิดพลาด';
			case 'requestHeader': return 'คำร้องขอ';
			case 'dateTxt': return 'วันที่';
			case 'purposeOfTravel': return 'วัตถุประสงค์ในการเดินทาง';
			case 'listText': return 'รายการ';
			case 'chooseWorkplace': return 'เลือกสถานที่ทำงาน';
			case 'travelExpenseDisbursementList': return 'รายการเบิกค่าเดินทาง';
			case 'chooseAnotherLocation': return 'ระบุสถานที่กรณีเป็นเลือกอื่นๆ';
			case 'departureDate': return 'วันที่ไป';
			case 'returnDate': return 'วันที่กลับ';
			case 'requestList': return 'รายการร้องขอ';
			case 'submitApprove': return 'ยืนยัน';
			case 'workingPeriod': return 'ระยะเวลาการทำงาน';
			case 'chooseWorkingPeriod': return 'เลือกช่วงเวลาการทำงาน';
			case 'doYouWantToSendItBack': return 'คุณต้องการส่งกลับหรือไม่';
			case 'doYouWantToSubmitApproval': return 'คุณต้องการส่งอนุมัติหรือไม่';
			case 'pleaseAddInformation': return 'กรุณาเพิ่มข้อมูล';
			default: return null;
		}
	}
}

extension on _StringsVn {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'loginToYourAccount': return 'Login to your Account';
			case 'username': return 'Username';
			case 'password': return 'Password';
			case 'login': return 'Login';
			case 'home': return 'Home';
			case 'leaveOnline': return 'Leave Online';
			case 'forgotAttendance': return 'Forgot Attendance';
			case 'travelAllowance': return 'Travel / Allowance';
			case 'epaySlip': return 'E-Pay Slip';
			case 'attendance': return 'Attendance';
			case 'role': return 'Role';
			case 'pms': return 'PMS';
			case 'performance': return 'Performance';
			case 'taskList': return 'TaskList';
			case 'viewAll': return 'ViewAll';
			case 'todo': return 'TODO';
			case 'doing': return 'DOING';
			case 'done': return 'DONE';
			case 'personal': return 'Personal';
			case 'personalInfo': return 'Personal Info';
			case 'roleAndResponsible': return 'Role and Responsible';
			case 'attendanceSummary': return 'Attendance Summary';
			case 'potential': return 'Potential';
			case 'nineBox': return '9 Box';
			case 'workingDetail': return 'WorkingDetail';
			case 'actualAbsentDay': return 'Actual Absent Day';
			case 'actualLeaveDay': return 'Actual Leave Day';
			case 'actualLateDay': return 'Actual Late Day';
			case 'actualWorkingDay': return 'Actual Working Day';
			case 'totalWorkingDay': return 'Total Working Day';
			case 'kpiType': return 'KPIs Type';
			case 'kpiAssessmentProportion': return 'KPIs Assessment Proportion';
			case 'competencyType': return 'Competency Type';
			case 'competencyList': return 'Competency List';
			case 'performanceAndPotential': return 'Performance &  Potential';
			case 'humanResource': return 'Human Resource';
			case 'timeAttendance': return 'Time Attendance';
			case 'leaveOnlineList': return 'Leave Online List';
			case 'to': return 'to';
			case 'remark': return 'Remark';
			case 'filter': return 'Filter';
			case 'createDate': return 'Create Date';
			case 'status': return 'Status';
			case 'leaveType': return 'Leave Type';
			case 'leaveDetail': return 'Leave Detail';
			case 'dateTime': return 'DateTime';
			case 'viewLeaveRemain': return 'View Leave Remain';
			case 'shiftName': return 'Shift Name';
			case 'leaveFormat': return 'Leave Format';
			case 'startTimeAndEndTime': return 'Start Time/End Time';
			case 'hour': return 'Hour';
			case 'minute': return 'minutes';
			case 'timeHour': return 'Time (Hour)';
			case 'totalTimeDay': return 'Total Time (Day)';
			case 'attachFIle': return 'Attach FIle';
			case 'submit': return 'Submit';
			case 'annualleave': return 'Annual leave';
			case 'leaveOverview': return 'Leave Overview';
			case 'month': return 'Month';
			case 'requestDate': return 'Request Date';
			case 'leaveDate': return 'Leave Date';
			case 'approval': return 'Approval';
			case 'monthPeriod': return 'Month Period';
			case 'actual': return 'Actual';
			case 'working': return 'Working';
			case 'day': return 'Day';
			case 'taskType': return 'Task Type';
			case 'all': return 'All';
			case 'leave': return 'Leave';
			case 'recieveDate': return 'Receive Date';
			case 'approve': return 'Approve';
			case 'notApprove': return 'Not Approve';
			case 'setting': return 'Setting';
			case 'changeLanguage': return 'Change Language';
			case 'personalInformation': return 'Personal Information';
			case 'picture': return 'Picture';
			case 'position': return 'Position';
			case 'bod': return 'BOD';
			case 'division': return 'Division';
			case 'department': return 'Department';
			case 'function': return 'Function';
			case 'subFunction': return 'Sub Function';
			case 'jobLevel': return 'JobLevel';
			case 'serviceYear': return 'Service Year (Y:M:D)';
			case 'menuHome': return 'Home';
			case 'menuPersonal': return 'Personal';
			case 'menuHr': return 'HR';
			case 'menuEFrom': return 'E-Form';
			case 'menuTask': return 'Task';
			case 'potentialAndPerformance': return 'Potential & Performance';
			case 'approveTask': return 'Approve Task';
			case 'dataNotFound': return 'Data not found';
			case 'loginSuccessful': return 'Login successful';
			case 'invalidLogin': return 'Invalid login';
			case 'usernameAndPasswordWereNotEntered': return 'Username and password were not entered';
			case 'loadingData': return 'Loading data';
			case 'submittingApproval': return 'Submitting approval';
			case 'wantToSubmitSpproval': return 'Want to submit approval?';
			case 'confirm': return 'Confirm';
			case 'cancel': return 'Cancel';
			case 'addAnAttachment': return 'Add an attachment';
			case 'addAnAttachmentDocument': return 'Add an attachment document';
			case 'addAnAttachmentPicture': return 'Add an attachment picture';
			case 'alreadyApproved': return 'Already approved';
			case 'notApproved': return 'Not approved';
			case 'approvedOrNot': return 'Approved or not?';
			case 'failedToSendApproval': return 'Failed to send approval';
			case 'approvalHasBeenSent': return 'Approval has been sent';
			case 'theFileSizeIsTooLarge': return 'The file size is too large';
			case 'downloadDocument': return 'Download document';
			case 'iAgreeToTheConditions': return 'I agree to the conditions';
			case 'chooseUpload': return 'Choose Upload';
			case 'takePhoto': return 'Take Photo';
			case 'document': return 'Document';
			case 'gallery': return 'Gallery';
			case 'createPINcode': return 'Create PIN code';
			case 'enterPINCode': return 'Please enter your pin code';
			case 'confirmPINCode': return 'Confirm PIN code';
			case 'pINCodeNotMatchPleaseTryAgain': return 'PIN code not match. Please try again';
			case 'doYouIntendToUseThisPINCode': return 'Do you intend to use this PIN code?';
			case 'employeeDetails': return 'Employee Details';
			case 'back': return 'Back';
			case 'pleaseFillInYourInformationCorrectly': return 'Please fill in your information correctly';
			case 'incorrectInformation': return 'Incorrect information';
			case 'employeeId': return 'Employee Code';
			case 'enterEmployeeID': return 'Enter Employee Code';
			case 'workStartDate': return 'Work start date';
			case 'iDCardNumber': return 'ID card number';
			case 'enterIDCardNumber': return 'Enter ID card number';
			case 'dayMonthYear': return 'Birthday';
			case 'iDcard': return 'ID Card';
			case 'birthday': return 'Birthday';
			case 'oTPConfirm': return 'OTP Confirm';
			case 'pleaseEnterYourVerificationCode': return 'The OTP code has been sent to';
			case 'pleaseEnterTheInternalCode': return 'Your OTP code is valid for';
			case 'theSpecifiedTimeHasExpiredPleaseGetNewCode': return 'Time expired. Please get a new code';
			case 'youDidNotReceiveAnOTPcode': return 'Didnt receive OTP code?';
			case 'resendOTP': return 'Re-send OTP';
			case 'pINCode': return 'PIN code';
			case 'pinCodeIncorrectPleaseTryAgain': return 'PIN code is incorrect. Please try again';
			case 'changePincode': return 'Change PIN code';
			case 'changePassword': return 'Change Password';
			case 'enterCurrentPINCODE': return 'Current PIN code';
			case 'enterNewPINCODE': return 'New PIN code';
			case 'enterTheNewPINCODEAgain': return 'Confirm new PIN code';
			case 'notification': return 'Notification';
			case 'usernameNotFound': return 'Username not found';
			case 'employeeCode': return 'Employee Code';
			case 'idKyc': return 'ID Card';
			case 'yes': return 'Yes';
			case 'no': return 'No';
			case 'doYouHaveToDeleteIt': return 'Do you have to delete it?';
			case 'workDetail': return 'Work Detail';
			case 'workingDay': return 'Working day';
			case 'timeOffWork': return 'Time off work';
			case 'workingRange': return 'Working range';
			case 'forgotAttendanceDetail': return 'Forgot Attendance Detail';
			case 'requestDetail': return 'Request Detail';
			case 'doYouWantToSaveIt': return 'Do you want to save it?';
			case 'doYouWantToDisapprove': return 'Do you want to disapprove?';
			case 'save': return 'Save';
			case 'writeSignatureToConfirm': return 'Write a signature to confirm';
			case 'recommend': return 'Recommend';
			case 'reject': return 'Reject';
			case 'dateOfDepartureAndReturn': return 'Date of departure and return';
			case 'numberOfDays': return 'Number of days';
			case 'allowanceDay': return 'Allowance/Day';
			case 'days': return 'days';
			case 'placeToWork': return 'Place to work';
			case 'baht': return 'Baht';
			case 'travelExpenseRequestForm': return 'Travel expense request form';
			case 'successfullyChangedPINCode': return 'Successfully changed PIN code';
			case 'close': return 'Close';
			case 'inspection': return 'Inspection';
			case 'kYCDescription': return 'Please fill in your information completely and correctly as the system will use this information to confirm your identity for use in the system.';
			case 'oTPInvalid': return 'OTP invalid';
			case 'setPINcode': return 'Set PIN code';
			case 'anErrorWasFound': return 'An error was found';
			case 'requestHeader': return 'Request Header';
			case 'dateTxt': return 'Date';
			case 'purposeOfTravel': return 'Purpose of travel';
			case 'listText': return 'List';
			case 'chooseWorkplace': return 'Choose a workplace';
			case 'travelExpenseDisbursementList': return 'Travel expense disbursement list';
			case 'chooseAnotherLocation': return 'Choose another location';
			case 'departureDate': return 'Departure date';
			case 'returnDate': return 'Return date';
			case 'requestList': return 'Request List';
			case 'submitApprove': return 'Submit';
			case 'workingPeriod': return 'Working period';
			case 'chooseWorkingPeriod': return 'Choose working period';
			case 'doYouWantToSendItBack': return 'Do you want to send it back';
			case 'doYouWantToSubmitApproval': return 'Do you want to submit approval?';
			case 'pleaseAddInformation': return 'Please add information';
			default: return null;
		}
	}
}
