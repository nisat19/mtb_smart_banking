// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:permission_handler/permission_handler.dart';

bool _enableSubmit = false;
bool isGrantedForiOS = false;
bool isGrantedForAndroid = false;
String benMobNoContactSelection = '';
late OverlayEntry loader;
String appSignature = "";
String mobNumber = '';
String userOtpRefCode = '';
String userOtpValue = '';
List<Contact> contactListForiOS = [];

TextEditingController contactMobileController = TextEditingController();
TextEditingController contactNameController = TextEditingController();

class RegistrationMobileVerificationStepOne extends ConsumerStatefulWidget {
  const RegistrationMobileVerificationStepOne({super.key});

  @override
  ConsumerState<RegistrationMobileVerificationStepOne> createState() =>
      _RegistrationMobileVerificationStepOne();
}

class _RegistrationMobileVerificationStepOne
    extends ConsumerState<RegistrationMobileVerificationStepOne>
    implements
        ContactSelectionCallbacks,
        SourceDestinationCallbacks,
        OTPInputWidgetCallback {
  final _formKey = GlobalKey<FormState>();
  var otpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  checkFormValidation() {
    return _formKey.currentState != null && !_formKey.currentState!.validate();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).self_registration, true),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        onChanged: () => setState(() => _enableSubmit =
                            _formKey.currentState != null &&
                                _formKey.currentState!.validate()),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8.0),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FormFieldStyle(
                                        controller: contactMobileController,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(
                                              14), // Limit to 12 characters
                                          FilteringTextInputFormatter
                                              .digitsOnly, // Allow only numeric input
                                        ],
                                        label: S.of(context).mobileNumber,
                                        hint: "01 ___ ___ __ __",
                                        textInputType: TextInputType.number,
                                        suffixIcon: IconButton(
                                          icon: Icon(Icons.phone,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                          onPressed: () async {
                                            if (Platform.isIOS) {
                                              List<Contact> data =
                                                  await fetchContactsiOS();
                                              if (isGrantedForiOS) {
                                                AppHelper.of(context)
                                                    .showContactBottomModal(
                                                        this, data, []);
                                              } else {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return const AlertDialog(
                                                      content: Text(
                                                          'Not getting contact permission'),
                                                    );
                                                  },
                                                );
                                              }
                                            } else {
                                              List<Contact> data =
                                                  await fetchContactsAndroid();

                                              if (isGrantedForAndroid) {
                                                AppHelper.of(context)
                                                    .showContactBottomModal(
                                                        this, [], data);
                                              } else {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return const AlertDialog(
                                                      content: Text(
                                                          'Not getting contact permission'),
                                                    );
                                                  },
                                                );
                                              }
                                            }
                                          },
                                        ),
                                        validator: (input) => input!.isEmpty
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : input.length < 11
                                                ? S.of(context).invalidNumber
                                                : null,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Notes:',
                                      style: textBody.copyWith(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    const BulletPoint(
                                      text:
                                          'A valid mobile number is required to complete the self-registration process.',
                                    ),
                                    const BulletPoint(
                                      text:
                                          'If your personal number is not linked to any of your MTB accounts/cards, please visit your nearest branch to update your information.',
                                    ),
                                    const BulletPoint(
                                      text:
                                          'You can easily add additional accounts or cards after successfully completing the registration process.',
                                    ),
                                    const SizedBox(height: 16),
                                    const Divider(),
                                    Text(
                                      'For further support, please contact us at 16219 (local) or +8809604016219 (international).',
                                      style: textBody.copyWith(
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  CustomButton(
                    color: Theme.of(context).colorScheme.primary,
                    onPressed: _enableSubmit
                        ? () async {
                            if (_formKey.currentContext != null &&
                                _formKey.currentState!.validate()) {
                              verifyUserMobileInfo(context, ref);
                            }
                          }
                        : null,
                    text: S.of(context).next,
                    isDefault: true,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Verify User Details
  Future<void> verifyUserMobileInfo(BuildContext context, WidgetRef ref) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    if (context.mounted) {
      loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
    }

    String uniqueRegistrationNo = AppHelper.generateUniqueId();
    final verifyResponse = await ref.read(validateUserMobileProvider(
            VerificationData(
                userMobileNo: contactMobileController.text,
                selfRegistrationReferenceNo: uniqueRegistrationNo,
                oTPReferenceNumber: otpRefCode))
        .future);

    if (verifyResponse.globalResponse.isValid! &&
        verifyResponse.verificationData != null) {
      otpRefCode = verifyResponse.verificationData!.oTPReferenceCode ?? '';

      SelfRegistrationInfo info = SelfRegistrationInfo(
          selfRegistrationReferenceNo: uniqueRegistrationNo,
          verificationDataResponse: verifyResponse.verificationData!,
          os: Platform.isAndroid ? 'Android' : 'IOS',
          browser: Platform.isAndroid ? 'Android' : 'IOS',
          mobileNumber: contactMobileController.text,
          registrationBy: '',
          userName: '',
          userPassword: '',
          userPasswordReType: '',
          accountNumber: '',
          otpReferenceCode: otpRefCode);
      Navigator.of(context)
          .pushNamed('/RegistrationVerifyMobileOtp', arguments: info);
      otpRefCode = '';
    } else {
      // log("Hello--->>> ${verifyResponse.globalResponse.executionMessage}");
      // if (context.mounted) {
      //   AppHelper.showSnackbar(
      //       context, verifyResponse.globalResponse.executionMessage ?? '');
      // }
      showAlertMsg(verifyResponse.globalResponse.executionMessage ??
          S.of(context).failed_load_info);
    }

    AppHelper.hideLoader(loader);
  }

  void showAlertMsg(String msg) {
    showDialog(
        barrierDismissible: true,
        context: context,
        builder: (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(
                  child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomStyle.of(context).getCBoxdecortion(),
                  padding: const EdgeInsets.all(8.0),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      Text(
                        msg,
                        style: textLarge.copyWith(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 16.0),
                        child: Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/png/mtb_plc_logo.png',
                            height: 60,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 16.0),
                        child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              S.of(context).green_banking_msg,
                              textAlign: TextAlign.center,
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.primaryAltarColor ??
                                      Theme.of(context).colorScheme.primary),
                            )),
                      ),
                      SizedBox(
                        height: minHeight,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: MiniButton(
                              isDefault: false,
                              text: S.of(context).close,
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                          Expanded(
                            child: MiniButton(
                              isDefault: true,
                              text: "Register From Web",
                              onPressed: () {
                                AppHelper.launchURL(
                                    "https://ibank.mutualtrustbank.com/login/login.aspx");
                              },
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              )),
            )));
  }

  bool _isValidEnglishName(String input) {
    final RegExp englishNameRegExp = RegExp(r'^[a-zA-Z\s]+$');
    return englishNameRegExp.hasMatch(input);
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection

    setState(() {
      benMobNoContactSelection = contactNumber;
      contactMobileController.text = contactNumber;
      contactNameController.text = contactname;
    });
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    // TODO: implement onSubmitOTP
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
  }

  @override
  void dispose() {
    contactMobileController.text = '';
    super.dispose();
  }

  @override
  void resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    SendOTPRes? response = await ref
        .read(transferOTPProvider(ref.read(otpDataStateProvider)).future);
    AppHelper.hideLoader(loader);

    if (context.mounted) {
      showCustomSnackBar(
          context,
          (await response?.globalResponse?.executionMessage
                  .toString()
                  .decrypted()) ??
              "");
      print('Resend Timer Start initiated');
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    // TODO: implement onSourceDestinationAccCardSelect
  }
}

