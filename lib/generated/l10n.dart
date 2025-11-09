// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Mutual Trust Bank PLC`
  String get title {
    return Intl.message(
      'Mutual Trust Bank PLC',
      name: 'title',
      desc: '',
      args: [],
    );
  }

  /// `Version: 1.0.0`
  String get version {
    return Intl.message(
      'Version: 1.0.0',
      name: 'version',
      desc: '',
      args: [],
    );
  }

  /// `@Copyright, Mutual Trust Bank Limited`
  String get copy_right {
    return Intl.message(
      '@Copyright, Mutual Trust Bank Limited',
      name: 'copy_right',
      desc: '',
      args: [],
    );
  }

  /// `Error while loading data. Please try again.`
  String get error {
    return Intl.message(
      'Error while loading data. Please try again.',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `Apply Now`
  String get apply_now {
    return Intl.message(
      'Apply Now',
      name: 'apply_now',
      desc: '',
      args: [],
    );
  }

  /// `Required Documents`
  String get required_documents {
    return Intl.message(
      'Required Documents',
      name: 'required_documents',
      desc: '',
      args: [],
    );
  }

  /// `Keep ready below documents`
  String get keep_ready_documents {
    return Intl.message(
      'Keep ready below documents',
      name: 'keep_ready_documents',
      desc: '',
      args: [],
    );
  }

  /// `Account Opening System`
  String get accOpenSystem {
    return Intl.message(
      'Account Opening System',
      name: 'accOpenSystem',
      desc: '',
      args: [],
    );
  }

  /// `You are now applying for`
  String get accOpenSystemDetail {
    return Intl.message(
      'You are now applying for',
      name: 'accOpenSystemDetail',
      desc: '',
      args: [],
    );
  }

  /// ` MTB Simple Account`
  String get mtb_simple_account {
    return Intl.message(
      ' MTB Simple Account',
      name: 'mtb_simple_account',
      desc: '',
      args: [],
    );
  }

  /// `Customer's contact information`
  String get cusContactInformation {
    return Intl.message(
      'Customer\'s contact information',
      name: 'cusContactInformation',
      desc: '',
      args: [],
    );
  }

  /// `Borrower's contact information`
  String get borrower_contact_info {
    return Intl.message(
      'Borrower\'s contact information',
      name: 'borrower_contact_info',
      desc: '',
      args: [],
    );
  }

  /// `Agent Login`
  String get agentContactInformation {
    return Intl.message(
      'Agent Login',
      name: 'agentContactInformation',
      desc: '',
      args: [],
    );
  }

  /// `Enter User ID`
  String get user_id {
    return Intl.message(
      'Enter User ID',
      name: 'user_id',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Agent's Mobile Number`
  String get agent_mobile_number {
    return Intl.message(
      'Agent\'s Mobile Number',
      name: 'agent_mobile_number',
      desc: '',
      args: [],
    );
  }

  /// `Hello`
  String get hello {
    return Intl.message(
      'Hello',
      name: 'hello',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select {
    return Intl.message(
      'Select',
      name: 'select',
      desc: '',
      args: [],
    );
  }

  /// `Select MFS`
  String get select_mfs {
    return Intl.message(
      'Select MFS',
      name: 'select_mfs',
      desc: '',
      args: [],
    );
  }

  /// `Log into your Agent Account`
  String get login_desc {
    return Intl.message(
      'Log into your Agent Account',
      name: 'login_desc',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get email {
    return Intl.message(
      'Email Address',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Enter Password`
  String get password {
    return Intl.message(
      'Enter Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Self Mode`
  String get self_mode {
    return Intl.message(
      'Self Mode',
      name: 'self_mode',
      desc: '',
      args: [],
    );
  }

  /// `MTB Products`
  String get mtb_products {
    return Intl.message(
      'MTB Products',
      name: 'mtb_products',
      desc: '',
      args: [],
    );
  }

  /// `Please authenticate by entering the OTP that has been sent to your Mobile Number`
  String get authenticationDetail {
    return Intl.message(
      'Please authenticate by entering the OTP that has been sent to your Mobile Number',
      name: 'authenticationDetail',
      desc: '',
      args: [],
    );
  }

  /// `One time password (OTP)`
  String get otp {
    return Intl.message(
      'One time password (OTP)',
      name: 'otp',
      desc: '',
      args: [],
    );
  }

  /// `OTP has been sent to your registered Mobile Number`
  String get otp_sent_to {
    return Intl.message(
      'OTP has been sent to your registered Mobile Number',
      name: 'otp_sent_to',
      desc: '',
      args: [],
    );
  }

  /// `OTP has been sent to your registered Email Address`
  String get otp_sent_to_email {
    return Intl.message(
      'OTP has been sent to your registered Email Address',
      name: 'otp_sent_to_email',
      desc: '',
      args: [],
    );
  }

  /// `OTP has been sent to your registered Mobile Number or Email Address`
  String get otp_sent_to_common {
    return Intl.message(
      'OTP has been sent to your registered Mobile Number or Email Address',
      name: 'otp_sent_to_common',
      desc: '',
      args: [],
    );
  }

  /// `OTP field can not be empty`
  String get otp_empty {
    return Intl.message(
      'OTP field can not be empty',
      name: 'otp_empty',
      desc: '',
      args: [],
    );
  }

  /// `Enter 6 digit OTP`
  String get sixDigitOtp {
    return Intl.message(
      'Enter 6 digit OTP',
      name: 'sixDigitOtp',
      desc: '',
      args: [],
    );
  }

  /// `The validation of the code will expire in `
  String get codeExpire {
    return Intl.message(
      'The validation of the code will expire in ',
      name: 'codeExpire',
      desc: '',
      args: [],
    );
  }

  /// `Field should not be empty.`
  String get fieldShouldNotBeEmpty {
    return Intl.message(
      'Field should not be empty.',
      name: 'fieldShouldNotBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Number`
  String get invalidNumber {
    return Intl.message(
      'Invalid Number',
      name: 'invalidNumber',
      desc: '',
      args: [],
    );
  }

  /// `Field required`
  String get field_required {
    return Intl.message(
      'Field required',
      name: 'field_required',
      desc: '',
      args: [],
    );
  }

  /// `Invalid NID`
  String get invalidNID {
    return Intl.message(
      'Invalid NID',
      name: 'invalidNID',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Email Address`
  String get invalidEmail {
    return Intl.message(
      'Invalid Email Address',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data format`
  String get invalidDataFormat {
    return Intl.message(
      'Invalid data format',
      name: 'invalidDataFormat',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data provided. Please try again`
  String get invalidFormValue {
    return Intl.message(
      'Invalid data provided. Please try again',
      name: 'invalidFormValue',
      desc: '',
      args: [],
    );
  }

  /// `Steps:`
  String get steps {
    return Intl.message(
      'Steps:',
      name: 'steps',
      desc: '',
      args: [],
    );
  }

  /// `Image of NID or Smart Card`
  String get imageOfNID {
    return Intl.message(
      'Image of NID or Smart Card',
      name: 'imageOfNID',
      desc: '',
      args: [],
    );
  }

  /// `NID Front side`
  String get nidFrontSide {
    return Intl.message(
      'NID Front side',
      name: 'nidFrontSide',
      desc: '',
      args: [],
    );
  }

  /// `NID Back side`
  String get nidBackSide {
    return Intl.message(
      'NID Back side',
      name: 'nidBackSide',
      desc: '',
      args: [],
    );
  }

  /// `NID`
  String get nid {
    return Intl.message(
      'NID',
      name: 'nid',
      desc: '',
      args: [],
    );
  }

  /// `Capture NID front and back image to proceed`
  String get nid_empty {
    return Intl.message(
      'Capture NID front and back image to proceed',
      name: 'nid_empty',
      desc: '',
      args: [],
    );
  }

  /// `Failed to process information. Capture NID to try again`
  String get nid_verfication_failed {
    return Intl.message(
      'Failed to process information. Capture NID to try again',
      name: 'nid_verfication_failed',
      desc: '',
      args: [],
    );
  }

  /// `National Identification Number (NID)`
  String get nation_id {
    return Intl.message(
      'National Identification Number (NID)',
      name: 'nation_id',
      desc: '',
      args: [],
    );
  }

  /// `Pension Scheme ID (PID)`
  String get pension_scheme_id {
    return Intl.message(
      'Pension Scheme ID (PID)',
      name: 'pension_scheme_id',
      desc: '',
      args: [],
    );
  }

  /// `Current Photo`
  String get existingImage {
    return Intl.message(
      'Current Photo',
      name: 'existingImage',
      desc: '',
      args: [],
    );
  }

  /// `Upload Image`
  String get uploadImage {
    return Intl.message(
      'Upload Image',
      name: 'uploadImage',
      desc: '',
      args: [],
    );
  }

  /// `Capture Photo`
  String get uploadPhoto {
    return Intl.message(
      'Capture Photo',
      name: 'uploadPhoto',
      desc: '',
      args: [],
    );
  }

  /// `Open Camera`
  String get openCamera {
    return Intl.message(
      'Open Camera',
      name: 'openCamera',
      desc: '',
      args: [],
    );
  }

  /// `Resize photo`
  String get cropper {
    return Intl.message(
      'Resize photo',
      name: 'cropper',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message(
      'Verify',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message(
      'Submit',
      name: 'submit',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get sign_in {
    return Intl.message(
      'Sign In',
      name: 'sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continue_text {
    return Intl.message(
      'Continue',
      name: 'continue_text',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `Please allow camera permission`
  String get camera_permission {
    return Intl.message(
      'Please allow camera permission',
      name: 'camera_permission',
      desc: '',
      args: [],
    );
  }

  /// `Please Fill/Correct (As Required)`
  String get please_fill {
    return Intl.message(
      'Please Fill/Correct (As Required)',
      name: 'please_fill',
      desc: '',
      args: [],
    );
  }

  /// `Personal Detail`
  String get employment_detail {
    return Intl.message(
      'Personal Detail',
      name: 'employment_detail',
      desc: '',
      args: [],
    );
  }

  /// `Income Information`
  String get income_info {
    return Intl.message(
      'Income Information',
      name: 'income_info',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message(
      'Gender',
      name: 'gender',
      desc: '',
      args: [],
    );
  }

  /// `Male`
  String get male {
    return Intl.message(
      'Male',
      name: 'male',
      desc: '',
      args: [],
    );
  }

  /// `Female`
  String get female {
    return Intl.message(
      'Female',
      name: 'female',
      desc: '',
      args: [],
    );
  }

  /// `Third Gender`
  String get third_gender {
    return Intl.message(
      'Third Gender',
      name: 'third_gender',
      desc: '',
      args: [],
    );
  }

  /// `Customer Name`
  String get customer_name {
    return Intl.message(
      'Customer Name',
      name: 'customer_name',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get date_birth {
    return Intl.message(
      'Date of Birth',
      name: 'date_birth',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message(
      'Date',
      name: 'date',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get amount {
    return Intl.message(
      'Amount',
      name: 'amount',
      desc: '',
      args: [],
    );
  }

  /// `Dont have sufficient amount.`
  String get invalid_balace {
    return Intl.message(
      'Dont have sufficient amount.',
      name: 'invalid_balace',
      desc: '',
      args: [],
    );
  }

  /// `Source`
  String get source {
    return Intl.message(
      'Source',
      name: 'source',
      desc: '',
      args: [],
    );
  }

  /// `No date Picked!`
  String get noDatePicked {
    return Intl.message(
      'No date Picked!',
      name: 'noDatePicked',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Date`
  String get invalidDate {
    return Intl.message(
      'Invalid Date',
      name: 'invalidDate',
      desc: '',
      args: [],
    );
  }

  /// `Country of Residence`
  String get country_residence {
    return Intl.message(
      'Country of Residence',
      name: 'country_residence',
      desc: '',
      args: [],
    );
  }

  /// `NID Card Number`
  String get nid_card {
    return Intl.message(
      'NID Card Number',
      name: 'nid_card',
      desc: '',
      args: [],
    );
  }

  /// `Father's Name (English)`
  String get father_name {
    return Intl.message(
      'Father\'s Name (English)',
      name: 'father_name',
      desc: '',
      args: [],
    );
  }

  /// `Mother's Name (English)`
  String get mother_name {
    return Intl.message(
      'Mother\'s Name (English)',
      name: 'mother_name',
      desc: '',
      args: [],
    );
  }

  /// `Spouse's Name (optional)`
  String get spouse_name {
    return Intl.message(
      'Spouse\'s Name (optional)',
      name: 'spouse_name',
      desc: '',
      args: [],
    );
  }

  /// `E-TIN Number (optional)`
  String get etin_number {
    return Intl.message(
      'E-TIN Number (optional)',
      name: 'etin_number',
      desc: '',
      args: [],
    );
  }

  /// `E-TIN Certificate`
  String get etin_certificate {
    return Intl.message(
      'E-TIN Certificate',
      name: 'etin_certificate',
      desc: '',
      args: [],
    );
  }

  /// `Upload Utility Bill`
  String get utility_bill {
    return Intl.message(
      'Upload Utility Bill',
      name: 'utility_bill',
      desc: '',
      args: [],
    );
  }

  /// `Utility Bill Optional`
  String get utility_bill_optional {
    return Intl.message(
      'Utility Bill Optional',
      name: 'utility_bill_optional',
      desc: '',
      args: [],
    );
  }

  /// `Employment Details`
  String get emp_details {
    return Intl.message(
      'Employment Details',
      name: 'emp_details',
      desc: '',
      args: [],
    );
  }

  /// `Occupation`
  String get occupation {
    return Intl.message(
      'Occupation',
      name: 'occupation',
      desc: '',
      args: [],
    );
  }

  /// `Choose File`
  String get choose_file {
    return Intl.message(
      'Choose File',
      name: 'choose_file',
      desc: '',
      args: [],
    );
  }

  /// `Professional`
  String get profession {
    return Intl.message(
      'Professional',
      name: 'profession',
      desc: '',
      args: [],
    );
  }

  /// `Business`
  String get business {
    return Intl.message(
      'Business',
      name: 'business',
      desc: '',
      args: [],
    );
  }

  /// `Name of the Organization`
  String get name_organization {
    return Intl.message(
      'Name of the Organization',
      name: 'name_organization',
      desc: '',
      args: [],
    );
  }

  /// `Designation`
  String get designation {
    return Intl.message(
      'Designation',
      name: 'designation',
      desc: '',
      args: [],
    );
  }

  /// `Select Profession`
  String get select_profesion {
    return Intl.message(
      'Select Profession',
      name: 'select_profesion',
      desc: '',
      args: [],
    );
  }

  /// `Select Organization`
  String get select_organization {
    return Intl.message(
      'Select Organization',
      name: 'select_organization',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Income`
  String get monthly_income {
    return Intl.message(
      'Monthly Income',
      name: 'monthly_income',
      desc: '',
      args: [],
    );
  }

  /// `Average Monthly Sales (Amount)`
  String get avg_monthly_sales {
    return Intl.message(
      'Average Monthly Sales (Amount)',
      name: 'avg_monthly_sales',
      desc: '',
      args: [],
    );
  }

  /// `Stock Amount`
  String get stock {
    return Intl.message(
      'Stock Amount',
      name: 'stock',
      desc: '',
      args: [],
    );
  }

  /// `Total Payable Amount`
  String get payable {
    return Intl.message(
      'Total Payable Amount',
      name: 'payable',
      desc: '',
      args: [],
    );
  }

  /// `Total Receivable Amount`
  String get receivable {
    return Intl.message(
      'Total Receivable Amount',
      name: 'receivable',
      desc: '',
      args: [],
    );
  }

  /// `Average Monthly Profit (Amount)`
  String get avg_monthly_profit {
    return Intl.message(
      'Average Monthly Profit (Amount)',
      name: 'avg_monthly_profit',
      desc: '',
      args: [],
    );
  }

  /// `I hereby proclaim that I have/had no overdue classified liability with any bank and/or Non-bank financial institution as sole obligor/joint obligor/guarantor in my own name or in my (full owned) company’s name or in the name of any partnership/sponsor director or in other person’s name or in the name(s) of company (s) owned by other(s).`
  String get no_loan_decleration {
    return Intl.message(
      'I hereby proclaim that I have/had no overdue classified liability with any bank and/or Non-bank financial institution as sole obligor/joint obligor/guarantor in my own name or in my (full owned) company’s name or in the name of any partnership/sponsor director or in other person’s name or in the name(s) of company (s) owned by other(s).',
      name: 'no_loan_decleration',
      desc: '',
      args: [],
    );
  }

  /// `I have checked the spelling of father's & mother's name`
  String get spelling_check {
    return Intl.message(
      'I have checked the spelling of father\'s & mother\'s name',
      name: 'spelling_check',
      desc: '',
      args: [],
    );
  }

  /// `Please Fill In Your`
  String get please_fill_in {
    return Intl.message(
      'Please Fill In Your',
      name: 'please_fill_in',
      desc: '',
      args: [],
    );
  }

  /// `Address Details`
  String get address_details {
    return Intl.message(
      'Address Details',
      name: 'address_details',
      desc: '',
      args: [],
    );
  }

  /// `NID Address`
  String get nid_address {
    return Intl.message(
      'NID Address',
      name: 'nid_address',
      desc: '',
      args: [],
    );
  }

  /// `Present Address`
  String get present_address {
    return Intl.message(
      'Present Address',
      name: 'present_address',
      desc: '',
      args: [],
    );
  }

  /// `Permanent Address`
  String get permanent_address {
    return Intl.message(
      'Permanent Address',
      name: 'permanent_address',
      desc: '',
      args: [],
    );
  }

  /// `Communication Address`
  String get communication_address {
    return Intl.message(
      'Communication Address',
      name: 'communication_address',
      desc: '',
      args: [],
    );
  }

  /// `Business Address`
  String get office_address {
    return Intl.message(
      'Business Address',
      name: 'office_address',
      desc: '',
      args: [],
    );
  }

  /// `Village/Town/Road/House/Flat`
  String get village_town {
    return Intl.message(
      'Village/Town/Road/House/Flat',
      name: 'village_town',
      desc: '',
      args: [],
    );
  }

  /// `(Example: For metropolitan area: Flat: 3B,House: 294, Road: 32 For Rural area: Care of Md. Shafiqul Alam, Village: Mithamoin) House 511`
  String get village_town_example {
    return Intl.message(
      '(Example: For metropolitan area: Flat: 3B,House: 294, Road: 32 For Rural area: Care of Md. Shafiqul Alam, Village: Mithamoin) House 511',
      name: 'village_town_example',
      desc: '',
      args: [],
    );
  }

  /// `Sector/Union Parishad/Block/Others`
  String get sector_union {
    return Intl.message(
      'Sector/Union Parishad/Block/Others',
      name: 'sector_union',
      desc: '',
      args: [],
    );
  }

  /// `(Example: For metropolitan: Block: B, Sector: 8 For Rural area: Union : Laxmipur)`
  String get sector_union_example {
    return Intl.message(
      '(Example: For metropolitan: Block: B, Sector: 8 For Rural area: Union : Laxmipur)',
      name: 'sector_union_example',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `State/Division`
  String get state {
    return Intl.message(
      'State/Division',
      name: 'state',
      desc: '',
      args: [],
    );
  }

  /// `City/District`
  String get district {
    return Intl.message(
      'City/District',
      name: 'district',
      desc: '',
      args: [],
    );
  }

  /// `Thana/Upazila`
  String get thana {
    return Intl.message(
      'Thana/Upazila',
      name: 'thana',
      desc: '',
      args: [],
    );
  }

  /// `Post Office`
  String get post_office {
    return Intl.message(
      'Post Office',
      name: 'post_office',
      desc: '',
      args: [],
    );
  }

  /// `Permanent address same as Present address`
  String get address_check {
    return Intl.message(
      'Permanent address same as Present address',
      name: 'address_check',
      desc: '',
      args: [],
    );
  }

  /// `Prefferred Communication Address`
  String get preffered_communication_address {
    return Intl.message(
      'Prefferred Communication Address',
      name: 'preffered_communication_address',
      desc: '',
      args: [],
    );
  }

  /// `Prefferred Office Address`
  String get preffered_office_address {
    return Intl.message(
      'Prefferred Office Address',
      name: 'preffered_office_address',
      desc: '',
      args: [],
    );
  }

  /// `Present`
  String get present {
    return Intl.message(
      'Present',
      name: 'present',
      desc: '',
      args: [],
    );
  }

  /// `Permanent`
  String get permanent {
    return Intl.message(
      'Permanent',
      name: 'permanent',
      desc: '',
      args: [],
    );
  }

  /// `None`
  String get none {
    return Intl.message(
      'None',
      name: 'none',
      desc: '',
      args: [],
    );
  }

  /// `Account Related & Other Facilities`
  String get account_related {
    return Intl.message(
      'Account Related & Other Facilities',
      name: 'account_related',
      desc: '',
      args: [],
    );
  }

  /// `Do you maintain any account or credit card with MTB`
  String get maintain_account {
    return Intl.message(
      'Do you maintain any account or credit card with MTB',
      name: 'maintain_account',
      desc: '',
      args: [],
    );
  }

  /// `Account / Card Number`
  String get account_acrd {
    return Intl.message(
      'Account / Card Number',
      name: 'account_acrd',
      desc: '',
      args: [],
    );
  }

  /// `Purpose of Opening Account`
  String get purpose_account {
    return Intl.message(
      'Purpose of Opening Account',
      name: 'purpose_account',
      desc: '',
      args: [],
    );
  }

  /// `Preferred Branch`
  String get preferred_branch {
    return Intl.message(
      'Preferred Branch',
      name: 'preferred_branch',
      desc: '',
      args: [],
    );
  }

  /// `Account Type`
  String get account_type {
    return Intl.message(
      'Account Type',
      name: 'account_type',
      desc: '',
      args: [],
    );
  }

  /// `E-Statement`
  String get e_statement {
    return Intl.message(
      'E-Statement',
      name: 'e_statement',
      desc: '',
      args: [],
    );
  }

  /// `SMS Banking`
  String get sms_banking {
    return Intl.message(
      'SMS Banking',
      name: 'sms_banking',
      desc: '',
      args: [],
    );
  }

  /// `Debit Card`
  String get debit_card {
    return Intl.message(
      'Debit Card',
      name: 'debit_card',
      desc: '',
      args: [],
    );
  }

  /// `(Debit Card Mandatory)`
  String get debit_card_mendatory {
    return Intl.message(
      '(Debit Card Mandatory)',
      name: 'debit_card_mendatory',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Book`
  String get cheque_book {
    return Intl.message(
      'Cheque Book',
      name: 'cheque_book',
      desc: '',
      args: [],
    );
  }

  /// `Internet Banking`
  String get internet_banking {
    return Intl.message(
      'Internet Banking',
      name: 'internet_banking',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get ok {
    return Intl.message(
      'Ok',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Please Complete`
  String get please_complete {
    return Intl.message(
      'Please Complete',
      name: 'please_complete',
      desc: '',
      args: [],
    );
  }

  /// `FATCA Declaration`
  String get fatca_declaration {
    return Intl.message(
      'FATCA Declaration',
      name: 'fatca_declaration',
      desc: '',
      args: [],
    );
  }

  /// `Foreign Account Tax Compliance Act`
  String get foreign_act {
    return Intl.message(
      'Foreign Account Tax Compliance Act',
      name: 'foreign_act',
      desc: '',
      args: [],
    );
  }

  /// `Are you US Citizen`
  String get us_citizen {
    return Intl.message(
      'Are you US Citizen',
      name: 'us_citizen',
      desc: '',
      args: [],
    );
  }

  /// `Do you hold U.S. Green Card or is a lawful residence of the US`
  String get us_green_card {
    return Intl.message(
      'Do you hold U.S. Green Card or is a lawful residence of the US',
      name: 'us_green_card',
      desc: '',
      args: [],
    );
  }

  /// `Do you have a U.S. address (including P.O. Box) or U.S. phone number or U.S. e-mail address`
  String get us_address {
    return Intl.message(
      'Do you have a U.S. address (including P.O. Box) or U.S. phone number or U.S. e-mail address',
      name: 'us_address',
      desc: '',
      args: [],
    );
  }

  /// `Have you granted Power of Attorney to someone who has a U.S. address or U.S. phone number or U.S. e-mail address?`
  String get granted_power_attorney {
    return Intl.message(
      'Have you granted Power of Attorney to someone who has a U.S. address or U.S. phone number or U.S. e-mail address?',
      name: 'granted_power_attorney',
      desc: '',
      args: [],
    );
  }

  /// `Have you stayed in U.S. for 183 days during 3-year period including present year?`
  String get stayed_in_us {
    return Intl.message(
      'Have you stayed in U.S. for 183 days during 3-year period including present year?',
      name: 'stayed_in_us',
      desc: '',
      args: [],
    );
  }

  /// `Do you receive payments sourced from USA? That is Interest, Dividend, Rent, Payment for services (salaries) and any other Fixed Determinable Annual Periodical [FDAP] income.`
  String get payment_from_usa {
    return Intl.message(
      'Do you receive payments sourced from USA? That is Interest, Dividend, Rent, Payment for services (salaries) and any other Fixed Determinable Annual Periodical [FDAP] income.',
      name: 'payment_from_usa',
      desc: '',
      args: [],
    );
  }

  /// `DECLARATION`
  String get declaration {
    return Intl.message(
      'DECLARATION',
      name: 'declaration',
      desc: '',
      args: [],
    );
  }

  /// `I hereby acknowledge that the statement given above is true, accurate and complete to the best of my knowledge. If this statement is identified as false, I hereby consent MTB to treat the account as per the directions of FATCA. I hereby consent MTB`
  String get declaration_details {
    return Intl.message(
      'I hereby acknowledge that the statement given above is true, accurate and complete to the best of my knowledge. If this statement is identified as false, I hereby consent MTB to treat the account as per the directions of FATCA. I hereby consent MTB',
      name: 'declaration_details',
      desc: '',
      args: [],
    );
  }

  /// `Nominee Details`
  String get nominee_details {
    return Intl.message(
      'Nominee Details',
      name: 'nominee_details',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message(
      'Name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `Capture Nominee Photo`
  String get upload_nominee_photo {
    return Intl.message(
      'Capture Nominee Photo',
      name: 'upload_nominee_photo',
      desc: '',
      args: [],
    );
  }

  /// `Relationship Type`
  String get relationship_type {
    return Intl.message(
      'Relationship Type',
      name: 'relationship_type',
      desc: '',
      args: [],
    );
  }

  /// `Share Percentage`
  String get share_percentage {
    return Intl.message(
      'Share Percentage',
      name: 'share_percentage',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message(
      'Share',
      name: 'share',
      desc: '',
      args: [],
    );
  }

  /// `Invoice`
  String get download_invoice {
    return Intl.message(
      'Invoice',
      name: 'download_invoice',
      desc: '',
      args: [],
    );
  }

  /// `Is Nominee an account holder of MTB?`
  String get nominee_ac_mtb {
    return Intl.message(
      'Is Nominee an account holder of MTB?',
      name: 'nominee_ac_mtb',
      desc: '',
      args: [],
    );
  }

  /// `ID Document Type`
  String get document_type {
    return Intl.message(
      'ID Document Type',
      name: 'document_type',
      desc: '',
      args: [],
    );
  }

  /// `Nominee NID Number`
  String get nominee_nid {
    return Intl.message(
      'Nominee NID Number',
      name: 'nominee_nid',
      desc: '',
      args: [],
    );
  }

  /// `Upload Nominee ID Document`
  String get upload_nominee_document {
    return Intl.message(
      'Upload Nominee ID Document',
      name: 'upload_nominee_document',
      desc: '',
      args: [],
    );
  }

  /// `Nominee NID Upload`
  String get nominee_nid_upload {
    return Intl.message(
      'Nominee NID Upload',
      name: 'nominee_nid_upload',
      desc: '',
      args: [],
    );
  }

  /// `Browse`
  String get browse {
    return Intl.message(
      'Browse',
      name: 'browse',
      desc: '',
      args: [],
    );
  }

  /// `Nominee Address`
  String get nominee_address {
    return Intl.message(
      'Nominee Address',
      name: 'nominee_address',
      desc: '',
      args: [],
    );
  }

  /// `Note: To add more than one(1) nominee please contact branch`
  String get nominee_note {
    return Intl.message(
      'Note: To add more than one(1) nominee please contact branch',
      name: 'nominee_note',
      desc: '',
      args: [],
    );
  }

  /// `ADD`
  String get add {
    return Intl.message(
      'ADD',
      name: 'add',
      desc: '',
      args: [],
    );
  }

  /// `Nominee Name`
  String get nominee_name {
    return Intl.message(
      'Nominee Name',
      name: 'nominee_name',
      desc: '',
      args: [],
    );
  }

  /// `Percentage (%)`
  String get percentage {
    return Intl.message(
      'Percentage (%)',
      name: 'percentage',
      desc: '',
      args: [],
    );
  }

  /// `Action`
  String get action {
    return Intl.message(
      'Action',
      name: 'action',
      desc: '',
      args: [],
    );
  }

  /// `Capture Signature`
  String get capture_signature {
    return Intl.message(
      'Capture Signature',
      name: 'capture_signature',
      desc: '',
      args: [],
    );
  }

  /// `Capture NID`
  String get capture_nid {
    return Intl.message(
      'Capture NID',
      name: 'capture_nid',
      desc: '',
      args: [],
    );
  }

  /// `Capture Photo`
  String get capture_photo {
    return Intl.message(
      'Capture Photo',
      name: 'capture_photo',
      desc: '',
      args: [],
    );
  }

  /// `Applicant Signature as per NID`
  String get applicant_signature {
    return Intl.message(
      'Applicant Signature as per NID',
      name: 'applicant_signature',
      desc: '',
      args: [],
    );
  }

  /// `Total file size must not exceed 5MB`
  String get size_not_exceed {
    return Intl.message(
      'Total file size must not exceed 5MB',
      name: 'size_not_exceed',
      desc: '',
      args: [],
    );
  }

  /// `Upload`
  String get upload {
    return Intl.message(
      'Upload',
      name: 'upload',
      desc: '',
      args: [],
    );
  }

  /// `Terms And Conditions`
  String get terms_conditions {
    return Intl.message(
      'Terms And Conditions',
      name: 'terms_conditions',
      desc: '',
      args: [],
    );
  }

  /// `By clicking here, I state that I have read and understood the Terms and Conditions`
  String get terms_condition_agree {
    return Intl.message(
      'By clicking here, I state that I have read and understood the Terms and Conditions',
      name: 'terms_condition_agree',
      desc: '',
      args: [],
    );
  }

  /// `PRIVACY CONSENT`
  String get privacy_consent {
    return Intl.message(
      'PRIVACY CONSENT',
      name: 'privacy_consent',
      desc: '',
      args: [],
    );
  }

  /// `I/we hereby agree and consent to Mutual Trust Bank collecting using, processing and disclosing me/us and/or my/our shareholders, directors and authorised officers personal Information including and not hinted to sensitive personal data as stated in the application form and/or account opening form for the purposes`
  String get privacy_details {
    return Intl.message(
      'I/we hereby agree and consent to Mutual Trust Bank collecting using, processing and disclosing me/us and/or my/our shareholders, directors and authorised officers personal Information including and not hinted to sensitive personal data as stated in the application form and/or account opening form for the purposes',
      name: 'privacy_details',
      desc: '',
      args: [],
    );
  }

  /// `* Please refer to Mutual Trust Bank General Terms And Conditions for CASA`
  String get refer_casa {
    return Intl.message(
      '* Please refer to Mutual Trust Bank General Terms And Conditions for CASA',
      name: 'refer_casa',
      desc: '',
      args: [],
    );
  }

  /// `I have read and acknowledged`
  String get checkbox_agreement {
    return Intl.message(
      'I have read and acknowledged',
      name: 'checkbox_agreement',
      desc: '',
      args: [],
    );
  }

  /// `Loan Agreement`
  String get loan_agreement {
    return Intl.message(
      'Loan Agreement',
      name: 'loan_agreement',
      desc: '',
      args: [],
    );
  }

  /// `Congratulation`
  String get congratulation {
    return Intl.message(
      'Congratulation',
      name: 'congratulation',
      desc: '',
      args: [],
    );
  }

  /// `Day Light Loan`
  String get day_light_loan {
    return Intl.message(
      'Day Light Loan',
      name: 'day_light_loan',
      desc: '',
      args: [],
    );
  }

  /// `You are eligible for`
  String get loan_eligible {
    return Intl.message(
      'You are eligible for',
      name: 'loan_eligible',
      desc: '',
      args: [],
    );
  }

  /// `Eligible for maximum loan amount`
  String get max_loan_amount {
    return Intl.message(
      'Eligible for maximum loan amount',
      name: 'max_loan_amount',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message(
      'Agree',
      name: 'agree',
      desc: '',
      args: [],
    );
  }

  /// `Disagree`
  String get disagree {
    return Intl.message(
      'Disagree',
      name: 'disagree',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message(
      'Success',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get failed {
    return Intl.message(
      'Failed',
      name: 'failed',
      desc: '',
      args: [],
    );
  }

  /// `Payment Successful`
  String get payment_success {
    return Intl.message(
      'Payment Successful',
      name: 'payment_success',
      desc: '',
      args: [],
    );
  }

  /// `Payment Failed`
  String get payment_failed {
    return Intl.message(
      'Payment Failed',
      name: 'payment_failed',
      desc: '',
      args: [],
    );
  }

  /// `KYC Completed`
  String get kyc_completed {
    return Intl.message(
      'KYC Completed',
      name: 'kyc_completed',
      desc: '',
      args: [],
    );
  }

  /// `Profile created Successfully`
  String get profile_created_successfully {
    return Intl.message(
      'Profile created Successfully',
      name: 'profile_created_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Update Profile`
  String get update_profile {
    return Intl.message(
      'Update Profile',
      name: 'update_profile',
      desc: '',
      args: [],
    );
  }

  /// `Loan Information`
  String get loan_info {
    return Intl.message(
      'Loan Information',
      name: 'loan_info',
      desc: '',
      args: [],
    );
  }

  /// `Now you are eligible to request new loan for your business`
  String get new_loan_eligible {
    return Intl.message(
      'Now you are eligible to request new loan for your business',
      name: 'new_loan_eligible',
      desc: '',
      args: [],
    );
  }

  /// `Fund Transfer`
  String get req_new_loan {
    return Intl.message(
      'Fund Transfer',
      name: 'req_new_loan',
      desc: '',
      args: [],
    );
  }

  /// `Please you NID within the frame`
  String get place_nid {
    return Intl.message(
      'Please you NID within the frame',
      name: 'place_nid',
      desc: '',
      args: [],
    );
  }

  /// `Loan A/C No.`
  String get loan_ac_no {
    return Intl.message(
      'Loan A/C No.',
      name: 'loan_ac_no',
      desc: '',
      args: [],
    );
  }

  /// `Loan Status`
  String get loan_status {
    return Intl.message(
      'Loan Status',
      name: 'loan_status',
      desc: '',
      args: [],
    );
  }

  /// `Available Limit`
  String get available_limit {
    return Intl.message(
      'Available Limit',
      name: 'available_limit',
      desc: '',
      args: [],
    );
  }

  /// `Total limit`
  String get total_limit {
    return Intl.message(
      'Total limit',
      name: 'total_limit',
      desc: '',
      args: [],
    );
  }

  /// `Total amount`
  String get total_amount {
    return Intl.message(
      'Total amount',
      name: 'total_amount',
      desc: '',
      args: [],
    );
  }

  /// `Due amount`
  String get due_amount {
    return Intl.message(
      'Due amount',
      name: 'due_amount',
      desc: '',
      args: [],
    );
  }

  /// `Required Amount`
  String get required_amt {
    return Intl.message(
      'Required Amount',
      name: 'required_amt',
      desc: '',
      args: [],
    );
  }

  /// `Service Charge`
  String get service_charge {
    return Intl.message(
      'Service Charge',
      name: 'service_charge',
      desc: '',
      args: [],
    );
  }

  /// `Request Loan`
  String get request_loan {
    return Intl.message(
      'Request Loan',
      name: 'request_loan',
      desc: '',
      args: [],
    );
  }

  /// `VAT`
  String get vat {
    return Intl.message(
      'VAT',
      name: 'vat',
      desc: '',
      args: [],
    );
  }

  /// `Total withdrawn`
  String get total_withdrawn {
    return Intl.message(
      'Total withdrawn',
      name: 'total_withdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Request Place Successfully`
  String get loan_request_success {
    return Intl.message(
      'Request Place Successfully',
      name: 'loan_request_success',
      desc: '',
      args: [],
    );
  }

  /// `Your request for a Loan has been placed Successfully. We will let you know upon confirmation.`
  String get loan_request_placed {
    return Intl.message(
      'Your request for a Loan has been placed Successfully. We will let you know upon confirmation.',
      name: 'loan_request_placed',
      desc: '',
      args: [],
    );
  }

  /// `New Transfer`
  String get apply_new_loan {
    return Intl.message(
      'New Transfer',
      name: 'apply_new_loan',
      desc: '',
      args: [],
    );
  }

  /// `Fund Transfer History`
  String get loan_history {
    return Intl.message(
      'Fund Transfer History',
      name: 'loan_history',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load information. Please try again`
  String get failed_load_info {
    return Intl.message(
      'Failed to load information. Please try again',
      name: 'failed_load_info',
      desc: '',
      args: [],
    );
  }

  /// `Unable to process data. Please try again`
  String get failed_process {
    return Intl.message(
      'Unable to process data. Please try again',
      name: 'failed_process',
      desc: '',
      args: [],
    );
  }

  /// `Unable to download report. Please try again`
  String get failed_report_download {
    return Intl.message(
      'Unable to download report. Please try again',
      name: 'failed_report_download',
      desc: '',
      args: [],
    );
  }

  /// `Transfer From`
  String get transfer_from {
    return Intl.message(
      'Transfer From',
      name: 'transfer_from',
      desc: '',
      args: [],
    );
  }

  /// `Transfer To`
  String get transfer_to {
    return Intl.message(
      'Transfer To',
      name: 'transfer_to',
      desc: '',
      args: [],
    );
  }

  /// `Available Balance`
  String get available_balance {
    return Intl.message(
      'Available Balance',
      name: 'available_balance',
      desc: '',
      args: [],
    );
  }

  /// `Internet connectivity is not available`
  String get no_internet {
    return Intl.message(
      'Internet connectivity is not available',
      name: 'no_internet',
      desc: '',
      args: [],
    );
  }

  /// `I''ve Account or Credit Card with MTB`
  String get have_ac_card {
    return Intl.message(
      'I\'\'ve Account or Credit Card with MTB',
      name: 'have_ac_card',
      desc: '',
      args: [],
    );
  }

  /// `Prepaid Card`
  String get prepaid_card {
    return Intl.message(
      'Prepaid Card',
      name: 'prepaid_card',
      desc: '',
      args: [],
    );
  }

  /// `I want to have a MTB Prepaid Card`
  String get want_mtb_prepaid_card {
    return Intl.message(
      'I want to have a MTB Prepaid Card',
      name: 'want_mtb_prepaid_card',
      desc: '',
      args: [],
    );
  }

  /// `I want to have a Co-branded Card`
  String get want_mtb_co_branded_card {
    return Intl.message(
      'I want to have a Co-branded Card',
      name: 'want_mtb_co_branded_card',
      desc: '',
      args: [],
    );
  }

  /// `Institutes`
  String get institutes {
    return Intl.message(
      'Institutes',
      name: 'institutes',
      desc: '',
      args: [],
    );
  }

  /// `Tuition Fee`
  String get tuition_fee {
    return Intl.message(
      'Tuition Fee',
      name: 'tuition_fee',
      desc: '',
      args: [],
    );
  }

  /// `Tuition fee Payment`
  String get tuition_fee_payment {
    return Intl.message(
      'Tuition fee Payment',
      name: 'tuition_fee_payment',
      desc: '',
      args: [],
    );
  }

  /// `Insurance`
  String get insurance {
    return Intl.message(
      'Insurance',
      name: 'insurance',
      desc: '',
      args: [],
    );
  }

  /// `Insurance Scheme Payment`
  String get insurance_payment {
    return Intl.message(
      'Insurance Scheme Payment',
      name: 'insurance_payment',
      desc: '',
      args: [],
    );
  }

  /// `Select Payment Source`
  String get select_payment_source {
    return Intl.message(
      'Select Payment Source',
      name: 'select_payment_source',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get account {
    return Intl.message(
      'Account',
      name: 'account',
      desc: '',
      args: [],
    );
  }

  /// `Card`
  String get card {
    return Intl.message(
      'Card',
      name: 'card',
      desc: '',
      args: [],
    );
  }

  /// `Card Details`
  String get card_detail {
    return Intl.message(
      'Card Details',
      name: 'card_detail',
      desc: '',
      args: [],
    );
  }

  /// `Available Cards`
  String get available_cards {
    return Intl.message(
      'Available Cards',
      name: 'available_cards',
      desc: '',
      args: [],
    );
  }

  /// `Invoice ID`
  String get invoice_id {
    return Intl.message(
      'Invoice ID',
      name: 'invoice_id',
      desc: '',
      args: [],
    );
  }

  /// `Enter Invoice ID`
  String get enter_invoice_id {
    return Intl.message(
      'Enter Invoice ID',
      name: 'enter_invoice_id',
      desc: '',
      args: [],
    );
  }

  /// `Payment Amount`
  String get payment_amount {
    return Intl.message(
      'Payment Amount',
      name: 'payment_amount',
      desc: '',
      args: [],
    );
  }

  /// `Remarks (Optional)`
  String get remarks {
    return Intl.message(
      'Remarks (Optional)',
      name: 'remarks',
      desc: '',
      args: [],
    );
  }

  /// `Max 20 Characters`
  String get write_remarks {
    return Intl.message(
      'Max 20 Characters',
      name: 'write_remarks',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get payment {
    return Intl.message(
      'Payment',
      name: 'payment',
      desc: '',
      args: [],
    );
  }

  /// `Payment Policy`
  String get payment_policy {
    return Intl.message(
      'Payment Policy',
      name: 'payment_policy',
      desc: '',
      args: [],
    );
  }

  /// `Select Source Type`
  String get source_type {
    return Intl.message(
      'Select Source Type',
      name: 'source_type',
      desc: '',
      args: [],
    );
  }

  /// `Select Destination Type`
  String get destination_type {
    return Intl.message(
      'Select Destination Type',
      name: 'destination_type',
      desc: '',
      args: [],
    );
  }

  /// `Source Account/Card Selection`
  String get source_selection_level {
    return Intl.message(
      'Source Account/Card Selection',
      name: 'source_selection_level',
      desc: '',
      args: [],
    );
  }

  /// `Destination Account/Card Selection`
  String get destination_selection_level {
    return Intl.message(
      'Destination Account/Card Selection',
      name: 'destination_selection_level',
      desc: '',
      args: [],
    );
  }

  /// `Select Source Account`
  String get source_account_selection {
    return Intl.message(
      'Select Source Account',
      name: 'source_account_selection',
      desc: '',
      args: [],
    );
  }

  /// `Destination Account Selection`
  String get destination_account_selection {
    return Intl.message(
      'Destination Account Selection',
      name: 'destination_account_selection',
      desc: '',
      args: [],
    );
  }

  /// `Card Selection`
  String get card_selection {
    return Intl.message(
      'Card Selection',
      name: 'card_selection',
      desc: '',
      args: [],
    );
  }

  /// `Select Payment Currency`
  String get select_payment_currency {
    return Intl.message(
      'Select Payment Currency',
      name: 'select_payment_currency',
      desc: '',
      args: [],
    );
  }

  /// `Own Account/Card Transfer`
  String get own_account_card_transfer {
    return Intl.message(
      'Own Account/Card Transfer',
      name: 'own_account_card_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Other MTB Account/Card Transfer`
  String get other_mtb_account_card_transfer {
    return Intl.message(
      'Other MTB Account/Card Transfer',
      name: 'other_mtb_account_card_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Transfer`
  String get transfer {
    return Intl.message(
      'Transfer',
      name: 'transfer',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Amount`
  String get transfer_amount {
    return Intl.message(
      'Transfer Amount',
      name: 'transfer_amount',
      desc: '',
      args: [],
    );
  }

  /// `Enter Amount`
  String get enter_amount {
    return Intl.message(
      'Enter Amount',
      name: 'enter_amount',
      desc: '',
      args: [],
    );
  }

  /// `Make Payment`
  String get make_payment {
    return Intl.message(
      'Make Payment',
      name: 'make_payment',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get balance {
    return Intl.message(
      'Balance',
      name: 'balance',
      desc: '',
      args: [],
    );
  }

  /// `Paying To`
  String get paying_to {
    return Intl.message(
      'Paying To',
      name: 'paying_to',
      desc: '',
      args: [],
    );
  }

  /// `Payment Type`
  String get payment_type {
    return Intl.message(
      'Payment Type',
      name: 'payment_type',
      desc: '',
      args: [],
    );
  }

  /// `Select Source Account/Card`
  String get select_source_acc_card {
    return Intl.message(
      'Select Source Account/Card',
      name: 'select_source_acc_card',
      desc: '',
      args: [],
    );
  }

  /// `Select Payment Standard`
  String get select_payment_standard {
    return Intl.message(
      'Select Payment Standard',
      name: 'select_payment_standard',
      desc: '',
      args: [],
    );
  }

  /// `Select Destination Account/Card`
  String get select_destination_acc_card {
    return Intl.message(
      'Select Destination Account/Card',
      name: 'select_destination_acc_card',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive OTP?`
  String get not_received_otp {
    return Intl.message(
      'Didn\'t receive OTP?',
      name: 'not_received_otp',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend {
    return Intl.message(
      'Resend',
      name: 'resend',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Success`
  String get transfer_success {
    return Intl.message(
      'Transfer Success',
      name: 'transfer_success',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Failed`
  String get transfer_failed {
    return Intl.message(
      'Transfer Failed',
      name: 'transfer_failed',
      desc: '',
      args: [],
    );
  }

  /// `Currently Card to Card Trnx Not Available`
  String get transaction_not_possible {
    return Intl.message(
      'Currently Card to Card Trnx Not Available',
      name: 'transaction_not_possible',
      desc: '',
      args: [],
    );
  }

  /// `View balance`
  String get tap_for_balance {
    return Intl.message(
      'View balance',
      name: 'tap_for_balance',
      desc: '',
      args: [],
    );
  }

  /// `Currency`
  String get currency {
    return Intl.message(
      'Currency',
      name: 'currency',
      desc: '',
      args: [],
    );
  }

  /// `BDT`
  String get currency_bdt {
    return Intl.message(
      'BDT',
      name: 'currency_bdt',
      desc: '',
      args: [],
    );
  }

  /// `USD`
  String get currency_usd {
    return Intl.message(
      'USD',
      name: 'currency_usd',
      desc: '',
      args: [],
    );
  }

  /// `Limit`
  String get limit {
    return Intl.message(
      'Limit',
      name: 'limit',
      desc: '',
      args: [],
    );
  }

  /// `Current Information`
  String get current_info {
    return Intl.message(
      'Current Information',
      name: 'current_info',
      desc: '',
      args: [],
    );
  }

  /// `Statement Date Information`
  String get statement_info {
    return Intl.message(
      'Statement Date Information',
      name: 'statement_info',
      desc: '',
      args: [],
    );
  }

  /// `Available Amount`
  String get available_amount {
    return Intl.message(
      'Available Amount',
      name: 'available_amount',
      desc: '',
      args: [],
    );
  }

  /// `Minimum Payment Due`
  String get minimum_payment_due {
    return Intl.message(
      'Minimum Payment Due',
      name: 'minimum_payment_due',
      desc: '',
      args: [],
    );
  }

  /// `Due Date`
  String get due_date {
    return Intl.message(
      'Due Date',
      name: 'due_date',
      desc: '',
      args: [],
    );
  }

  /// `Statement Date`
  String get statement_date {
    return Intl.message(
      'Statement Date',
      name: 'statement_date',
      desc: '',
      args: [],
    );
  }

  /// `Available Limit BDT`
  String get available_limit_bdt {
    return Intl.message(
      'Available Limit BDT',
      name: 'available_limit_bdt',
      desc: '',
      args: [],
    );
  }

  /// `Card Limit BDT`
  String get card_limit_bdt {
    return Intl.message(
      'Card Limit BDT',
      name: 'card_limit_bdt',
      desc: '',
      args: [],
    );
  }

  /// `Available Limit USD`
  String get available_limit_usd {
    return Intl.message(
      'Available Limit USD',
      name: 'available_limit_usd',
      desc: '',
      args: [],
    );
  }

  /// `Card Limit USD`
  String get card_limit_usd {
    return Intl.message(
      'Card Limit USD',
      name: 'card_limit_usd',
      desc: '',
      args: [],
    );
  }

  /// `Statement Outstanding Amount`
  String get statement_outstanding_amount {
    return Intl.message(
      'Statement Outstanding Amount',
      name: 'statement_outstanding_amount',
      desc: '',
      args: [],
    );
  }

  /// `Current Outstanding`
  String get current_outstanding {
    return Intl.message(
      'Current Outstanding',
      name: 'current_outstanding',
      desc: '',
      args: [],
    );
  }

  /// `International Transaction Facility`
  String get internation_transaction {
    return Intl.message(
      'International Transaction Facility',
      name: 'internation_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Detail`
  String get transaction_detail {
    return Intl.message(
      'Transaction Detail',
      name: 'transaction_detail',
      desc: '',
      args: [],
    );
  }

  /// `Foreign E-Commerce`
  String get foreign_c_com {
    return Intl.message(
      'Foreign E-Commerce',
      name: 'foreign_c_com',
      desc: '',
      args: [],
    );
  }

  /// `POS Transaction`
  String get pos_transaction {
    return Intl.message(
      'POS Transaction',
      name: 'pos_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Contactless`
  String get contactless {
    return Intl.message(
      'Contactless',
      name: 'contactless',
      desc: '',
      args: [],
    );
  }

  /// `Travel Quota`
  String get travel_quota {
    return Intl.message(
      'Travel Quota',
      name: 'travel_quota',
      desc: '',
      args: [],
    );
  }

  /// `No of POS Transaction (Daily)`
  String get no_pos_transaction {
    return Intl.message(
      'No of POS Transaction (Daily)',
      name: 'no_pos_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Amount of POS Transaction (Per Txn)`
  String get amount_pos_transaction {
    return Intl.message(
      'Amount of POS Transaction (Per Txn)',
      name: 'amount_pos_transaction',
      desc: '',
      args: [],
    );
  }

  /// `No. of E-Com Transaction(USD) [Daily]`
  String get no_e_com_transaction {
    return Intl.message(
      'No. of E-Com Transaction(USD) [Daily]',
      name: 'no_e_com_transaction',
      desc: '',
      args: [],
    );
  }

  /// `No. of E-Com Transaction(USD) [ANNUALLY]`
  String get no_e_com_transaction_annual {
    return Intl.message(
      'No. of E-Com Transaction(USD) [ANNUALLY]',
      name: 'no_e_com_transaction_annual',
      desc: '',
      args: [],
    );
  }

  /// `Amount of E-Com Transaction(USD) [Daily]`
  String get amount_e_com_transaction {
    return Intl.message(
      'Amount of E-Com Transaction(USD) [Daily]',
      name: 'amount_e_com_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Amount of E-Com Transaction(USD) [ANNUALLY]`
  String get amount_e_com_transaction_annual {
    return Intl.message(
      'Amount of E-Com Transaction(USD) [ANNUALLY]',
      name: 'amount_e_com_transaction_annual',
      desc: '',
      args: [],
    );
  }

  /// `Amount of Per Transaction(USD) [Daily]`
  String get amount_e_com_per_transaction {
    return Intl.message(
      'Amount of Per Transaction(USD) [Daily]',
      name: 'amount_e_com_per_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Equivalent BDT`
  String get equivalent_bdt {
    return Intl.message(
      'Equivalent BDT',
      name: 'equivalent_bdt',
      desc: '',
      args: [],
    );
  }

  /// `SKIP`
  String get skip {
    return Intl.message(
      'SKIP',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Note`
  String get note {
    return Intl.message(
      'Note',
      name: 'note',
      desc: '',
      args: [],
    );
  }

  /// `Above mentioned limits also apply to local E-com transaction`
  String get card_note {
    return Intl.message(
      'Above mentioned limits also apply to local E-com transaction',
      name: 'card_note',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient Balance`
  String get available_balance_warning_msg {
    return Intl.message(
      'Insufficient Balance',
      name: 'available_balance_warning_msg',
      desc: '',
      args: [],
    );
  }

  /// `Can not transfer zero balance`
  String get zero_balance_warning_msg {
    return Intl.message(
      'Can not transfer zero balance',
      name: 'zero_balance_warning_msg',
      desc: '',
      args: [],
    );
  }

  /// `Your international online transaction facility will remain open for up to USD 300 (or equivalent) per transaction for any valid purchase. For transaction or higher amount in permissible areas, please call 16219 or +880 96040 16219.`
  String get card_usd_note {
    return Intl.message(
      'Your international online transaction facility will remain open for up to USD 300 (or equivalent) per transaction for any valid purchase. For transaction or higher amount in permissible areas, please call 16219 or +880 96040 16219.',
      name: 'card_usd_note',
      desc: '',
      args: [],
    );
  }

  /// `Select Statement Month & Year`
  String get select_month_year {
    return Intl.message(
      'Select Statement Month & Year',
      name: 'select_month_year',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message(
      'Month',
      name: 'month',
      desc: '',
      args: [],
    );
  }

  /// `Year`
  String get year {
    return Intl.message(
      'Year',
      name: 'year',
      desc: '',
      args: [],
    );
  }

  /// `View`
  String get view {
    return Intl.message(
      'View',
      name: 'view',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get donwload {
    return Intl.message(
      'Download',
      name: 'donwload',
      desc: '',
      args: [],
    );
  }

  /// `Reward Points`
  String get reward_points {
    return Intl.message(
      'Reward Points',
      name: 'reward_points',
      desc: '',
      args: [],
    );
  }

  /// `Available Points`
  String get available_points {
    return Intl.message(
      'Available Points',
      name: 'available_points',
      desc: '',
      args: [],
    );
  }

  /// `Bonus Points`
  String get bonus_points {
    return Intl.message(
      'Bonus Points',
      name: 'bonus_points',
      desc: '',
      args: [],
    );
  }

  /// `Earned Points`
  String get earned_points {
    return Intl.message(
      'Earned Points',
      name: 'earned_points',
      desc: '',
      args: [],
    );
  }

  /// `Purchased Points`
  String get purchased_points {
    return Intl.message(
      'Purchased Points',
      name: 'purchased_points',
      desc: '',
      args: [],
    );
  }

  /// `Redeemed Points`
  String get redeemed_points {
    return Intl.message(
      'Redeemed Points',
      name: 'redeemed_points',
      desc: '',
      args: [],
    );
  }

  /// `Expired Points`
  String get expired_points {
    return Intl.message(
      'Expired Points',
      name: 'expired_points',
      desc: '',
      args: [],
    );
  }

  /// `Passport Endorsement`
  String get card_endorsment {
    return Intl.message(
      'Passport Endorsement',
      name: 'card_endorsment',
      desc: '',
      args: [],
    );
  }

  /// `Card Endorsement`
  String get endorse_pp {
    return Intl.message(
      'Card Endorsement',
      name: 'endorse_pp',
      desc: '',
      args: [],
    );
  }

  /// `Endorsement Amount`
  String get endorsement_limit {
    return Intl.message(
      'Endorsement Amount',
      name: 'endorsement_limit',
      desc: '',
      args: [],
    );
  }

  /// `Endorsement Expiry date`
  String get endorsement_expiry_date {
    return Intl.message(
      'Endorsement Expiry date',
      name: 'endorsement_expiry_date',
      desc: '',
      args: [],
    );
  }

  /// `Passport Expiry Date`
  String get passport_expiry_date {
    return Intl.message(
      'Passport Expiry Date',
      name: 'passport_expiry_date',
      desc: '',
      args: [],
    );
  }

  /// `Passport Issue Date`
  String get passport_issue_date {
    return Intl.message(
      'Passport Issue Date',
      name: 'passport_issue_date',
      desc: '',
      args: [],
    );
  }

  /// `Passport No`
  String get passport_no {
    return Intl.message(
      'Passport No',
      name: 'passport_no',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message(
      'Status',
      name: 'status',
      desc: '',
      args: [],
    );
  }

  /// `Not available`
  String get not_available {
    return Intl.message(
      'Not available',
      name: 'not_available',
      desc: '',
      args: [],
    );
  }

  /// `Enter Valid Receiver Acc/Card No`
  String get enter_receiver_acc_card_no {
    return Intl.message(
      'Enter Valid Receiver Acc/Card No',
      name: 'enter_receiver_acc_card_no',
      desc: '',
      args: [],
    );
  }

  /// `Receiver Account/Card Number`
  String get receiver_acc_card_no {
    return Intl.message(
      'Receiver Account/Card Number',
      name: 'receiver_acc_card_no',
      desc: '',
      args: [],
    );
  }

  /// `Select Receiver Beneficiary`
  String get select_receiver_beneficiary {
    return Intl.message(
      'Select Receiver Beneficiary',
      name: 'select_receiver_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `Not valid number`
  String get not_valid_number {
    return Intl.message(
      'Not valid number',
      name: 'not_valid_number',
      desc: '',
      args: [],
    );
  }

  /// `MFS Type`
  String get select_mfs_type {
    return Intl.message(
      'MFS Type',
      name: 'select_mfs_type',
      desc: '',
      args: [],
    );
  }

  /// `MFS Transfer`
  String get mfs_onetime_beneficiary_transfer {
    return Intl.message(
      'MFS Transfer',
      name: 'mfs_onetime_beneficiary_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Opening FDR`
  String get opening_fdr {
    return Intl.message(
      'Opening FDR',
      name: 'opening_fdr',
      desc: '',
      args: [],
    );
  }

  /// `Select Beneficiary`
  String get select_beneficiary {
    return Intl.message(
      'Select Beneficiary',
      name: 'select_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `No Beneficiary found`
  String get no_beneficiary {
    return Intl.message(
      'No Beneficiary found',
      name: 'no_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Tracker`
  String get transaction_tracker {
    return Intl.message(
      'Transaction Tracker',
      name: 'transaction_tracker',
      desc: '',
      args: [],
    );
  }

  /// `Your Monthly Expenses`
  String get monthly_transaction_tracker {
    return Intl.message(
      'Your Monthly Expenses',
      name: 'monthly_transaction_tracker',
      desc: '',
      args: [],
    );
  }

  /// `Tenor`
  String get tenor {
    return Intl.message(
      'Tenor',
      name: 'tenor',
      desc: '',
      args: [],
    );
  }

  /// `Loan Againts FDR & DPS`
  String get loan_againts_fdr_dps {
    return Intl.message(
      'Loan Againts FDR & DPS',
      name: 'loan_againts_fdr_dps',
      desc: '',
      args: [],
    );
  }

  /// `Select FDR OR DPS`
  String get select_fdr_dps {
    return Intl.message(
      'Select FDR OR DPS',
      name: 'select_fdr_dps',
      desc: '',
      args: [],
    );
  }

  /// `Interest Rate`
  String get interest_rate {
    return Intl.message(
      'Interest Rate',
      name: 'interest_rate',
      desc: '',
      args: [],
    );
  }

  /// `Total Pay`
  String get total_pay {
    return Intl.message(
      'Total Pay',
      name: 'total_pay',
      desc: '',
      args: [],
    );
  }

  /// `Loan Amount`
  String get loan_amount {
    return Intl.message(
      'Loan Amount',
      name: 'loan_amount',
      desc: '',
      args: [],
    );
  }

  /// `Enter A/C Opening Amount`
  String get account_open_amount {
    return Intl.message(
      'Enter A/C Opening Amount',
      name: 'account_open_amount',
      desc: '',
      args: [],
    );
  }

  /// `Amount should not cross the limit`
  String get amount_over_limit {
    return Intl.message(
      'Amount should not cross the limit',
      name: 'amount_over_limit',
      desc: '',
      args: [],
    );
  }

  /// `Failed to detect Liveness. Please try again`
  String get failed_detect_liveness {
    return Intl.message(
      'Failed to detect Liveness. Please try again',
      name: 'failed_detect_liveness',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get login_to {
    return Intl.message(
      'Log In',
      name: 'login_to',
      desc: '',
      args: [],
    );
  }

  /// `MTB Neo`
  String get login_detail {
    return Intl.message(
      'MTB Neo',
      name: 'login_detail',
      desc: '',
      args: [],
    );
  }

  /// `Open Account`
  String get open_account {
    return Intl.message(
      'Open Account',
      name: 'open_account',
      desc: '',
      args: [],
    );
  }

  /// `Total Interest`
  String get total_interest {
    return Intl.message(
      'Total Interest',
      name: 'total_interest',
      desc: '',
      args: [],
    );
  }

  /// `EMI Size`
  String get emi_size {
    return Intl.message(
      'EMI Size',
      name: 'emi_size',
      desc: '',
      args: [],
    );
  }

  /// `Same Acc/Card number transfer not possible`
  String get same_number_transfer_not_possible {
    return Intl.message(
      'Same Acc/Card number transfer not possible',
      name: 'same_number_transfer_not_possible',
      desc: '',
      args: [],
    );
  }

  /// `Enter Nick Name`
  String get enter_nick_name {
    return Intl.message(
      'Enter Nick Name',
      name: 'enter_nick_name',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Card Offer`
  String get card_offer {
    return Intl.message(
      'Card Offer',
      name: 'card_offer',
      desc: '',
      args: [],
    );
  }

  /// `I want to use another signature instead of the given NID signature`
  String get nid_signature_detail {
    return Intl.message(
      'I want to use another signature instead of the given NID signature',
      name: 'nid_signature_detail',
      desc: '',
      args: [],
    );
  }

  /// `NID Signature`
  String get nid_signature {
    return Intl.message(
      'NID Signature',
      name: 'nid_signature',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to log out?`
  String get logout_confirmation {
    return Intl.message(
      'Do you want to log out?',
      name: 'logout_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Tracking No`
  String get tracking_no {
    return Intl.message(
      'Tracking No',
      name: 'tracking_no',
      desc: '',
      args: [],
    );
  }

  /// `Recent Transactions`
  String get recent_transactions {
    return Intl.message(
      'Recent Transactions',
      name: 'recent_transactions',
      desc: '',
      args: [],
    );
  }

  /// `Session expired`
  String get session_expired {
    return Intl.message(
      'Session expired',
      name: 'session_expired',
      desc: '',
      args: [],
    );
  }

  /// `Back to Login`
  String get back_to_login {
    return Intl.message(
      'Back to Login',
      name: 'back_to_login',
      desc: '',
      args: [],
    );
  }

  /// `Card Number Verification`
  String get mask_card_title {
    return Intl.message(
      'Card Number Verification',
      name: 'mask_card_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter missing 6 digits of your Card Number`
  String get mask_card_detail {
    return Intl.message(
      'Enter missing 6 digits of your Card Number',
      name: 'mask_card_detail',
      desc: '',
      args: [],
    );
  }

  /// `Card addded successfully`
  String get card_add_success {
    return Intl.message(
      'Card addded successfully',
      name: 'card_add_success',
      desc: '',
      args: [],
    );
  }

  /// `Other Bank Transfer`
  String get other_bank_transfer {
    return Intl.message(
      'Other Bank Transfer',
      name: 'other_bank_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Account Name`
  String get beneficiary_account_name {
    return Intl.message(
      'Account Name',
      name: 'beneficiary_account_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter account name`
  String get enter_beneficiary_account_name {
    return Intl.message(
      'Enter account name',
      name: 'enter_beneficiary_account_name',
      desc: '',
      args: [],
    );
  }

  /// `Account account number`
  String get beneficiary_account_number {
    return Intl.message(
      'Account account number',
      name: 'beneficiary_account_number',
      desc: '',
      args: [],
    );
  }

  /// `Enter account number`
  String get enter_beneficiary_account_number {
    return Intl.message(
      'Enter account number',
      name: 'enter_beneficiary_account_number',
      desc: '',
      args: [],
    );
  }

  /// `Receiver Bank District`
  String get receiver_bank_district {
    return Intl.message(
      'Receiver Bank District',
      name: 'receiver_bank_district',
      desc: '',
      args: [],
    );
  }

  /// `Receiver Bank Name`
  String get receiver_bank_name {
    return Intl.message(
      'Receiver Bank Name',
      name: 'receiver_bank_name',
      desc: '',
      args: [],
    );
  }

  /// `Receiver Branch Name`
  String get receiver_branch_name {
    return Intl.message(
      'Receiver Branch Name',
      name: 'receiver_branch_name',
      desc: '',
      args: [],
    );
  }

  /// `Branch Routing No`
  String get routing_no {
    return Intl.message(
      'Branch Routing No',
      name: 'routing_no',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Type`
  String get transfer_type {
    return Intl.message(
      'Transfer Type',
      name: 'transfer_type',
      desc: '',
      args: [],
    );
  }

  /// `Select Type`
  String get select_type {
    return Intl.message(
      'Select Type',
      name: 'select_type',
      desc: '',
      args: [],
    );
  }

  /// `Universal Pension`
  String get pension_scheme {
    return Intl.message(
      'Universal Pension',
      name: 'pension_scheme',
      desc: '',
      args: [],
    );
  }

  /// `Universal Pension Payment`
  String get pension_scheme_payment {
    return Intl.message(
      'Universal Pension Payment',
      name: 'pension_scheme_payment',
      desc: '',
      args: [],
    );
  }

  /// `Enter Universal Pension ID`
  String get enter_pension_scheme {
    return Intl.message(
      'Enter Universal Pension ID',
      name: 'enter_pension_scheme',
      desc: '',
      args: [],
    );
  }

  /// `Enter National ID`
  String get enter_nation_id {
    return Intl.message(
      'Enter National ID',
      name: 'enter_nation_id',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message(
      'Back',
      name: 'back',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get complete {
    return Intl.message(
      'Complete',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `Net Banking Profile`
  String get ecommerce_profile_update {
    return Intl.message(
      'Net Banking Profile',
      name: 'ecommerce_profile_update',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message(
      'Update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `By clicking here, I Agree/Accept the nominee information.`
  String get terms_condition_nominee {
    return Intl.message(
      'By clicking here, I Agree/Accept the nominee information.',
      name: 'terms_condition_nominee',
      desc: '',
      args: [],
    );
  }

  /// `Select Banking Type`
  String get select_banking_type {
    return Intl.message(
      'Select Banking Type',
      name: 'select_banking_type',
      desc: '',
      args: [],
    );
  }

  /// `Total Deposit`
  String get deposit_amount {
    return Intl.message(
      'Total Deposit',
      name: 'deposit_amount',
      desc: '',
      args: [],
    );
  }

  /// `Approx. \n Maturity Amount`
  String get maturity_amount {
    return Intl.message(
      'Approx. \n Maturity Amount',
      name: 'maturity_amount',
      desc: '',
      args: [],
    );
  }

  /// `Select FDR type`
  String get select_fdr_type {
    return Intl.message(
      'Select FDR type',
      name: 'select_fdr_type',
      desc: '',
      args: [],
    );
  }

  /// `Select Tenor`
  String get select_tenor {
    return Intl.message(
      'Select Tenor',
      name: 'select_tenor',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get change_password {
    return Intl.message(
      'Change Password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get old_password {
    return Intl.message(
      'Old Password',
      name: 'old_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password {
    return Intl.message(
      'New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirm_new_password {
    return Intl.message(
      'Confirm New Password',
      name: 'confirm_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Welcome`
  String get welcome {
    return Intl.message(
      'Welcome',
      name: 'welcome',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Account List`
  String get account_list {
    return Intl.message(
      'Account List',
      name: 'account_list',
      desc: '',
      args: [],
    );
  }

  /// `Account Details`
  String get account_details {
    return Intl.message(
      'Account Details',
      name: 'account_details',
      desc: '',
      args: [],
    );
  }

  /// `Account Statement`
  String get account_statement {
    return Intl.message(
      'Account Statement',
      name: 'account_statement',
      desc: '',
      args: [],
    );
  }

  /// `From Date`
  String get from_date {
    return Intl.message(
      'From Date',
      name: 'from_date',
      desc: '',
      args: [],
    );
  }

  /// `To Date`
  String get to_date {
    return Intl.message(
      'To Date',
      name: 'to_date',
      desc: '',
      args: [],
    );
  }

  /// `Update NID information`
  String get update_nid_info {
    return Intl.message(
      'Update NID information',
      name: 'update_nid_info',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password does not match`
  String get confirm_pass_not_match {
    return Intl.message(
      'Confirm password does not match',
      name: 'confirm_pass_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Password must differ from old password`
  String get pass_should_not_same {
    return Intl.message(
      'Password must differ from old password',
      name: 'pass_should_not_same',
      desc: '',
      args: [],
    );
  }

  /// `Switch Profile`
  String get switch_profile {
    return Intl.message(
      'Switch Profile',
      name: 'switch_profile',
      desc: '',
      args: [],
    );
  }

  /// `Select Card`
  String get select_card {
    return Intl.message(
      'Select Card',
      name: 'select_card',
      desc: '',
      args: [],
    );
  }

  /// `Enter Pin`
  String get enter_pin {
    return Intl.message(
      'Enter Pin',
      name: 'enter_pin',
      desc: '',
      args: [],
    );
  }

  /// `Pin Number`
  String get pin_number {
    return Intl.message(
      'Pin Number',
      name: 'pin_number',
      desc: '',
      args: [],
    );
  }

  /// `Select Account`
  String get select_account {
    return Intl.message(
      'Select Account',
      name: 'select_account',
      desc: '',
      args: [],
    );
  }

  /// `Opening DPS`
  String get opening_dps {
    return Intl.message(
      'Opening DPS',
      name: 'opening_dps',
      desc: '',
      args: [],
    );
  }

  /// `Select Product`
  String get select_product {
    return Intl.message(
      'Select Product',
      name: 'select_product',
      desc: '',
      args: [],
    );
  }

  /// `You are not eligible for loan`
  String get not_eligible_for_loan {
    return Intl.message(
      'You are not eligible for loan',
      name: 'not_eligible_for_loan',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get password_reset {
    return Intl.message(
      'Forgot Password',
      name: 'password_reset',
      desc: '',
      args: [],
    );
  }

  /// `- Password should be minimum 8 digits & maximum 15 digits.\n-Password should contain at least one number.\n-Password should contain at least one capital letter & one small letter.\n-Must contain at least one special character\n-Old password & new password should not be same.`
  String get password_rule {
    return Intl.message(
      '- Password should be minimum 8 digits & maximum 15 digits.\n-Password should contain at least one number.\n-Password should contain at least one capital letter & one small letter.\n-Must contain at least one special character\n-Old password & new password should not be same.',
      name: 'password_rule',
      desc: '',
      args: [],
    );
  }

  /// `For your security, please do not share your password with anyone.\nMTB will not ask for the password`
  String get password_warning {
    return Intl.message(
      'For your security, please do not share your password with anyone.\nMTB will not ask for the password',
      name: 'password_warning',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Successfully Created`
  String get your_deposit_account_creation_successful {
    return Intl.message(
      'Successfully Created',
      name: 'your_deposit_account_creation_successful',
      desc: '',
      args: [],
    );
  }

  /// `Account Creation Failed`
  String get your_deposit_account_creation_failed {
    return Intl.message(
      'Account Creation Failed',
      name: 'your_deposit_account_creation_failed',
      desc: '',
      args: [],
    );
  }

  /// `Verify Profile Email`
  String get update_email {
    return Intl.message(
      'Verify Profile Email',
      name: 'update_email',
      desc: '',
      args: [],
    );
  }

  /// `Verify Email address in Profile`
  String get update_email_desc {
    return Intl.message(
      'Verify Email address in Profile',
      name: 'update_email_desc',
      desc: '',
      args: [],
    );
  }

  /// `Choose Your Language`
  String get choice_your_language {
    return Intl.message(
      'Choose Your Language',
      name: 'choice_your_language',
      desc: '',
      args: [],
    );
  }

  /// `Switch Language`
  String get switch_language {
    return Intl.message(
      'Switch Language',
      name: 'switch_language',
      desc: '',
      args: [],
    );
  }

  /// `Enter Email`
  String get enter_email {
    return Intl.message(
      'Enter Email',
      name: 'enter_email',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message(
      'Or',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `MTB Product Features`
  String get mtb_product_features {
    return Intl.message(
      'MTB Product Features',
      name: 'mtb_product_features',
      desc: '',
      args: [],
    );
  }

  /// `Loan`
  String get loan {
    return Intl.message(
      'Loan',
      name: 'loan',
      desc: '',
      args: [],
    );
  }

  /// `Captured Information`
  String get captured_information {
    return Intl.message(
      'Captured Information',
      name: 'captured_information',
      desc: '',
      args: [],
    );
  }

  /// `National ID`
  String get national_id {
    return Intl.message(
      'National ID',
      name: 'national_id',
      desc: '',
      args: [],
    );
  }

  /// `Unable to share. Please try again`
  String get unablet_to_share {
    return Intl.message(
      'Unable to share. Please try again',
      name: 'unablet_to_share',
      desc: '',
      args: [],
    );
  }

  /// `Step`
  String get step {
    return Intl.message(
      'Step',
      name: 'step',
      desc: '',
      args: [],
    );
  }

  /// `of`
  String get out_of {
    return Intl.message(
      'of',
      name: 'out_of',
      desc: '',
      args: [],
    );
  }

  /// `Incomplete KYC`
  String get incomplete_kyc_title {
    return Intl.message(
      'Incomplete KYC',
      name: 'incomplete_kyc_title',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to exit without completing KYC?`
  String get incomplete_kyc_msg {
    return Intl.message(
      'Do you want to exit without completing KYC?',
      name: 'incomplete_kyc_msg',
      desc: '',
      args: [],
    );
  }

  /// `Signature`
  String get signature {
    return Intl.message(
      'Signature',
      name: 'signature',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to transfer? Total: BDT`
  String get sure_fund_transfer {
    return Intl.message(
      'Are you sure to transfer? Total: BDT',
      name: 'sure_fund_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to update the password?`
  String get change_password_detail {
    return Intl.message(
      'Are you sure to update the password?',
      name: 'change_password_detail',
      desc: '',
      args: [],
    );
  }

  /// `Card Status Change`
  String get card_status_change {
    return Intl.message(
      'Card Status Change',
      name: 'card_status_change',
      desc: '',
      args: [],
    );
  }

  /// `Choose Card`
  String get choose_card {
    return Intl.message(
      'Choose Card',
      name: 'choose_card',
      desc: '',
      args: [],
    );
  }

  /// `Email Address(Optional)`
  String get email_optional {
    return Intl.message(
      'Email Address(Optional)',
      name: 'email_optional',
      desc: '',
      args: [],
    );
  }

  /// `Select Transfer Type`
  String get select_transfer_type {
    return Intl.message(
      'Select Transfer Type',
      name: 'select_transfer_type',
      desc: '',
      args: [],
    );
  }

  /// `Total Profit`
  String get total_profit {
    return Intl.message(
      'Total Profit',
      name: 'total_profit',
      desc: '',
      args: [],
    );
  }

  /// `Invalid OTP`
  String get invalid_otp {
    return Intl.message(
      'Invalid OTP',
      name: 'invalid_otp',
      desc: '',
      args: [],
    );
  }

  /// `Profit Rate`
  String get profit_rate {
    return Intl.message(
      'Profit Rate',
      name: 'profit_rate',
      desc: '',
      args: [],
    );
  }

  /// `Choose Linked Account/Card`
  String get choose_linked_account {
    return Intl.message(
      'Choose Linked Account/Card',
      name: 'choose_linked_account',
      desc: '',
      args: [],
    );
  }

  /// `Next >>`
  String get next_arrow {
    return Intl.message(
      'Next >>',
      name: 'next_arrow',
      desc: '',
      args: [],
    );
  }

  /// `Product Details`
  String get product_details {
    return Intl.message(
      'Product Details',
      name: 'product_details',
      desc: '',
      args: [],
    );
  }

  /// `Select Receiver Bank Details`
  String get select_receiver_bank {
    return Intl.message(
      'Select Receiver Bank Details',
      name: 'select_receiver_bank',
      desc: '',
      args: [],
    );
  }

  /// `Chassis number`
  String get chassis_number {
    return Intl.message(
      'Chassis number',
      name: 'chassis_number',
      desc: '',
      args: [],
    );
  }

  /// `Card Registration No`
  String get car_regitration_no {
    return Intl.message(
      'Card Registration No',
      name: 'car_regitration_no',
      desc: '',
      args: [],
    );
  }

  /// `Primary`
  String get primary {
    return Intl.message(
      'Primary',
      name: 'primary',
      desc: '',
      args: [],
    );
  }

  /// `Supplementary`
  String get supplementary {
    return Intl.message(
      'Supplementary',
      name: 'supplementary',
      desc: '',
      args: [],
    );
  }

  /// `Product Name`
  String get product_name {
    return Intl.message(
      'Product Name',
      name: 'product_name',
      desc: '',
      args: [],
    );
  }

  /// `Card Holder Name`
  String get car_holder_name {
    return Intl.message(
      'Card Holder Name',
      name: 'car_holder_name',
      desc: '',
      args: [],
    );
  }

  /// `Car Registration`
  String get car_registration {
    return Intl.message(
      'Car Registration',
      name: 'car_registration',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get category {
    return Intl.message(
      'Category',
      name: 'category',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message(
      'City',
      name: 'city',
      desc: '',
      args: [],
    );
  }

  /// `License Plate Number`
  String get license_plate_number {
    return Intl.message(
      'License Plate Number',
      name: 'license_plate_number',
      desc: '',
      args: [],
    );
  }

  /// `Label`
  String get label {
    return Intl.message(
      'Label',
      name: 'label',
      desc: '',
      args: [],
    );
  }

  /// `Auto debit from account`
  String get auto_debit_from_account {
    return Intl.message(
      'Auto debit from account',
      name: 'auto_debit_from_account',
      desc: '',
      args: [],
    );
  }

  /// `Last 6 digit (ex: XX-XXXX)`
  String get last_six_digit {
    return Intl.message(
      'Last 6 digit (ex: XX-XXXX)',
      name: 'last_six_digit',
      desc: '',
      args: [],
    );
  }

  /// `Own Card Bill Payment`
  String get own_card_bill_payment {
    return Intl.message(
      'Own Card Bill Payment',
      name: 'own_card_bill_payment',
      desc: '',
      args: [],
    );
  }

  /// `MTB Card Bill Payment`
  String get mtb_card_bill_payment {
    return Intl.message(
      'MTB Card Bill Payment',
      name: 'mtb_card_bill_payment',
      desc: '',
      args: [],
    );
  }

  /// `Other Bank Card Bill Payment`
  String get other_bank_card_bill_payment {
    return Intl.message(
      'Other Bank Card Bill Payment',
      name: 'other_bank_card_bill_payment',
      desc: '',
      args: [],
    );
  }

  /// `Source Account/Card & Destination Account/Card must be different`
  String get acc_card_diff_alert {
    return Intl.message(
      'Source Account/Card & Destination Account/Card must be different',
      name: 'acc_card_diff_alert',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Payment`
  String get confirm_payment {
    return Intl.message(
      'Confirm Payment',
      name: 'confirm_payment',
      desc: '',
      args: [],
    );
  }

  /// `Select Card Beneficiary`
  String get select_card_beneficiary {
    return Intl.message(
      'Select Card Beneficiary',
      name: 'select_card_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `Transactions Limits`
  String get transaction_limits {
    return Intl.message(
      'Transactions Limits',
      name: 'transaction_limits',
      desc: '',
      args: [],
    );
  }

  /// `Card PIN Service`
  String get card_pin_service {
    return Intl.message(
      'Card PIN Service',
      name: 'card_pin_service',
      desc: '',
      args: [],
    );
  }

  /// `History`
  String get history {
    return Intl.message(
      'History',
      name: 'history',
      desc: '',
      args: [],
    );
  }

  /// `URL is available. Try again`
  String get inavlid_url {
    return Intl.message(
      'URL is available. Try again',
      name: 'inavlid_url',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `- PIN length is 4 digits.\n- PIN consist of numbers only (0-9)\n- Avoid easily guessable sequences (e.g. 1234, 1111, or birthdates).\n- Restriction on reusing previous PINs.`
  String get card_pin_rules {
    return Intl.message(
      '- PIN length is 4 digits.\n- PIN consist of numbers only (0-9)\n- Avoid easily guessable sequences (e.g. 1234, 1111, or birthdates).\n- Restriction on reusing previous PINs.',
      name: 'card_pin_rules',
      desc: '',
      args: [],
    );
  }

  /// `Device ID Generation Failed`
  String get device_id_generation {
    return Intl.message(
      'Device ID Generation Failed',
      name: 'device_id_generation',
      desc: '',
      args: [],
    );
  }

  /// `Inward Cheque`
  String get inward_cheque {
    return Intl.message(
      'Inward Cheque',
      name: 'inward_cheque',
      desc: '',
      args: [],
    );
  }

  /// `Outward Cheque`
  String get outward_cheque {
    return Intl.message(
      'Outward Cheque',
      name: 'outward_cheque',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Details`
  String get cheque_details {
    return Intl.message(
      'Cheque Details',
      name: 'cheque_details',
      desc: '',
      args: [],
    );
  }

  /// `Profile Photo`
  String get profile_photo {
    return Intl.message(
      'Profile Photo',
      name: 'profile_photo',
      desc: '',
      args: [],
    );
  }

  /// `Upload Profile Photo`
  String get profile_photo_desc {
    return Intl.message(
      'Upload Profile Photo',
      name: 'profile_photo_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select option`
  String get select_option {
    return Intl.message(
      'Select option',
      name: 'select_option',
      desc: '',
      args: [],
    );
  }

  /// `Use camera`
  String get use_camera {
    return Intl.message(
      'Use camera',
      name: 'use_camera',
      desc: '',
      args: [],
    );
  }

  /// `Use gallery`
  String get use_gallery {
    return Intl.message(
      'Use gallery',
      name: 'use_gallery',
      desc: '',
      args: [],
    );
  }

  /// `Photo uploaded successfully`
  String get photo_upload_success {
    return Intl.message(
      'Photo uploaded successfully',
      name: 'photo_upload_success',
      desc: '',
      args: [],
    );
  }

  /// `Explore MTB`
  String get explore_guest {
    return Intl.message(
      'Explore MTB',
      name: 'explore_guest',
      desc: '',
      args: [],
    );
  }

  /// `Chorki Packages`
  String get chorki_packages {
    return Intl.message(
      'Chorki Packages',
      name: 'chorki_packages',
      desc: '',
      args: [],
    );
  }

  /// `Subscription`
  String get subscription {
    return Intl.message(
      'Subscription',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get support {
    return Intl.message(
      'Support',
      name: 'support',
      desc: '',
      args: [],
    );
  }

  /// `Any question or concerns please call us`
  String get any_question_or_concerns_please_call_us {
    return Intl.message(
      'Any question or concerns please call us',
      name: 'any_question_or_concerns_please_call_us',
      desc: '',
      args: [],
    );
  }

  /// `24x7 MTB Support Center`
  String get mtc_support_center {
    return Intl.message(
      '24x7 MTB Support Center',
      name: 'mtc_support_center',
      desc: '',
      args: [],
    );
  }

  /// `From Overseas`
  String get from_overseas {
    return Intl.message(
      'From Overseas',
      name: 'from_overseas',
      desc: '',
      args: [],
    );
  }

  /// `Service is currently unavailable. Kindly try again later.`
  String get service_unavailable {
    return Intl.message(
      'Service is currently unavailable. Kindly try again later.',
      name: 'service_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Utility Bill Payment`
  String get utility_payment {
    return Intl.message(
      'Utility Bill Payment',
      name: 'utility_payment',
      desc: '',
      args: [],
    );
  }

  /// `Agree & Next`
  String get agree_next {
    return Intl.message(
      'Agree & Next',
      name: 'agree_next',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary List`
  String get list_beneficiary {
    return Intl.message(
      'Beneficiary List',
      name: 'list_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary Name`
  String get beneficiary_name {
    return Intl.message(
      'Beneficiary Name',
      name: 'beneficiary_name',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary Address`
  String get beneficiary_address {
    return Intl.message(
      'Beneficiary Address',
      name: 'beneficiary_address',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary Mobile Number`
  String get beneficiary_mobile_number {
    return Intl.message(
      'Beneficiary Mobile Number',
      name: 'beneficiary_mobile_number',
      desc: '',
      args: [],
    );
  }

  /// `Cash By Code`
  String get cash_by_code {
    return Intl.message(
      'Cash By Code',
      name: 'cash_by_code',
      desc: '',
      args: [],
    );
  }

  /// `History List`
  String get list_history {
    return Intl.message(
      'History List',
      name: 'list_history',
      desc: '',
      args: [],
    );
  }

  /// `Add Account`
  String get add_account {
    return Intl.message(
      'Add Account',
      name: 'add_account',
      desc: '',
      args: [],
    );
  }

  /// `Account Number`
  String get account_number {
    return Intl.message(
      'Account Number',
      name: 'account_number',
      desc: '',
      args: [],
    );
  }

  /// `Account added successfully`
  String get add_account_success {
    return Intl.message(
      'Account added successfully',
      name: 'add_account_success',
      desc: '',
      args: [],
    );
  }

  /// `Add Mtb Beneficiary`
  String get add_mtb_beneficiary {
    return Intl.message(
      'Add Mtb Beneficiary',
      name: 'add_mtb_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `History not available`
  String get no_history {
    return Intl.message(
      'History not available',
      name: 'no_history',
      desc: '',
      args: [],
    );
  }

  /// `Unable to open next screen. Please try again`
  String get unable_to_open_page {
    return Intl.message(
      'Unable to open next screen. Please try again',
      name: 'unable_to_open_page',
      desc: '',
      args: [],
    );
  }

  /// `Statement`
  String get statement {
    return Intl.message(
      'Statement',
      name: 'statement',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again`
  String get went_wrong {
    return Intl.message(
      'Something went wrong. Please try again',
      name: 'went_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Failed to upload photo. Please try again`
  String get photo_upload_failed {
    return Intl.message(
      'Failed to upload photo. Please try again',
      name: 'photo_upload_failed',
      desc: '',
      args: [],
    );
  }

  /// `Currency Exchange Rate`
  String get currency_rate {
    return Intl.message(
      'Currency Exchange Rate',
      name: 'currency_rate',
      desc: '',
      args: [],
    );
  }

  /// `Exchange rates are not available.`
  String get no_currency_rate {
    return Intl.message(
      'Exchange rates are not available.',
      name: 'no_currency_rate',
      desc: '',
      args: [],
    );
  }

  /// `You do not have any conventional account`
  String get no_conventional_account {
    return Intl.message(
      'You do not have any conventional account',
      name: 'no_conventional_account',
      desc: '',
      args: [],
    );
  }

  /// `You do not have any islamic account`
  String get no_islamic_account {
    return Intl.message(
      'You do not have any islamic account',
      name: 'no_islamic_account',
      desc: '',
      args: [],
    );
  }

  /// `<< Back`
  String get back_arrow {
    return Intl.message(
      '<< Back',
      name: 'back_arrow',
      desc: '',
      args: [],
    );
  }

  /// `Choose Linked Account`
  String get choose_only_linked_account {
    return Intl.message(
      'Choose Linked Account',
      name: 'choose_only_linked_account',
      desc: '',
      args: [],
    );
  }

  /// `Complete >>`
  String get complete_arrow {
    return Intl.message(
      'Complete >>',
      name: 'complete_arrow',
      desc: '',
      args: [],
    );
  }

  /// `Linked Account Details`
  String get linked_account_details {
    return Intl.message(
      'Linked Account Details',
      name: 'linked_account_details',
      desc: '',
      args: [],
    );
  }

  /// `Your FDR Account Creation is Failed`
  String get your_fdr_account_creation_failed {
    return Intl.message(
      'Your FDR Account Creation is Failed',
      name: 'your_fdr_account_creation_failed',
      desc: '',
      args: [],
    );
  }

  /// `Donation`
  String get donation {
    return Intl.message(
      'Donation',
      name: 'donation',
      desc: '',
      args: [],
    );
  }

  /// `Your account has no nominee. Please visit the branch to update your nominee information, as FDR accounts can’t be opened via the app without it.`
  String get nominee_info_found {
    return Intl.message(
      'Your account has no nominee. Please visit the branch to update your nominee information, as FDR accounts can’t be opened via the app without it.',
      name: 'nominee_info_found',
      desc: '',
      args: [],
    );
  }

  /// `Donating To`
  String get donating_to {
    return Intl.message(
      'Donating To',
      name: 'donating_to',
      desc: '',
      args: [],
    );
  }

  /// `Select Amount`
  String get select_amount {
    return Intl.message(
      'Select Amount',
      name: 'select_amount',
      desc: '',
      args: [],
    );
  }

  /// `Amount must be 1 (one) lac or more`
  String get amount_below_lac {
    return Intl.message(
      'Amount must be 1 (one) lac or more',
      name: 'amount_below_lac',
      desc: '',
      args: [],
    );
  }

  /// `- PIN should be 4 digits and contain 0-9 digits only\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN`
  String get pin_generation_rule {
    return Intl.message(
      '- PIN should be 4 digits and contain 0-9 digits only\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN',
      name: 'pin_generation_rule',
      desc: '',
      args: [],
    );
  }

  /// `- PIN should be 4 digits and contain 0-9 digits only\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN\n- Old PIN and new PIN cannot be same`
  String get pin_change_rule {
    return Intl.message(
      '- PIN should be 4 digits and contain 0-9 digits only\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN\n- Old PIN and new PIN cannot be same',
      name: 'pin_change_rule',
      desc: '',
      args: [],
    );
  }

  /// `Minimum Single Transaction Amount 500 Limit Violation`
  String get card_minimum_limit {
    return Intl.message(
      'Minimum Single Transaction Amount 500 Limit Violation',
      name: 'card_minimum_limit',
      desc: '',
      args: [],
    );
  }

  /// `A greener future begins with reducing carbon emissions. Thank you for leading the way!`
  String get green_banking_msg {
    return Intl.message(
      'A greener future begins with reducing carbon emissions. Thank you for leading the way!',
      name: 'green_banking_msg',
      desc: '',
      args: [],
    );
  }

  /// `Select Account for Interest Transfer`
  String get select_account_interest_transfer {
    return Intl.message(
      'Select Account for Interest Transfer',
      name: 'select_account_interest_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Interest Transfer Account`
  String get credit_account_cbs {
    return Intl.message(
      'Interest Transfer Account',
      name: 'credit_account_cbs',
      desc: '',
      args: [],
    );
  }

  /// `Profit Transfer Account`
  String get credit_account_icbs {
    return Intl.message(
      'Profit Transfer Account',
      name: 'credit_account_icbs',
      desc: '',
      args: [],
    );
  }

  /// `Please select interest transfer account`
  String get select_interest_transfer_account {
    return Intl.message(
      'Please select interest transfer account',
      name: 'select_interest_transfer_account',
      desc: '',
      args: [],
    );
  }

  /// `Please select profit transfer account`
  String get select_profit_transfer_account {
    return Intl.message(
      'Please select profit transfer account',
      name: 'select_profit_transfer_account',
      desc: '',
      args: [],
    );
  }

  /// `Stay tuned! This feature will be available soon`
  String get stay_tuned {
    return Intl.message(
      'Stay tuned! This feature will be available soon',
      name: 'stay_tuned',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Recharge`
  String get mobile_recharge {
    return Intl.message(
      'Mobile Recharge',
      name: 'mobile_recharge',
      desc: '',
      args: [],
    );
  }

  /// `Sanchayapatra Certificate`
  String get sanchayapatra_certificate {
    return Intl.message(
      'Sanchayapatra Certificate',
      name: 'sanchayapatra_certificate',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient Balance`
  String get cannot_transfer_more_than_avaibaile_balacne {
    return Intl.message(
      'Insufficient Balance',
      name: 'cannot_transfer_more_than_avaibaile_balacne',
      desc: '',
      args: [],
    );
  }

  /// `New Virtual Card`
  String get new_virtual_card {
    return Intl.message(
      'New Virtual Card',
      name: 'new_virtual_card',
      desc: '',
      args: [],
    );
  }

  /// `Virtual Card`
  String get virtual_card {
    return Intl.message(
      'Virtual Card',
      name: 'virtual_card',
      desc: '',
      args: [],
    );
  }

  /// `My Virtual Card`
  String get my_virtual_card {
    return Intl.message(
      'My Virtual Card',
      name: 'my_virtual_card',
      desc: '',
      args: [],
    );
  }

  /// `Card Type`
  String get card_type {
    return Intl.message(
      'Card Type',
      name: 'card_type',
      desc: '',
      args: [],
    );
  }

  /// `Product Type`
  String get product_type {
    return Intl.message(
      'Product Type',
      name: 'product_type',
      desc: '',
      args: [],
    );
  }

  /// `TERMS & CONDITIONS OF MTB VIRTUAL PREPAID CARD`
  String get virtual_card_terms_prepaid_title {
    return Intl.message(
      'TERMS & CONDITIONS OF MTB VIRTUAL PREPAID CARD',
      name: 'virtual_card_terms_prepaid_title',
      desc: '',
      args: [],
    );
  }

  /// `<b>Activation:</b><br>For activation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can activate the Virtual Prepaid Card using MTB Neo Apps instantly.<br><br><b>PIN:</b>No Paper PIN will be generated &amp; delivered. For PIN generation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can set PIN using MTB Neo Apps instantly.<br><br><b>Scope of Use:</b>MTB Virtual Prepaid Card can be used for QR and E-Commerce Transactions. The card supports both local and international transactions. For making International transactions, the cardholder must get his/her passport endorsed against his/her Virtual Prepaid Card.<br><br><b>Balance Loading:</b>All MTB Virtual Prepaid Cards are reloadable.<br><br><b>Validity:</b>MTB Virtual Prepaid Card is valid up to Five (5) years from the date of card creation. Card will be renewed upon request received from the Cardholder.<br><br><b>Loss of PIN:</b>The Cardholder shall be fully liable for all card transactions made with the PIN whether with or without the knowledge of the Cardholder. In the event that the PIN is disclosed to any other party, the Cardholder shall immediately notify the said loss, or disclosure. The Cardholder shall be and remain fully liable for any debit to the card amount arising from card transactions done before the bank is notified of the disclosure of PIN.<br><br><b>Governing Law:</b>This Virtual Prepaid Card and all transactions hereunder are subject to the laws of the People's Republic of Bangladesh.`
  String get virtual_card_terms_prepaid_detail {
    return Intl.message(
      '<b>Activation:</b><br>For activation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can activate the Virtual Prepaid Card using MTB Neo Apps instantly.<br><br><b>PIN:</b>No Paper PIN will be generated &amp; delivered. For PIN generation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can set PIN using MTB Neo Apps instantly.<br><br><b>Scope of Use:</b>MTB Virtual Prepaid Card can be used for QR and E-Commerce Transactions. The card supports both local and international transactions. For making International transactions, the cardholder must get his/her passport endorsed against his/her Virtual Prepaid Card.<br><br><b>Balance Loading:</b>All MTB Virtual Prepaid Cards are reloadable.<br><br><b>Validity:</b>MTB Virtual Prepaid Card is valid up to Five (5) years from the date of card creation. Card will be renewed upon request received from the Cardholder.<br><br><b>Loss of PIN:</b>The Cardholder shall be fully liable for all card transactions made with the PIN whether with or without the knowledge of the Cardholder. In the event that the PIN is disclosed to any other party, the Cardholder shall immediately notify the said loss, or disclosure. The Cardholder shall be and remain fully liable for any debit to the card amount arising from card transactions done before the bank is notified of the disclosure of PIN.<br><br><b>Governing Law:</b>This Virtual Prepaid Card and all transactions hereunder are subject to the laws of the People\'s Republic of Bangladesh.',
      name: 'virtual_card_terms_prepaid_detail',
      desc: '',
      args: [],
    );
  }

  /// `TERMS & CONDITIONS OF MTB VIRTUAL DEBIT CARD`
  String get virtual_card_terms_debit_title {
    return Intl.message(
      'TERMS & CONDITIONS OF MTB VIRTUAL DEBIT CARD',
      name: 'virtual_card_terms_debit_title',
      desc: '',
      args: [],
    );
  }

  /// `<b>INTRODUCTION</b><br/> We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Virtual Debit Card. If you do not understand any of them, please feel free to contact us. By applying for and/or, activating and/or using Mutual Trust Bank Virtual Debit Card, you acknowledge and you shall be bound by the Terms and Conditions.<br/><br/> <b>VIRTUAL DEBIT CARD</b><br/> The Card will be exclusively used only by the Cardholder. The Cardholder under no circumstances whatsoever will allow the PIN to be used by any other individual.<br/><br/> <b>USE OF THE CARD</b><br/> * The Card can be used in Bangladesh in Local Currency only.<br/> * MTB Virtual Debit Card can be used for ATMs, QR and E-Commerce Transactions or any other medium MTB allows. ATM Cash withdrawal will be available only through “Cash by Code”. The card supports local transactions only.<br/> * For activation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can activate the Virtual Debit Card using MTB Neo Apps instantly.<br/> * No Paper PIN will be generated &amp; delivered. For PIN generation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can set PIN using MTB Neo Apps instantly.<br/><br/> <b>LOSS OF PIN</b><br/> The Cardholder shall be fully liable for all card transactions made with the PIN whether with or without the knowledge of the Cardholder. In the event that the PIN is disclosed to any other party or lost, the Cardholder shall immediately notify the said loss, or disclosure. The Cardholder shall be and remain fully liable for any debit/transaction to the card amount arising from card transactions done before the bank is notified of the disclosure/loss of PIN.<br/><br/> <b>VALIDITY:</b><br/> MTB Virtual Debit Card is valid up to Five (5) years from the date of card creation/activation. Card will be renewed upon request received from the Cardholder.<br/><br/> <b>EXCLUSION OF LIABILITY</b><br/> The Bank shall be under no liability whatsoever to the Cardholder in respect to any loss or damage arising directly or indirectly out of:<br/> * Refusal of any Merchant or failure to perform a card transaction to honor or accept the Card or for any defect or deficiency in the goods or services supplied to the Cardholder by any Merchant or, where applicable, for any breach or nonperformance by a Merchant of a Card Transaction;<br/> * The malfunction of any ATM or disruption of communication systems or risk of using Internet or other network, protocol services;<br/> * Any dispute between the Cardholder and any Merchant or Bank or financial institution or any other person, the Cardholder liability to the Bank shall not in any way be affected by such dispute or counterclaim of right or set-off which the Cardholder may have against such Merchant or Bank or financial institution or person.<br/><br/> <b>DISCLOSURE OF INFORMATION</b><br/> The Cardholder irrevocably authorizes and permits the Bank to disclose and furnish such information that it deems fit concerning the Cardholder and its affairs to the competent authorities, Bank associates, branches, assignees, agents or other parties.<br/><br/> <b>INDEMNITY</b><br/> The Cardholder undertakes and agrees to indemnify the Bank against any loss, damage, liability, and costs and expenses whether legal or otherwise which the Bank may incur by reason of the Terms and Conditions or any breach thereof or the enforcement of the Bank rights as herein provided. All costs and expenses in such regard can be debited to the Card Account and shall be payable by the Cardholder.<br/><br/> <b>NOTICES</b><br/> The Cardholder must promptly notify the Bank in writing of any change in information provided to bank earlier.<br/><br/> <b>GENERAL</b><br/> * The card can be issued against an Individual, Personal Retail or Selected Non individual (proprietorship) transactional accounts.<br/> * Only a single virtual debit card can be issued against any eligible transactional accounts (Individual &amp; Non Individual).<br/> * The Bank shall not be liable for any act done in good faith and without negligence upon the Cardholder instructions or receipt of any information from third party or source having prejudicial effect of the interest of the Bank and/or the Cardholder.<br/> * Each of the Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.<br/> * In connection with the special discounts/offers made by the respective Merchants, the Bank does not hold any warranty or make any representation of the delivery, quality, design, specifications or otherwise set out in respect of these offers. Also, the products/services are subject to availability and will be allocated on a first come, first served basis.<br/> * In connection with the special discounts/offers made by the respective Merchants, the Bank will not be held responsible where any of the Merchants withdraws, cancels, alters, or amends these products/services. In addition, the Bank reserves the right to change the benefits available to Cardholders at any time without prior notice.<br/><br/> <b>GOVERNING LAW</b><br/> The Terms and Conditions are governed by and shall be construed in accordance with the laws of the land and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of the country. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.<br/><br/> <b>CHANGE IN TERMS &amp; CONDITIONS</b><br/> * The Bank may change the Terms and Conditions from time to time. The revised Terms &amp; Conditions will be displayed in the bank website.<br/> * Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Cardholder does not accept the proposed change, the Cardholder must terminate use of the Card by giving prior written notice to the effective date.<br/><br/> <b>SMS &amp; EMAIL SERVICES</b><br/> The Cardholder agrees to receive customers alert relating to Virtual Debit Card or information/promotion that will be useful to the Cardholder over his/her registered mobile number or through email. The communication in email/SMS is considered as official correspondence between the Customer and Bank.`
  String get virtual_card_terms_debit_detail {
    return Intl.message(
      '<b>INTRODUCTION</b><br/> We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Virtual Debit Card. If you do not understand any of them, please feel free to contact us. By applying for and/or, activating and/or using Mutual Trust Bank Virtual Debit Card, you acknowledge and you shall be bound by the Terms and Conditions.<br/><br/> <b>VIRTUAL DEBIT CARD</b><br/> The Card will be exclusively used only by the Cardholder. The Cardholder under no circumstances whatsoever will allow the PIN to be used by any other individual.<br/><br/> <b>USE OF THE CARD</b><br/> * The Card can be used in Bangladesh in Local Currency only.<br/> * MTB Virtual Debit Card can be used for ATMs, QR and E-Commerce Transactions or any other medium MTB allows. ATM Cash withdrawal will be available only through “Cash by Code”. The card supports local transactions only.<br/> * For activation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can activate the Virtual Debit Card using MTB Neo Apps instantly.<br/> * No Paper PIN will be generated &amp; delivered. For PIN generation, a cardholder can call MTB 24/7 Contact Centre @ 16219 or he/she can set PIN using MTB Neo Apps instantly.<br/><br/> <b>LOSS OF PIN</b><br/> The Cardholder shall be fully liable for all card transactions made with the PIN whether with or without the knowledge of the Cardholder. In the event that the PIN is disclosed to any other party or lost, the Cardholder shall immediately notify the said loss, or disclosure. The Cardholder shall be and remain fully liable for any debit/transaction to the card amount arising from card transactions done before the bank is notified of the disclosure/loss of PIN.<br/><br/> <b>VALIDITY:</b><br/> MTB Virtual Debit Card is valid up to Five (5) years from the date of card creation/activation. Card will be renewed upon request received from the Cardholder.<br/><br/> <b>EXCLUSION OF LIABILITY</b><br/> The Bank shall be under no liability whatsoever to the Cardholder in respect to any loss or damage arising directly or indirectly out of:<br/> * Refusal of any Merchant or failure to perform a card transaction to honor or accept the Card or for any defect or deficiency in the goods or services supplied to the Cardholder by any Merchant or, where applicable, for any breach or nonperformance by a Merchant of a Card Transaction;<br/> * The malfunction of any ATM or disruption of communication systems or risk of using Internet or other network, protocol services;<br/> * Any dispute between the Cardholder and any Merchant or Bank or financial institution or any other person, the Cardholder liability to the Bank shall not in any way be affected by such dispute or counterclaim of right or set-off which the Cardholder may have against such Merchant or Bank or financial institution or person.<br/><br/> <b>DISCLOSURE OF INFORMATION</b><br/> The Cardholder irrevocably authorizes and permits the Bank to disclose and furnish such information that it deems fit concerning the Cardholder and its affairs to the competent authorities, Bank associates, branches, assignees, agents or other parties.<br/><br/> <b>INDEMNITY</b><br/> The Cardholder undertakes and agrees to indemnify the Bank against any loss, damage, liability, and costs and expenses whether legal or otherwise which the Bank may incur by reason of the Terms and Conditions or any breach thereof or the enforcement of the Bank rights as herein provided. All costs and expenses in such regard can be debited to the Card Account and shall be payable by the Cardholder.<br/><br/> <b>NOTICES</b><br/> The Cardholder must promptly notify the Bank in writing of any change in information provided to bank earlier.<br/><br/> <b>GENERAL</b><br/> * The card can be issued against an Individual, Personal Retail or Selected Non individual (proprietorship) transactional accounts.<br/> * Only a single virtual debit card can be issued against any eligible transactional accounts (Individual &amp; Non Individual).<br/> * The Bank shall not be liable for any act done in good faith and without negligence upon the Cardholder instructions or receipt of any information from third party or source having prejudicial effect of the interest of the Bank and/or the Cardholder.<br/> * Each of the Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.<br/> * In connection with the special discounts/offers made by the respective Merchants, the Bank does not hold any warranty or make any representation of the delivery, quality, design, specifications or otherwise set out in respect of these offers. Also, the products/services are subject to availability and will be allocated on a first come, first served basis.<br/> * In connection with the special discounts/offers made by the respective Merchants, the Bank will not be held responsible where any of the Merchants withdraws, cancels, alters, or amends these products/services. In addition, the Bank reserves the right to change the benefits available to Cardholders at any time without prior notice.<br/><br/> <b>GOVERNING LAW</b><br/> The Terms and Conditions are governed by and shall be construed in accordance with the laws of the land and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of the country. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.<br/><br/> <b>CHANGE IN TERMS &amp; CONDITIONS</b><br/> * The Bank may change the Terms and Conditions from time to time. The revised Terms &amp; Conditions will be displayed in the bank website.<br/> * Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Cardholder does not accept the proposed change, the Cardholder must terminate use of the Card by giving prior written notice to the effective date.<br/><br/> <b>SMS &amp; EMAIL SERVICES</b><br/> The Cardholder agrees to receive customers alert relating to Virtual Debit Card or information/promotion that will be useful to the Cardholder over his/her registered mobile number or through email. The communication in email/SMS is considered as official correspondence between the Customer and Bank.',
      name: 'virtual_card_terms_debit_detail',
      desc: '',
      args: [],
    );
  }

  /// `By clicking here, I state that I have read and understood the Terms and Conditions`
  String get vertual_card_terms_checkbox {
    return Intl.message(
      'By clicking here, I state that I have read and understood the Terms and Conditions',
      name: 'vertual_card_terms_checkbox',
      desc: '',
      args: [],
    );
  }

  /// `Mutual Trust Bank PLC`
  String get virtual_bank_title_en {
    return Intl.message(
      'Mutual Trust Bank PLC',
      name: 'virtual_bank_title_en',
      desc: '',
      args: [],
    );
  }

  /// `you can bank on us`
  String get virtual_bank_title_promo {
    return Intl.message(
      'you can bank on us',
      name: 'virtual_bank_title_promo',
      desc: '',
      args: [],
    );
  }

  /// `Select Bank`
  String get select_bank {
    return Intl.message(
      'Select Bank',
      name: 'select_bank',
      desc: '',
      args: [],
    );
  }

  /// `Select Branch`
  String get select_branch {
    return Intl.message(
      'Select Branch',
      name: 'select_branch',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Book Request`
  String get cheque_book_request {
    return Intl.message(
      'Cheque Book Request',
      name: 'cheque_book_request',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Book History`
  String get cheque_book_history {
    return Intl.message(
      'Cheque Book History',
      name: 'cheque_book_history',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Book Leaf Details`
  String get cheque_book_leaf_details {
    return Intl.message(
      'Cheque Book Leaf Details',
      name: 'cheque_book_leaf_details',
      desc: '',
      args: [],
    );
  }

  /// `No chequebook leaf details found.`
  String get no_cheque_leaf_details_found {
    return Intl.message(
      'No chequebook leaf details found.',
      name: 'no_cheque_leaf_details_found',
      desc: '',
      args: [],
    );
  }

  /// `Place Request`
  String get place_request {
    return Intl.message(
      'Place Request',
      name: 'place_request',
      desc: '',
      args: [],
    );
  }

  /// `Selection of Beneficiary Branch is one time input during New Beneficiary addition or first time fund transfer to other bank`
  String get branch_selection_note {
    return Intl.message(
      'Selection of Beneficiary Branch is one time input during New Beneficiary addition or first time fund transfer to other bank',
      name: 'branch_selection_note',
      desc: '',
      args: [],
    );
  }

  /// `Your Card is Ready`
  String get your_card_ready {
    return Intl.message(
      'Your Card is Ready',
      name: 'your_card_ready',
      desc: '',
      args: [],
    );
  }

  /// `Active Now`
  String get active_now {
    return Intl.message(
      'Active Now',
      name: 'active_now',
      desc: '',
      args: [],
    );
  }

  /// `Active your card now?`
  String get active_card_now {
    return Intl.message(
      'Active your card now?',
      name: 'active_card_now',
      desc: '',
      args: [],
    );
  }

  /// `Virtual card activated successfully`
  String get active_card_success {
    return Intl.message(
      'Virtual card activated successfully',
      name: 'active_card_success',
      desc: '',
      args: [],
    );
  }

  /// `Failed to active Virtual card`
  String get active_card_failed {
    return Intl.message(
      'Failed to active Virtual card',
      name: 'active_card_failed',
      desc: '',
      args: [],
    );
  }

  /// `New PIN`
  String get new_pin {
    return Intl.message(
      'New PIN',
      name: 'new_pin',
      desc: '',
      args: [],
    );
  }

  /// `Confirm PIN`
  String get confirm_pin {
    return Intl.message(
      'Confirm PIN',
      name: 'confirm_pin',
      desc: '',
      args: [],
    );
  }

  /// `Both PIN should be same`
  String get confirm_pin_should_not_same {
    return Intl.message(
      'Both PIN should be same',
      name: 'confirm_pin_should_not_same',
      desc: '',
      args: [],
    );
  }

  /// `- PIN should be 4 digits and contain 0-9 digits only.\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN`
  String get virtual_pin_content {
    return Intl.message(
      '- PIN should be 4 digits and contain 0-9 digits only.\n- Simple number sequences like 1234, 4321, 0000, etc. cannot be used as the PIN',
      name: 'virtual_pin_content',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to a new world of privileges`
  String get virtual_card_pin_success {
    return Intl.message(
      'Welcome to a new world of privileges',
      name: 'virtual_card_pin_success',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Amount`
  String get invalid_amount {
    return Intl.message(
      'Invalid Amount',
      name: 'invalid_amount',
      desc: '',
      args: [],
    );
  }

  /// `I am providing the consent on the following activities:`
  String get day_light_concent_title {
    return Intl.message(
      'I am providing the consent on the following activities:',
      name: 'day_light_concent_title',
      desc: '',
      args: [],
    );
  }

  /// `I acknowledge that the AGENT is acting with my full consent in processing the loan application.`
  String get day_light_concent_body_1 {
    return Intl.message(
      'I acknowledge that the AGENT is acting with my full consent in processing the loan application.',
      name: 'day_light_concent_body_1',
      desc: '',
      args: [],
    );
  }

  /// `I hereby accept the loan offered through the application.`
  String get day_light_concent_body_2 {
    return Intl.message(
      'I hereby accept the loan offered through the application.',
      name: 'day_light_concent_body_2',
      desc: '',
      args: [],
    );
  }

  /// `I confirm that the data provided by the AGENT on my behalf is accurate and authentic.`
  String get day_light_concent_body_3 {
    return Intl.message(
      'I confirm that the data provided by the AGENT on my behalf is accurate and authentic.',
      name: 'day_light_concent_body_3',
      desc: '',
      args: [],
    );
  }

  /// `I provide my consent for obtaining the Credit Information Bureau (CIB) report.`
  String get day_light_concent_body_4 {
    return Intl.message(
      'I provide my consent for obtaining the Credit Information Bureau (CIB) report.',
      name: 'day_light_concent_body_4',
      desc: '',
      args: [],
    );
  }

  /// `I authorize any transactions conducted in my account by the AGENT, if applicable.`
  String get day_light_concent_body_5 {
    return Intl.message(
      'I authorize any transactions conducted in my account by the AGENT, if applicable.',
      name: 'day_light_concent_body_5',
      desc: '',
      args: [],
    );
  }

  /// `if any`
  String get if_any {
    return Intl.message(
      'if any',
      name: 'if_any',
      desc: '',
      args: [],
    );
  }

  /// `Expired Date`
  String get expired_date {
    return Intl.message(
      'Expired Date',
      name: 'expired_date',
      desc: '',
      args: [],
    );
  }

  /// `Limit Amount`
  String get limit_amt {
    return Intl.message(
      'Limit Amount',
      name: 'limit_amt',
      desc: '',
      args: [],
    );
  }

  /// `Receiver Name`
  String get receiver_name {
    return Intl.message(
      'Receiver Name',
      name: 'receiver_name',
      desc: '',
      args: [],
    );
  }

  /// `Assessment Year`
  String get assessment_year {
    return Intl.message(
      'Assessment Year',
      name: 'assessment_year',
      desc: '',
      args: [],
    );
  }

  /// `TIN Number`
  String get tin_number {
    return Intl.message(
      'TIN Number',
      name: 'tin_number',
      desc: '',
      args: [],
    );
  }

  /// `Circle`
  String get circle {
    return Intl.message(
      'Circle',
      name: 'circle',
      desc: '',
      args: [],
    );
  }

  /// `Zone`
  String get zone {
    return Intl.message(
      'Zone',
      name: 'zone',
      desc: '',
      args: [],
    );
  }

  /// `<p><strong>INTRODUCTION</strong></p><p>We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Credit Card. If you do not understand any of them, please feel free to contact us. By signing on the signature line at the end of these Terms and Conditions, you shall be bound by these Terms and Conditions.</p><p>The Bank reserves every right to issue or reject any request for the issuance of a card without assigning any reason, and the Bank might employ verification agencies to verify the authenticity of the stated information in the application form.</p><ul><li>Airport Pick and Drop Service are offering to MTB Visa Signature Credit card and MTB MasterCard World Credit Card Holders.</li><li>This service is applicable for international flights only.</li><li>Card Holder Need to notify us at least 48 hours before travel.</li><li>For re scheduling or cancelation Card Holder Need to notify us at least 12 hours before travel</li><li><p>Complimentary Airport Pick & Drop Service will be applicable only within Dhaka city while travelling from and to Hazrat Shahjalal International Airport (HSIA), Dhaka.</p><p></p></li></ul><p><strong>1. NOTICES</strong></p><p>1.1 Instructions sent by the Customer to the Bank through facsimile communication shall be considered valid and binding on the Cardholder and the Bank may act upon instructions conveyed through this method. The Bank may use the originals of the facsimile transmissions received by the Bank and printed out on its receiving machine as evidence in any court of law.</p><p>1.2 All Card, PIN, Statement of Account, demands or any other communication under these Terms and Conditions may be delivered personally or sent by courier or ordinary post to the last known billing or any other address of the Customer and such communication shall be deemed to be to have been served on the Customer on the day of delivery if delivered by hand and on the next business day after dispatch, if sent by courier or by post.</p><p>1.3 All communications under these Terms and Conditions sent to the Customer and/or Nominated Cardholder shall be deemed to be communication sent to both.</p><p></p><p><strong>2.GENERAL</strong></p><p>a) In case of change in the schedule Arrival or Departure, it is the sole responsibility of the Customer to ensure that this change is communicated to the relevant authorities.<br>b) The Bank shall not be liable for any act done in good faith and without negligence upon the Customer\'s instructions or receipt of any information from third party or source having prejudicial effect on the interest of the Bank and/or the Customer.<br>c) The Customer authorizes the Bank at its discretion to record any such instruction and to use such records as reference.<br>d) Each of these Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.</p><p>e) The Bank shall have the right to check the service request when reasonably necessary without reference to them/him/her.</p><p>f) It is the sole responsibility of the Customer to appraise all the terms and conditions associated with the airport pick and drop service to all relevant cardholders.</p><p></p><p><strong>3.VARIATION OF TERMS</strong></p><p>i. The Bank may from time to time change the Terms and Conditions giving a 30-day notice period to customer. The revised Terms & Conditions will be displayed in the bank\'s website.<br>ii. Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Customer does not accept the proposed change, the Cardholders must terminate use of the Card by giving prior written notice to the effective date and clause 9 shall henceforth be operative.</p><p></p><p><strong>4.GOVERNING LAW</strong></p><p>The Terms and Conditions are governed by and shall be construed in accordance with the laws applicable in Bangladesh and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of Bangladesh. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.</p><p></p><p><strong>5.SMS & EMAIL SERVICES</strong></p><p>The Bank may send alerts to Cardholders relating schedule Arrival or Departure and Transactions over his/her mobile number or through email using contact information provided by the Cardholder in the application form, provided that: (i) the Bank shall provide prior notice to the Cardholder and obtain the Cardholder’s consent to receive such alerts, (ii) the Bank shall provide each Cardholder who consents to receive such alerts a means of opting out of receiving future alerts and shall not send any further alerts to a Cardholder after a Cardholder has opted out; (iii) such alerts shall not include marketing or promotional messages; and (iv) such alerts shall otherwise comply with the requirements of applicable law.</p><p></p><p>The Customer hereby agrees and accepts the above Terms and Conditions and hereby signed.</p><p>I/We have read and understood the above mentioned statements, terms & conditions. We hereby confirm that all the information we have provided in the application form is accurate, complete, and true.</p>`
  String get airport_pick_drop_terms_condition {
    return Intl.message(
      '<p><strong>INTRODUCTION</strong></p><p>We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Credit Card. If you do not understand any of them, please feel free to contact us. By signing on the signature line at the end of these Terms and Conditions, you shall be bound by these Terms and Conditions.</p><p>The Bank reserves every right to issue or reject any request for the issuance of a card without assigning any reason, and the Bank might employ verification agencies to verify the authenticity of the stated information in the application form.</p><ul><li>Airport Pick and Drop Service are offering to MTB Visa Signature Credit card and MTB MasterCard World Credit Card Holders.</li><li>This service is applicable for international flights only.</li><li>Card Holder Need to notify us at least 48 hours before travel.</li><li>For re scheduling or cancelation Card Holder Need to notify us at least 12 hours before travel</li><li><p>Complimentary Airport Pick & Drop Service will be applicable only within Dhaka city while travelling from and to Hazrat Shahjalal International Airport (HSIA), Dhaka.</p><p></p></li></ul><p><strong>1. NOTICES</strong></p><p>1.1 Instructions sent by the Customer to the Bank through facsimile communication shall be considered valid and binding on the Cardholder and the Bank may act upon instructions conveyed through this method. The Bank may use the originals of the facsimile transmissions received by the Bank and printed out on its receiving machine as evidence in any court of law.</p><p>1.2 All Card, PIN, Statement of Account, demands or any other communication under these Terms and Conditions may be delivered personally or sent by courier or ordinary post to the last known billing or any other address of the Customer and such communication shall be deemed to be to have been served on the Customer on the day of delivery if delivered by hand and on the next business day after dispatch, if sent by courier or by post.</p><p>1.3 All communications under these Terms and Conditions sent to the Customer and/or Nominated Cardholder shall be deemed to be communication sent to both.</p><p></p><p><strong>2.GENERAL</strong></p><p>a) In case of change in the schedule Arrival or Departure, it is the sole responsibility of the Customer to ensure that this change is communicated to the relevant authorities.<br>b) The Bank shall not be liable for any act done in good faith and without negligence upon the Customer\\\'s instructions or receipt of any information from third party or source having prejudicial effect on the interest of the Bank and/or the Customer.<br>c) The Customer authorizes the Bank at its discretion to record any such instruction and to use such records as reference.<br>d) Each of these Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.</p><p>e) The Bank shall have the right to check the service request when reasonably necessary without reference to them/him/her.</p><p>f) It is the sole responsibility of the Customer to appraise all the terms and conditions associated with the airport pick and drop service to all relevant cardholders.</p><p></p><p><strong>3.VARIATION OF TERMS</strong></p><p>i. The Bank may from time to time change the Terms and Conditions giving a 30-day notice period to customer. The revised Terms & Conditions will be displayed in the bank\\\'s website.<br>ii. Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Customer does not accept the proposed change, the Cardholders must terminate use of the Card by giving prior written notice to the effective date and clause 9 shall henceforth be operative.</p><p></p><p><strong>4.GOVERNING LAW</strong></p><p>The Terms and Conditions are governed by and shall be construed in accordance with the laws applicable in Bangladesh and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of Bangladesh. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.</p><p></p><p><strong>5.SMS & EMAIL SERVICES</strong></p><p>The Bank may send alerts to Cardholders relating schedule Arrival or Departure and Transactions over his/her mobile number or through email using contact information provided by the Cardholder in the application form, provided that: (i) the Bank shall provide prior notice to the Cardholder and obtain the Cardholder’s consent to receive such alerts, (ii) the Bank shall provide each Cardholder who consents to receive such alerts a means of opting out of receiving future alerts and shall not send any further alerts to a Cardholder after a Cardholder has opted out; (iii) such alerts shall not include marketing or promotional messages; and (iv) such alerts shall otherwise comply with the requirements of applicable law.</p><p></p><p>The Customer hereby agrees and accepts the above Terms and Conditions and hereby signed.</p><p>I/We have read and understood the above mentioned statements, terms & conditions. We hereby confirm that all the information we have provided in the application form is accurate, complete, and true.</p>',
      name: 'airport_pick_drop_terms_condition',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load image`
  String get failed_load_image {
    return Intl.message(
      'Failed to load image',
      name: 'failed_load_image',
      desc: '',
      args: [],
    );
  }

  /// `No Virtual Card Found`
  String get no_virtual_card {
    return Intl.message(
      'No Virtual Card Found',
      name: 'no_virtual_card',
      desc: '',
      args: [],
    );
  }

  /// `Want to create new virtual card?\n Click Apply Now button`
  String get no_virtual_card_details {
    return Intl.message(
      'Want to create new virtual card?\n Click Apply Now button',
      name: 'no_virtual_card_details',
      desc: '',
      args: [],
    );
  }

  /// `Please upload image`
  String get upload_image_alert {
    return Intl.message(
      'Please upload image',
      name: 'upload_image_alert',
      desc: '',
      args: [],
    );
  }

  /// `Please select account`
  String get select_account_alert {
    return Intl.message(
      'Please select account',
      name: 'select_account_alert',
      desc: '',
      args: [],
    );
  }

  /// `Please select card`
  String get select_card_alert {
    return Intl.message(
      'Please select card',
      name: 'select_card_alert',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter Your Binimoy VID, Mobile No &\nSelect default account`
  String get please_enter_your_idtp_id {
    return Intl.message(
      'Please Enter Your Binimoy VID, Mobile No &\nSelect default account',
      name: 'please_enter_your_idtp_id',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy VID`
  String get binimoy_vid {
    return Intl.message(
      'Binimoy VID',
      name: 'binimoy_vid',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy Mobile No`
  String get binimoy_mobile {
    return Intl.message(
      'Binimoy Mobile No',
      name: 'binimoy_mobile',
      desc: '',
      args: [],
    );
  }

  /// `Add Id`
  String get add_id {
    return Intl.message(
      'Add Id',
      name: 'add_id',
      desc: '',
      args: [],
    );
  }

  /// `If Your Do Not Have Binimoy VID\nYou Can Register Here`
  String get if_your_dont_have_your_idtp_id_you_can_register_here {
    return Intl.message(
      'If Your Do Not Have Binimoy VID\nYou Can Register Here',
      name: 'if_your_dont_have_your_idtp_id_you_can_register_here',
      desc: '',
      args: [],
    );
  }

  /// `New Registration`
  String get new_registation {
    return Intl.message(
      'New Registration',
      name: 'new_registation',
      desc: '',
      args: [],
    );
  }

  /// `Select default A/C`
  String get select_default_account {
    return Intl.message(
      'Select default A/C',
      name: 'select_default_account',
      desc: '',
      args: [],
    );
  }

  /// `Set Alias for this account`
  String get set_alias_for_this_account {
    return Intl.message(
      'Set Alias for this account',
      name: 'set_alias_for_this_account',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy Registration`
  String get binimoy_registration {
    return Intl.message(
      'Binimoy Registration',
      name: 'binimoy_registration',
      desc: '',
      args: [],
    );
  }

  /// `Financial Information`
  String get financial_information {
    return Intl.message(
      'Financial Information',
      name: 'financial_information',
      desc: '',
      args: [],
    );
  }

  /// `Personal Info`
  String get personal_info {
    return Intl.message(
      'Personal Info',
      name: 'personal_info',
      desc: '',
      args: [],
    );
  }

  /// `Contacts Information`
  String get contatcs_informations {
    return Intl.message(
      'Contacts Information',
      name: 'contatcs_informations',
      desc: '',
      args: [],
    );
  }

  /// `Address 1`
  String get address_1 {
    return Intl.message(
      'Address 1',
      name: 'address_1',
      desc: '',
      args: [],
    );
  }

  /// `Address 2`
  String get address_2 {
    return Intl.message(
      'Address 2',
      name: 'address_2',
      desc: '',
      args: [],
    );
  }

  /// `Select District`
  String get select_district {
    return Intl.message(
      'Select District',
      name: 'select_district',
      desc: '',
      args: [],
    );
  }

  /// `Postal Code`
  String get postal_code {
    return Intl.message(
      'Postal Code',
      name: 'postal_code',
      desc: '',
      args: [],
    );
  }

  /// `TIN`
  String get tin {
    return Intl.message(
      'TIN',
      name: 'tin',
      desc: '',
      args: [],
    );
  }

  /// `PIN Setup`
  String get pin_setup {
    return Intl.message(
      'PIN Setup',
      name: 'pin_setup',
      desc: '',
      args: [],
    );
  }

  /// `Set 6 Digits Binimoy PIN`
  String get binimoy_pin {
    return Intl.message(
      'Set 6 Digits Binimoy PIN',
      name: 'binimoy_pin',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Binimoy VID`
  String get invalid_idtp_pin {
    return Intl.message(
      'Invalid Binimoy VID',
      name: 'invalid_idtp_pin',
      desc: '',
      args: [],
    );
  }

  /// `Set Binimoy PIN`
  String get idtp_pin {
    return Intl.message(
      'Set Binimoy PIN',
      name: 'idtp_pin',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy VID is available`
  String get username_available {
    return Intl.message(
      'Binimoy VID is available',
      name: 'username_available',
      desc: '',
      args: [],
    );
  }

  /// `Set Nickname`
  String get set_nickname {
    return Intl.message(
      'Set Nickname',
      name: 'set_nickname',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy VID Number`
  String get binimoy_vid_number {
    return Intl.message(
      'Binimoy VID Number',
      name: 'binimoy_vid_number',
      desc: '',
      args: [],
    );
  }

  /// `Bininmoy`
  String get bininmoy {
    return Intl.message(
      'Bininmoy',
      name: 'bininmoy',
      desc: '',
      args: [],
    );
  }

  /// `Enter VID`
  String get enter_vid {
    return Intl.message(
      'Enter VID',
      name: 'enter_vid',
      desc: '',
      args: [],
    );
  }

  /// `Alias Name`
  String get alias_name {
    return Intl.message(
      'Alias Name',
      name: 'alias_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter Alias Name`
  String get enter_alias_name {
    return Intl.message(
      'Enter Alias Name',
      name: 'enter_alias_name',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary Email (Optional)`
  String get beneficiary_email_optional_field {
    return Intl.message(
      'Beneficiary Email (Optional)',
      name: 'beneficiary_email_optional_field',
      desc: '',
      args: [],
    );
  }

  /// `Enter Email Address`
  String get enter_email_address {
    return Intl.message(
      'Enter Email Address',
      name: 'enter_email_address',
      desc: '',
      args: [],
    );
  }

  /// `Add Binimoy Beneficiary`
  String get add_binimoy_beneficiary {
    return Intl.message(
      'Add Binimoy Beneficiary',
      name: 'add_binimoy_beneficiary',
      desc: '',
      args: [],
    );
  }

  /// `Transfer History`
  String get transfer_history {
    return Intl.message(
      'Transfer History',
      name: 'transfer_history',
      desc: '',
      args: [],
    );
  }

  /// `Transfer History not Available`
  String get transfer_history_not_available {
    return Intl.message(
      'Transfer History not Available',
      name: 'transfer_history_not_available',
      desc: '',
      args: [],
    );
  }

  /// `Cheque Book Date`
  String get cheque_date {
    return Intl.message(
      'Cheque Book Date',
      name: 'cheque_date',
      desc: '',
      args: [],
    );
  }

  /// `Select Document Type`
  String get select_document_type {
    return Intl.message(
      'Select Document Type',
      name: 'select_document_type',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy History`
  String get binimoy_history {
    return Intl.message(
      'Binimoy History',
      name: 'binimoy_history',
      desc: '',
      args: [],
    );
  }

  /// `Add Account Settings`
  String get add_account_settings {
    return Intl.message(
      'Add Account Settings',
      name: 'add_account_settings',
      desc: '',
      args: [],
    );
  }

  /// `Invalid password`
  String get invalid_password {
    return Intl.message(
      'Invalid password',
      name: 'invalid_password',
      desc: '',
      args: [],
    );
  }

  /// `Invalid confirm password`
  String get confirm_invalid_password {
    return Intl.message(
      'Invalid confirm password',
      name: 'confirm_invalid_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter alias`
  String get please_enter_alias {
    return Intl.message(
      'Please enter alias',
      name: 'please_enter_alias',
      desc: '',
      args: [],
    );
  }

  /// `Select Account Purpose`
  String get select_account_purpose {
    return Intl.message(
      'Select Account Purpose',
      name: 'select_account_purpose',
      desc: '',
      args: [],
    );
  }

  /// `Default Credit A/C`
  String get default_credit_ac {
    return Intl.message(
      'Default Credit A/C',
      name: 'default_credit_ac',
      desc: '',
      args: [],
    );
  }

  /// `Default Debit A/C`
  String get default_debit_ac {
    return Intl.message(
      'Default Debit A/C',
      name: 'default_debit_ac',
      desc: '',
      args: [],
    );
  }

  /// `Default RTP Receiving A/C`
  String get default_rtp_receiving_ac {
    return Intl.message(
      'Default RTP Receiving A/C',
      name: 'default_rtp_receiving_ac',
      desc: '',
      args: [],
    );
  }

  /// `Binimoy Account Setting`
  String get binimoy_account_setting {
    return Intl.message(
      'Binimoy Account Setting',
      name: 'binimoy_account_setting',
      desc: '',
      args: [],
    );
  }

  /// `No account data available`
  String get no_account_data_available {
    return Intl.message(
      'No account data available',
      name: 'no_account_data_available',
      desc: '',
      args: [],
    );
  }

  /// `'N/A'`
  String get n_a {
    return Intl.message(
      '\'N/A\'',
      name: 'n_a',
      desc: '',
      args: [],
    );
  }

  /// `As Debit Account`
  String get as_debit_account {
    return Intl.message(
      'As Debit Account',
      name: 'as_debit_account',
      desc: '',
      args: [],
    );
  }

  /// `Select Account Purpose (Multiple Allowed)`
  String get select_account_purpose_multiple_allowed {
    return Intl.message(
      'Select Account Purpose (Multiple Allowed)',
      name: 'select_account_purpose_multiple_allowed',
      desc: '',
      args: [],
    );
  }

  /// `This device is rooted. You can't use this app.`
  String get rooted_device_detected {
    return Intl.message(
      'This device is rooted. You can\'t use this app.',
      name: 'rooted_device_detected',
      desc: '',
      args: [],
    );
  }

  /// `Activate your account`
  String get activate_account {
    return Intl.message(
      'Activate your account',
      name: 'activate_account',
      desc: '',
      args: [],
    );
  }

  /// `If you do not have the activation code please use 'Resend' button, If you already have the key then input that code`
  String get do_not_have_the_activation {
    return Intl.message(
      'If you do not have the activation code please use \'Resend\' button, If you already have the key then input that code',
      name: 'do_not_have_the_activation',
      desc: '',
      args: [],
    );
  }

  /// `Activate`
  String get activate {
    return Intl.message(
      'Activate',
      name: 'activate',
      desc: '',
      args: [],
    );
  }

  /// `Positive Pay`
  String get positive_pay {
    return Intl.message(
      'Positive Pay',
      name: 'positive_pay',
      desc: '',
      args: [],
    );
  }

  /// `Stop Cheque`
  String get stop_Cheque {
    return Intl.message(
      'Stop Cheque',
      name: 'stop_Cheque',
      desc: '',
      args: [],
    );
  }

  /// `Self Registration`
  String get self_registration {
    return Intl.message(
      'Self Registration',
      name: 'self_registration',
      desc: '',
      args: [],
    );
  }

  /// `User ID & Password`
  String get user_id_assword {
    return Intl.message(
      'User ID & Password',
      name: 'user_id_assword',
      desc: '',
      args: [],
    );
  }

  /// `Password should not be less than 8 characters`
  String get password_rule_validation {
    return Intl.message(
      'Password should not be less than 8 characters',
      name: 'password_rule_validation',
      desc: '',
      args: [],
    );
  }

  /// `Beneficiary Photo`
  String get beneficiary_photo {
    return Intl.message(
      'Beneficiary Photo',
      name: 'beneficiary_photo',
      desc: '',
      args: [],
    );
  }

  /// `Upload Beneficiary Photo`
  String get beneficiary_photo_desc {
    return Intl.message(
      'Upload Beneficiary Photo',
      name: 'beneficiary_photo_desc',
      desc: '',
      args: [],
    );
  }

  /// `Login with PIN`
  String get login_with_pin {
    return Intl.message(
      'Login with PIN',
      name: 'login_with_pin',
      desc: '',
      args: [],
    );
  }

  /// `Enter valid 6 digit pin`
  String get pin_error {
    return Intl.message(
      'Enter valid 6 digit pin',
      name: 'pin_error',
      desc: '',
      args: [],
    );
  }

  /// `Registration Method`
  String get registration_method {
    return Intl.message(
      'Registration Method',
      name: 'registration_method',
      desc: '',
      args: [],
    );
  }

  /// `Register with Card`
  String get register_with_card {
    return Intl.message(
      'Register with Card',
      name: 'register_with_card',
      desc: '',
      args: [],
    );
  }

  /// `Register with Account`
  String get register_with_account {
    return Intl.message(
      'Register with Account',
      name: 'register_with_account',
      desc: '',
      args: [],
    );
  }

  /// `Inbox`
  String get inbox {
    return Intl.message(
      'Inbox',
      name: 'inbox',
      desc: '',
      args: [],
    );
  }

  /// `One Time Password`
  String get one_time_password {
    return Intl.message(
      'One Time Password',
      name: 'one_time_password',
      desc: '',
      args: [],
    );
  }

  /// `User Account Information`
  String get user_account_information {
    return Intl.message(
      'User Account Information',
      name: 'user_account_information',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'bn'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
