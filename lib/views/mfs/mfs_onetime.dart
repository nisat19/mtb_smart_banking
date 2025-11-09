import 'dart:convert';
import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget_mfs.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

final mobileText = StateProvider<String>((ref) => "");
final nameText = StateProvider<String>((ref) => "");

final transactionType = StateProvider<String>((ref) => "");
final mfsNameStr = StateProvider<String>((ref) => "");
final mfsTypeIdInt = StateProvider<int>((ref) => -1);
final mfsPurposeStr = StateProvider<String>((ref) => "");
final mfsPurposeId = StateProvider((ref) => 0);
String appSignature = "";

class MFSOneTime extends ConsumerStatefulWidget {
  //int value;
  //MFSOneTime(int i, {super.key, required this.value});
  const MFSOneTime({super.key});

  @override
  ConsumerState<MFSOneTime> createState() => _MFSOneTimeState();
}

class _MFSOneTimeState extends ConsumerState<MFSOneTime>
    with WidgetsBindingObserver
    implements
        MfsAmountCallbacks,
        SourceDestinationCallbacks,
        MFSSelectionCallbacks,
        OTPInputWidgetCallback,
        ContactSelectionCallbacks {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  String mfsName = '';
  late TransferTypeResponseData mfsDataObj;

  String transferAmount = '';

  String remarks = '';

  double serviceCharge = 0;
  double vat = 0;

  String chargeVat = '';

  String receiverBeneficiaryNo = '';
  String receiverType = '';
  late OverlayEntry loader;

  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';

  String sourceType = '';
  String mobNumber = '';

  String sourceCardClientId = '';

  String userOtpRefCode = '';
  String userOtpValue = '';

  String selectedContactName = '';
  String selectedContactNumber = '';
  List<Contact> contacts = [];
  List<Contact> contactListForiOS = [];
  bool isGrantedForiOS = false;
  bool isGrantedForAndroid = false;
  //new
  bool _isChecked = false; //0 for saved ben and 1 for temporary
  bool savedBeneficiary = false;
  TextEditingController userMobController = TextEditingController();
  TextEditingController userNameController = TextEditingController();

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

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // SizeConfig().init(context);

    // return SafeArea(
    return Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            Expanded(
              child: Form(
                key: _formKey,
                onChanged: () => setState(() => _enableSubmit =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SourceDestinationAccountCardSelectionWidget(
                                    sourceOrDestination:
                                        SourceOrDestination.source,
                                    sourceDestinationCallbacks: this,
                                    transactionType: 'MFS',
                                  ),
                                  Wrap(
                                    children: [
                                      MFSTypeSelectionWidget(
                                        mfsSelectionCallbacks: this,
                                      ),
                                      SizedBox(
                                        height: minHeight * 2,
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        widgetTitle(context, "Details"),
                                        Container(
                                          decoration: CustomStyle.of(context)
                                              .getCBoxdecortion(),
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8.0),
                                            child: Column(
                                              children: [
                                                FormFieldStyle(
                                                  controller: userMobController,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                        12),
                                                  ],
                                                  label: S
                                                      .of(context)
                                                      .mobileNumber,
                                                  hint: "01 ___ ___ __ __",
                                                  textInputType:
                                                      TextInputType.number,
                                                  suffixIcon: IconButton(
                                                      icon: Icon(
                                                        Icons.phone,
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.primaryAltarColor ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                      ),
                                                      onPressed: () async {
                                                        /* AppHelper.of(context)
                                                                .showContactBottomModal(
                                                                    this); */

                                                        if (Platform.isIOS) {
                                                          List<Contact> data =
                                                              await fetchContactsiOS();
                                                          if (isGrantedForiOS) {
                                                            AppHelper.of(
                                                                    context)
                                                                .showContactBottomModal(
                                                                    this,
                                                                    data, []);
                                                          } else {
                                                            // print(
                                                            //     'is not getting permission');
                                                            // ignore: use_build_context_synchronously
                                                            showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return const AlertDialog(
                                                                    content: Text(
                                                                        'Not getting contact permission'),
                                                                  );
                                                                });
                                                          }
                                                        } else {
                                                          List<Contact> data =
                                                              await fetchContactsAndroid();

                                                          if (isGrantedForAndroid) {
                                                            AppHelper.of(
                                                                    context)
                                                                .showContactBottomModal(
                                                                    this,
                                                                    [],
                                                                    data);
                                                          } else {
                                                            // print(
                                                            //     'is not getting permission');
                                                            // ignore: use_build_context_synchronously
                                                            showDialog(
                                                                // ignore: use_build_context_synchronously
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return const AlertDialog(
                                                                    content: Text(
                                                                        'Not getting contact permission'),
                                                                  );
                                                                });
                                                          }

                                                          /* AppHelper.of(context)
                                                              .showContactBottomModal(
                                                                  this, []);*/
                                                        }
                                                      }),
                                                  validator: (input) => input!
                                                          .isEmpty
                                                      ? S
                                                          .of(context)
                                                          .fieldShouldNotBeEmpty
                                                      : input.length < 11
                                                          ? S
                                                              .of(context)
                                                              .invalidNumber
                                                          : null,
                                                ),
                                                CustomDivider(
                                                  dividerColor:
                                                      Colors.grey.shade300,
                                                  horizontalPadding: 0,
                                                  verticalPadding: minHeight,
                                                ),
                                                Wrap(
                                                  children: [
                                                    FormFieldStyle(
                                                      controller:
                                                          userNameController,
                                                      label: 'Nick Name',
                                                      hint: "___ ___ ____",
                                                      validator: (input) {
                                                        if (input!.isEmpty) {
                                                          return S
                                                              .of(context)
                                                              .fieldShouldNotBeEmpty;
                                                        } else if (input
                                                                .length <
                                                            2) {
                                                          return 'Invalid Name';
                                                        } else if (!input
                                                            .contains(RegExp(
                                                                r'^[a-zA-Z0-9\s]+$'))) {
                                                          return 'Invalid Name';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      textInputType:
                                                          TextInputType.name,
                                                    ),
                                                    SizedBox(
                                                      height: minHeight,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Checkbox(
                                                      value: _isChecked,
                                                      activeColor: Theme.of(
                                                              context)
                                                          .colorScheme
                                                          .primary, // Color when checked
                                                      checkColor: Colors.white,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          _isChecked = value!;
                                                          if (_isChecked) {
                                                            savedBeneficiary =
                                                                true;
                                                          } else {
                                                            savedBeneficiary =
                                                                false;
                                                          }
                                                        });
                                                      },
                                                    ), //'Save as Beneficiary'
                                                    Text('Save as Beneficiary',
                                                        style: textSmall),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  AmountPickerWidgetMfs(
                                    mfsAmountCallbacks: this,
                                    showAmount: true,
                                    showRemarks: true,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onPressed:
                                _enableSubmit && sourceAccCardNo.isNotEmpty
                                    ? () async {
                                        AppHelper.unfocus();
                                        submitForm();
                                      }
                                    : null,
                            text: S.of(context).transfer,
                            isDefault: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
    // );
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
      isGrantedForiOS = false;
    } else {
      isGrantedForiOS = true;
    }
    for (var i = 0; i < data.length; i++) {
      var dataObj = data[i];
      var phoneNumbers = dataObj['phones'];
      List<Phone> phones = [];
      for (var j = 0; j < phoneNumbers.length; j++) {
        var phoneObj = Phone(number: phoneNumbers[j], label: '');
        phones.add(phoneObj);
      }

      if (phoneNumbers.length > 0 && dataObj['displayName'].isNotEmpty) {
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

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> submitForm() async {
    if (ref.read(transactionType) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    }
    if (sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_source_acc_card,
          isWarning: true);
      return;
    }
    if (receiverBeneficiaryNo.isEmpty && userMobController.text.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_receiver_beneficiary,
          isWarning: true);
      return;
    }
    if (transferAmount.isEmpty) {
      showCustomSnackBar(context, S.of(context).enter_amount, isWarning: true);
      return;
    }
    if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
        (double.parse(transferAmount) + serviceCharge + vat)) {
      showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
          isWarning: true);
      return;
    }
    if (userMobController.text.isNotEmpty &&
        ref.read(transactionType) == "ROCKET") {
      if (userMobController.text.length < mfsDataObj.msisdnLength!) {
        showCustomSnackBar(context, "Please enter correct Rocket number",
            isWarning: true);
        return;
      }
    }

    double i = transferAmount.toDoubleWithTwoDecimals();

    /* if (ref.read(transactionType) == ("BKASH") && i < 50 ||
        ref.read(transactionType) == ("NAGAD") && i < 50 ||
        ref.read(transactionType) == ("OKWALLET") && i < 100 ||
        ref.read(transactionType) == ("ROCKET") && i < 100) {
      if (ref.read(transactionType) == ("BKASH") ||
          ref.read(transactionType) == ("NAGAD")) {
        //MEGHNAPAY
        showCustomSnackBar(context,
            "Payment amount is less than minimum transfer limit of 50 Taka.",
            isWarning: true);
      } else {
        showCustomSnackBar(context,
            "Payment amount is less than minimum transfer limit of 100 Taka.",
            isWarning: true);
      }
      //etAmount.requestFocus();
      return;
    } */

    if (ref.read(transactionType) == ("OKWALLET") && i < 100 ||
        ref.read(transactionType) == ("ROCKET") && i < 100) {
      showCustomSnackBar(context,
          "Payment amount is less than minimum transfer limit of 100 Taka.",
          isWarning: true);
      return;
    } else if (i < 50) {
      showCustomSnackBar(context,
          "Payment amount is less than minimum transfer limit of 50 Taka.",
          isWarning: true);
      return;
    }

    if (ref.read(transactionType) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    /* OTPPurposeTypeForMfsType stringIntMethod =
        OTPPurposeTypeForMfsType(mfsTypeId: ref.read(mfsTypeIdInt));

    // Calling the method to get the returned values
    Map<String, dynamic> values = stringIntMethod.returnStringAndInt();

    // Accessing the returned string and integer
    String purposeString = values['stringValue'];
    int purposeInt = values['intValue']; */

    if (receiverBeneficiaryNo.isEmpty) {
      mobNumber = userMobController.text;
    } else {
      mobNumber = receiverBeneficiaryNo;
    }

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await ref
            .read(mfsPurposeStr)
            .encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await ref
            .read(mfsPurposeId)
            .toString()
            .encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await mobNumber.encrypted(),
            amount: await transferAmount.encrypted(),
            txnType: await ref.read(transactionType).encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType == "CARD"
                  ? sourceAccCardNo.maskingCard()
                  : sourceAccCardNo),
          NameValuePairModel(name: 'Transfer To', value: mobNumber),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(double.parse(transferAmount) + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'MFS Type', value: ref.read(mfsNameStr)),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(
            context,
            (await response?.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
    }
  }

  @override
  void onAmountListen(String amount) {
    setState(() {
      transferAmount = amount.replaceCommasBdt();
    });
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    this.vat = double.parse(vat);
  }

  @override
  void onMFSTypeSelection(
      TransferTypeResponseData mfsData, String mfsName, int mfsId) {
    // TODO: implement onMFSTypeSelection;
    setState(() {
      this.mfsName = mfsName;
      mfsDataObj = mfsData;
      ref.read(transactionType.notifier).state = mfsData.serviceType ?? '';
      ref.read(mfsNameStr.notifier).state = mfsData.name ?? '';
      ref.read(mfsTypeIdInt.notifier).state = mfsId;
      ref.read(mfsPurposeStr.notifier).state = mfsData.purpose ?? '';
      ref.read(mfsPurposeId.notifier).state = mfsData.oTPId ?? 0;
    });
  }

  @override
  void onRemarksListen(String value) {
    // TODO: implement onRemarksListen
    remarks = value;
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    if (sourceOrDestination == SourceOrDestination.source) {
      sourceAccCardNo = selectedAccCardNumber.trim();
      sourceAvailableBalance = selectedAccCardAmount.replaceCommasBdt();
      if (sourceType == SourceType.account) {
        this.sourceType = 'ACCOUNT';
      } else {
        this.sourceType = 'CARD';
        if (cardClientID!.isNotEmpty) {
          sourceCardClientId = cardClientID;
        }
      }
    }

    serviceCharge = 0;
    vat = 0;
    remarks = "";
    setState(() {});
  }

  checkFormValidation() {
    return _formKey.currentState != null && !_formKey.currentState!.validate();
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
    mfsTransferRequest();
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

  Future<void> mfsTransferRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    PaymentResult paymentResult = PaymentResult();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (ref.read(transactionType) == "") {
      if (context.mounted) {
        showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await ref.read(mfsPurposeStr).encrypted());

    String contactName = '';
    if (receiverBeneficiaryNo.isEmpty) {
      mobNumber = userMobController.text;
    } else {
      mobNumber = receiverBeneficiaryNo;
    }
    if (selectedContactName.isEmpty) {
      contactName = userNameController.text;
    } else {
      contactName = selectedContactName;
    }

    FundTransferRequestData transferRequestData = FundTransferRequestData(
      beneficiaryId: '0',
      beneficiaryName:
          contactName, //userNameController.text, selectedContactName
      drAccountNo: sourceAccCardNo,
      beneficiaryNickName: contactName, //userNameController.text,
      crAccountBranchId: "",
      drAccountType: sourceType,
      crAccountNo: mobNumber,
      crAccountBankId: "",
      crAccountType: receiverType,
      crAccountBankCode: "",
      crAccontBranchCode: "",
      crAccontRoutingNo: "",
      transferAmount: transferAmount,
      serviceCharge: '$serviceCharge',
      vat: chargeVat,
      remarks: remarks,
      mobileNo: selectedContactNumber, //userMobController.text,
      email: "",
      operatorId: "",
      connectionType: "",
      paymentCurrency: "",
      beneficiaryBankCode: "",
      isOnetimeBen: "",
      isSavedAsBeneficiary: savedBeneficiary,
      clientId: "",
      oTPServiceVerification: otpData,
    );

    FundTransferResponse? response = await ref.read(mfsGetTransferProvider(
            Tuple2(transferRequestData, ref.read(transactionType)))
        .future);
    AppHelper.hideLoader(loader);

    if (sourceType == SourceType.card.name.toUpperCase()) {
      paymentResult.source = sourceAccCardNo.maskingCard();
    } else {
      paymentResult.source = sourceAccCardNo;
    }
    paymentResult.amount =
        '${double.parse(transferAmount) + serviceCharge + vat}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success =
          true; // ref.read(transactionType) "Transfer Success",Transfer Failed"
      String titleResult = '${ref.read(mfsNameStr)} Transfer Successful';
      paymentResult.title = titleResult; //S.of(context).transfer_success;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        if (context.mounted) AppHelper.showLoader(context, loader);
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'FT', transactionId: response.data!.transactionId))
                .future);

        AppHelper.hideLoader(loader);

        if (downloadRes != null) {
          AppHelper.launchURL(downloadRes.data!.sourceUrl!);
        } else {
// ignore: use_build_context_synchronously
          showCustomSnackBar(context, S.of(context).failed_report_download);
        }
        //showCustomSnackBar(context, S.of(context).not_available);
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (response != null && !response.globalResponse!.isValid!) {
      paymentResult.success = false;
      String titleResult = '${ref.read(mfsNameStr)} Transfer Failed';
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      String titleResult = '${ref.read(transactionType)} Transfer Failed';
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = "";
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };

    Navigator.of(context).pushNamed('/SchoolSuccessFailed');
  }

  @override
  void onContactSelection(String contactName, String contactNumber) {
    // TODO: implement onContactSelection
    setState(() {
      receiverBeneficiaryNo = contactNumber.trim();
      selectedContactName = contactName;
      selectedContactNumber = contactNumber;
      userMobController.text = contactNumber;
      userNameController.text = contactName;
    });
  }
}