class BulletPoint extends StatelessWidget {
  final String text;
  const BulletPoint({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• ',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          Expanded(
            child: Text(
              text,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}

Future<List<Contact>> fetchContactsAndroid() async {
  List<Contact> contacts = [];
  if (Platform.isAndroid) {
    isGrantedForAndroid = await Permission.contacts.status.isGranted;
    if (!isGrantedForAndroid) {
      isGrantedForAndroid = await Permission.contacts.request().isGranted;
    }
    if (isGrantedForAndroid) {
      contacts = await FastContacts.getAllContacts();
      // Filter out contacts without phone numbers
      contacts = contacts
          .where((contact) =>
              contact.phones.isNotEmpty && contact.displayName.isNotEmpty)
          .toList();
      // Sort contacts alphabetically by display name
      contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
    }
  }
  return contacts;
}

Future<List<Contact>> fetchContactsiOS() async {
  List<Contact> contacts = [];
  var result = await AppHelper.platform
      .invokeMethod('checkContactPermission', {'data': ''});
  final data = jsonDecode(result);
  if (data.length < 1) {
    print('data length');
    debugPrint('data length');
    // ignore: use_build_context_synchronously
    isGrantedForiOS = false;
  } else {
    isGrantedForiOS = true;
  }
  for (var i = 0; i < data.length; i++) {
    var dataObj = data[i];
    var phoneNumbers = dataObj['phones'];

    if (phoneNumbers.length > 0 && dataObj['displayName'].isNotEmpty) {
      List<Phone> phones = [];
      for (var j = 0; j < phoneNumbers.length; j++) {
        var phoneObj = Phone(number: phoneNumbers[j], label: '');
        phones.add(phoneObj);
      }
      var contact = Contact(
          id: '',
          phones: phones,
          emails: const [],
          structuredName: StructuredName(
              // displayName: '${dataObj['displayName']} >>> ${phones.length}',
              displayName: dataObj['displayName'],
              namePrefix: dataObj['displayName'],
              givenName: dataObj['displayName'],
              middleName: dataObj['displayName'],
              familyName: dataObj['displayName'],
              nameSuffix: dataObj['displayName']),
          organization: null);
      contacts.add(contact);
    }
  }
  contactListForiOS = contacts;
  // Sort contacts alphabetically by display name
  contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
  return contacts;
}

class MFSResultDialog extends StatelessWidget {
  String msg;

  MFSResultDialog({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
          child: Wrap(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white, // Container background color
              borderRadius: BorderRadius.circular(8.0), // Set the corner radius
            ),
            child: Column(
              children: [
                Text(
                  msg, // "Successfully Switched to\nTransation Mode",
                  style: textTitle.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: minHeight,
                ),
                MiniButton(
                  text: S.of(context).back,
                  onPressed: () async {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          )
        ],
      )),
    );
  }
}
