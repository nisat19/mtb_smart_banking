import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_onetime.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/toll_payment/ekPass_commons_widget.dart';
import 'package:mtb_smart_banking/views/toll_payment/view_model/ekPass_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class EkPassWalletTransfer extends ConsumerStatefulWidget {
  const EkPassWalletTransfer({super.key});

  @override
  ConsumerState<EkPassWalletTransfer> createState() =>
      _EkPassWalletTransferState();
}

class _EkPassWalletTransferState extends ConsumerState<EkPassWalletTransfer>
    with WidgetsBindingObserver
    implements
        AmountCallbacks,
        SourceDestinationCallbacks,
        EkPassBenSelectionCallbacks,
        OTPInputWidgetCallback {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  double appHeight = AppBar().preferredSize.height;

  String mfsName = '';
  String transferAmount = '';
  String remarks = '';
  double serviceCharge = 0;
  double vat = 0;
  String chargeVat = '';
  //String receiverBeneficiaryNo = '';
  String receiverType = '';
  late OverlayEntry loader;
  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';
  String sourceType = '';
  String sourceCardClientId = '';
  String userOtpRefCode = '';
  String userOtpValue = '';
  late String savedBenName = '';
  late String savedBenIdValue = '';
  late String savedBenMobileNumber = '';
  String appSignature = "";
  late MTBOtherAccountBeneficiaryResponseData selectedEkPassBen;

  final mobileText = StateProvider<String>((ref) => "");
  final nameText = StateProvider<String>((ref) => "");

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    /* savedBenName = ref.read(selectedBenNickName);
    savedBenMobileNumber = ref.read(selectedBenMobNo);
    savedBenIdValue = ref.read(selectedBeneficiaryId);
    receiverBeneficiaryNo = ref.read(selectedBenMobNo); */

    SizeConfig().init(context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('ekPass Transfer'),
        ),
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
                                    transactionType: 'EKPASS',
                                  ),
                                  Wrap(
                                    children: [
                                      EkPassBenSelectionWidget(
                                        ekPassSaveBenSelectionCallbacks: this,
                                      ),
                                      SizedBox(
                                        height: minHeight * 2,
                                      ),
                                    ],
                                  ),
                                  AmountPickerWidget(
                                      amountCallbacks: this,
                                      showAmount: true,
                                      showRemarks: true,
                                      usingFor: 'MFS'),
                                  SizedBox(
                                    height: minHeight * 2,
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

  // InputDecoration buildMobileInputDecoration() {
  //   // Customize InputDecoration based on conditions
  //   if (savedBenMobileNumber != '') {
  //     return InputDecoration(
  //       labelText: savedBenMobileNumber,

  //       //hintText: 'Hint 1',
  //       // Add more properties based on condition1
  //     );
  //   } else {
  //     return const InputDecoration(
  //       labelText: 'Mobile Number',
  //       hintText: "01 ___ ___ __ __",
  //       // Add more properties based on condition2
  //     );
  //   }
  // }

  // InputDecoration buildNameInputDecoration() {
  //   // Customize InputDecoration based on conditions
  //   if (savedBenName != '') {
  //     return InputDecoration(
  //       labelText: savedBenName,

  //       //hintText: 'Hint 1',
  //       // Add more properties based on condition1
  //     );
  //   } else {
  //     return const InputDecoration(
  //       labelText: 'Nick Name',
  //       hintText: "___ ___ ____",
  //       // Add more properties based on condition2
  //     );
  //   }
  // }

  Future<void> submitForm() async {
    /* if (ref.read(transactionType) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    } */
    if (sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_source_acc_card,
          isWarning: true);
      return;
    }
    /* if (receiverBeneficiaryNo.isEmpty) {
      // && userMobController.text.isEmpty
      showCustomSnackBar(context, S.of(context).select_receiver_beneficiary,
          isWarning: true);
      return;
    } */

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

    // double i = transferAmount.toDoubleWithTwoDecimals();

    /* if (ref.read(transactionType) == ("BKASH") && i < 50 ||
        ref.read(transactionType) == ("NAGAD") && i < 50 ||
        ref.read(transactionType) == ("OKWALLET") && i < 100 ||
        ref.read(transactionType) == ("ROCKET") && i < 100) {
      if (ref.read(transactionType) == ("BKASH") ||
          ref.read(transactionType) == ("NAGAD")) {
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

    /*if (ref.read(transactionType) == ("OKWALLET") && i < 100 ||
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
    } */

    // if (ref.read(transactionType) == "") {
    //   showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
    //   return;
    // }
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await 'EKPASS_PAYMENT'.encrypted(), //EKPASS
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await '126'.encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await ref.read(selectedEkPassBenId).encrypted(),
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
          NameValuePairModel(name: 'Transfer To', value: 'ekPass'),
          NameValuePairModel(
              name: 'Transfer Amount',
              value:
                  'BDT ${double.parse(transferAmount).formatWithCommasAndTwoDecimals()}'),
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

  checkFormValidation() {
    return _formKey.currentState != null && !_formKey.currentState!.validate();
  }

  @override
  void onAmountListen(String amount) {
    // TODO: implement onAmountListen
    transferAmount = amount.replaceCommasBdt();
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    this.vat = double.parse(vat);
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
    // TODO: implement onSourceDestinationAccCardSelect

    if (sourceOrDestination == SourceOrDestination.source) {
      sourceAccCardNo = selectedAccCardNumber;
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
    ekPassTransferRequest(); //payment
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

  Future<void> ekPassTransferRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    PaymentResult paymentResult = PaymentResult();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    // OTPServiceVerification otpData = OTPServiceVerification(
    //     oTPGenerationReferenceCode: userOtpRefCode,
    //     userOTPValue: await userOtpValue.encrypted(),
    //     purpose: await ref.read(mfsPurposeStr).encrypted());

    Map<String, dynamic> data = {};
    data["BillNo"] = ref.read(selectedEkPassBenId).toString();
    data["TotalAmount"] = transferAmount;
    data["DrAccountType"] = sourceType;
    data["DrAccountNo"] = sourceAccCardNo;

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await 'EKPASS_PAYMENT'.encrypted());

    data["OTPServiceVerification"] = otpData.toJson();

//new

    FeesPaymentRes? response =
        await ref.read(ekPassGetPaymentProvider(Tuple2(data, "EKPASS")).future);

    AppHelper.hideLoader(loader);

    if (sourceType == SourceType.card.name.toUpperCase()) {
      paymentResult.source = sourceAccCardNo.maskingCard();
    } else {
      paymentResult.source = sourceAccCardNo;
    }
    paymentResult.amount = transferAmount;

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm').format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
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
  void onEkPassSaveBenSelection(
      MTBOtherAccountBeneficiaryResponseData ekPassBenSelection) {
    // TODO: implement onEkPassSaveBenSelection
    selectedEkPassBen = ekPassBenSelection;
    ref.read(selectedEkPassBenId.notifier).state =
        ekPassBenSelection.beneficiaryId!.toString();
  }
}
