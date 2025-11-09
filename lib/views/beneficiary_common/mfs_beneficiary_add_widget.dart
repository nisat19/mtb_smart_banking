// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/constant.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

bool _enableSubmit = false;
bool isGrantedForiOS = false;
bool isGrantedForAndroid = false;
String mfsBeneficiaryNo = '';
late OverlayEntry loader;
String appSignature = "";
String mobNumber = '';
String userOtpRefCode = '';
String userOtpValue = '';
List<Contact> contactListForiOS = [];
final mfsNameStrValue = StateProvider<String>((ref) => "");
final mfsTypeIdIntValue = StateProvider<int>((ref) => -1);
final mfsServiceTypeStrValue = StateProvider<String>((ref) => "");
final mfsPurposeIdValue = StateProvider((ref) => 0);
TextEditingController mfsInputMobileController = TextEditingController();
TextEditingController mfsInputNameController = TextEditingController();
TextEditingController emailController = TextEditingController();

class MfsBeneficiaryAddWidget extends ConsumerStatefulWidget {
  const MfsBeneficiaryAddWidget({super.key});

  @override
  ConsumerState<MfsBeneficiaryAddWidget> createState() =>
      _MfsBeneficiaryAddWidget();
}

class _MfsBeneficiaryAddWidget extends ConsumerState<MfsBeneficiaryAddWidget>
    implements
        MFSSelectionCallbacks,
        ContactSelectionCallbacks,
        OTPInputWidgetCallback {
  String nickname = '';
  String accountMobNumber = '';
  String emailAddress = '';
  final _formKey = GlobalKey<FormState>();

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
    final mfsName = ref.watch(mfsNameStrValue);

    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(context, "Add Beneficiary", false),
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
                            MFSTypeSelectionWidget(
                              mfsSelectionCallbacks: this,
                            ),
                            const SizedBox(height: 16.0),
                            if (mfsName.isNotEmpty)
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
                                        controller: mfsInputMobileController,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(12),
                                        ],
                                        label: S.of(context).mobileNumber,
                                        hint: "01 ___ ___ __ __",
                                        textInputType: TextInputType.number,
                                        suffixIcon: IconButton(
                                            icon: Icon(Icons.phone,
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.primaryAltarColor ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                            onPressed: () async {
                                              /* AppHelper.of(context)
                                                              .showContactBottomModal(
                                                                  this); */

                                              if (Platform.isIOS) {
                                                List<Contact> data =
                                                    await fetchContactsiOS();
                                                if (isGrantedForiOS) {
                                                  AppHelper.of(context)
                                                      .showContactBottomModal(
                                                          this, data, []);
                                                } else {
                                                  // print(
                                                  //     'is not getting permission');
                                                  // ignore: use_build_context_synchronously
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return AlertDialog(
                                                          content: Text(
                                                            'Not getting contact permission',
                                                            style: textBody.copyWith(
                                                                color: Theme.of(
                                                                            context)
                                                                        .extension<
                                                                            CustomThemes>()
                                                                        ?.textPrimary ??
                                                                    Theme.of(
                                                                            context)
                                                                        .colorScheme
                                                                        .primary),
                                                          ),
                                                        );
                                                      });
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
                                                        return AlertDialog(
                                                          content: Text(
                                                            'Not getting contact permission',
                                                            style: textBody
                                                                .copyWith(
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary,
                                                            ),
                                                          ),
                                                        );
                                                      });
                                                }

                                                /* AppHelper.of(context)
                                                            .showContactBottomModal(
                                                                this, []);*/
                                              }
                                            }),
                                        validator: (input) => input!.isEmpty
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : input.length < 11
                                                ? S.of(context).invalidNumber
                                                : null,
                                      ),
                                      FormFieldStyle(
                                        controller: mfsInputNameController,
                                        label: 'Nick Name',
                                        hint: "___ ___ ____",
                                        // validator: (input) => input!
                                        //         .isEmpty
                                        //     ? S
                                        //         .of(context)
                                        //         .fieldShouldNotBeEmpty
                                        //     : input.length < 2
                                        //         ? 'Invalid Name'
                                        //         : null,
                                        validator: (input) {
                                          if (input == null || input.isEmpty) {
                                            return S
                                                .of(context)
                                                .fieldShouldNotBeEmpty;
                                          } else if (input.length < 2) {
                                            return 'Invalid Name';
                                          } else if (!_isValidEnglishName(
                                              input)) {
                                            return 'Name should not contain special characters \n & only English letters are allowed';
                                          }
                                          return null;
                                        },
                                        textInputType: TextInputType.name,
                                      ),
                                      const SizedBox(height: 16),
                                      FormFieldStyle(
                                        controller: emailController,
                                        label: S.of(context).email_optional,
                                        hint: "example@mail.com",
                                        validator: (input) =>
                                            input!.isNotEmpty &&
                                                    !input.isValidEmail()
                                                ? S.of(context).invalidEmail
                                                : null,
                                        textInputType:
                                            TextInputType.emailAddress,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            const SizedBox(height: 20),
                            if (mfsName.isNotEmpty)
                              Text(
                                'You can add only $mfsName customer account number',
                                style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                CustomButton(
                  color: Theme.of(context)
                      .colorScheme
                      .primary, // Replace with your color
                  onPressed: _enableSubmit
                      ? () async {
                          AppHelper.unfocus();
                          submitForm();
                        }
                      : null,
                  text: S.of(context).submit,
                  isDefault: true,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // bool _isValidName(String input) {
  //   final RegExp nameRegExp = RegExp(r'^[a-zA-Z\s]+$');
  //   return nameRegExp.hasMatch(input);
  // }

  bool _isValidEnglishName(String input) {
    final RegExp englishNameRegExp = RegExp(r'^[a-zA-Z\s]+$');
    return englishNameRegExp.hasMatch(input);
  }

  @override
  void onMFSTypeSelection(
      TransferTypeResponseData mfsData, String mfsName, int mfsId) {
    // TODO: implement onMFSTypeSelection

    setState(() {
      ref.read(mfsNameStrValue.notifier).state = mfsData.name ?? '';
      ref.read(mfsTypeIdIntValue.notifier).state =
          mfsId; //mfsServiceTypeStrValue
      ref.read(mfsServiceTypeStrValue.notifier).state =
          mfsData.serviceType ?? '';
      ref.read(mfsPurposeIdValue.notifier).state = mfsData.oTPId ?? 0;
    });
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection

    setState(() {
      mfsBeneficiaryNo = contactNumber;
      mfsInputMobileController.text = contactNumber;
      mfsInputNameController.text = contactname;
    });
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> submitForm() async {
    nickname = mfsInputNameController.text;
    accountMobNumber = mfsInputMobileController.text;
    emailAddress = emailController.text;

    if (ref.read(mfsNameStrValue) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    }

    if (mfsBeneficiaryNo.isEmpty && mfsInputMobileController.text.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_receiver_beneficiary,
          isWarning: true);
      return;
    }
    if (nickname.isEmpty) {
      showCustomSnackBar(context, S.of(context).enter_nick_name,
          isWarning: true);
      return;
    }
    // if (emailAddress.isEmpty) {
    //   showCustomSnackBar(context, S.of(context).enter_email, isWarning: true);
    //   return;
    // }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    if (mfsBeneficiaryNo.isEmpty) {
      mobNumber = accountMobNumber;
    } else {
      mobNumber = mfsBeneficiaryNo;
    }
    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await ref
            .read(mfsServiceTypeStrValue) //
            .encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await ref
            .read(mfsPurposeIdValue)
            .toString()
            .encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await ''.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await mobNumber.encrypted(),
            amount: await ''.encrypted(),
            txnType: await ref.read(mfsServiceTypeStrValue).encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: '${ref.read(mfsServiceTypeStrValue)} Account No',
              value: mobNumber),
          NameValuePairModel(name: 'Nick name', value: nickname),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    saveMfsBeneficiaryRequest();
  }

  @override
  void dispose() {
    mfsInputMobileController.text = '';
    mfsInputNameController.text = '';
    emailController.text = '';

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
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  Future<void> saveMfsBeneficiaryRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (ref.read(mfsNameStrValue) == "") {
      if (context.mounted) {
        showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await ref.read(mfsServiceTypeStrValue).encrypted());

    if (mfsBeneficiaryNo.isEmpty) {
      mobNumber = accountMobNumber;
    } else {
      mobNumber = mfsBeneficiaryNo;
    }

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: ref.read(mfsServiceTypeStrValue),
        beneficiaryType: ref.read(mfsServiceTypeStrValue),
        beneficiaryAccountNo: mobNumber,
        beneficiaryAccountNickName: nickname,
        beneficiaryAccountName: nickname,
        beneficiaryMobileNo: mobNumber,
        beneficiaryEmailAddress: emailAddress,
        beneficiaryId: '',
        beneficiaryBankId: '',
        beneficiaryBankCode: '',
        beneficiaryDistrictId: '',
        beneficiaryBranchId: '',
        beneficiaryRoutingNo: '',
        beneficiaryIdentificationNo: '',
        beneficiaryServiceTypeId: '',
        beneficiaryStatus: '');

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                ref.read(mfsServiceTypeStrValue), 'Save'))
            .future);
    AppHelper.hideLoader(loader);

    String msg = S.of(context).failed_process;
    bool isValid = false;
    if (response != null && response.globalResponse != null) {
      isValid = response.globalResponse!.isValid!;
      try {
        msg = await response.globalResponse!.executionMessage!.decrypted();
      } catch (_) {
        msg = response.globalResponse!.executionMessage ??
            S.of(context).failed_process;
      }
    }
    
    final data = SuccessFailedDom(
        isSuccess: isValid,
        title: isValid ? 'MFS Beneficiary Added' : 'Failed to add MFS',
        message: msg,
        buttonType: ButtonType.home);
    Navigator.of(context)
        .pushNamed('/CommonSuccessFailedScreen', arguments: data);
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
              color: Colors.transparent, // Container background color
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
