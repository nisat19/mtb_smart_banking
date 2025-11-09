/*
 * Created on Tue Jun 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/card_bill_payment_request_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/viewmodels/card_bill_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class OwnCardBillPaymentScreen extends ConsumerStatefulWidget {
  CardSummaryData? cardSummaryData;
  OwnCardBillPaymentScreen({super.key, this.cardSummaryData});
  final GlobalKey<FormState> amountFormKey = GlobalKey<FormState>();

  @override
  ConsumerState<OwnCardBillPaymentScreen> createState() =>
      _OwnCardBillPaymentScreenState();
}

class _OwnCardBillPaymentScreenState
    extends ConsumerState<OwnCardBillPaymentScreen>
    with WidgetsBindingObserver
    implements
        AccountSelectionCallback,
        CardSelectionCallback,
        OTPInputWidgetCallback {
  final remarksController = TextEditingController();
  PaymentResult paymentResult = PaymentResult();
  final ownCardPaymentBtnEnableState = StateProvider((ref) => false);
  var sourceAccCardNo = '';
  var sourceType = '';
  var destinationAccCardNo = '';
  var destinationType = '';
  var paymentAmount = 0.0;
  var sourceAvailableBalance = '';
  var remarks = '';
  var userOtpValue = '';
  var userOtpRefCode = '';
  var serviceCharge = '';
  var vat = '';
  String appSignature = '';
  var paymentStandard = '';
  late OverlayEntry loader;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cardPaymentCurrencyProvider.notifier).state = CurrencyType.BDT;

      ref.read(cardPaymentStandardProvider.notifier).state =
          'No Payment Standard Selected';
      ref.read(equivalentBdtAmountProvider.notifier).state = '';
      ref.read(isEquivalentBdtAountShowProvider.notifier).state = false;
      ref.read(usdCurrencyRateProvider.notifier).state = 0.0;
      ref.read(amountToPayProvider.notifier).state = 0.0;
      // Clear the controller text before disposing of it
      ref.read(amountControllerProvider).clear();

      setInitiateDate();
    });
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addObserver(this);
    loader = AppHelper.overlayLoader(context);
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);

    // Dispose of your local controller if needed
    remarksController.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive) {
    } else if (state == AppLifecycleState.resumed) {}
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppHelper.unfocus();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
              extendedAppbar(
                  context, S.of(context).own_card_bill_payment, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                        child: SingleChildScrollView(
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        width: double.infinity,
                        child: Column(
                          children: [
                            SourceAccountSelectionWidget(
                                accountSelectionCallback: this,
                                sourceOrDestination:
                                    SourceOrDestination.source),
                            CardSelectionWidget(
                              cardSelectionCallback: this,
                              sourceOrDestination:
                                  SourceOrDestination.destination,
                              cardFor: 'card_payment',
                              cardSummaryData: widget.cardSummaryData,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                padding: const EdgeInsets.all(8.0),
                                child: Remarks(
                                    remarksController: remarksController),
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
                    CustomButton(
                      onPressed: ref.watch(ownCardPaymentBtnEnableState)
                          ? () async {
                              submitForm();
                            }
                          : null,
                      text: S.of(context).confirm_payment,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //Button Enable Status logic
  void updatePaymentBtnEnableState() {
    if (sourceAccCardNo.isEmpty || destinationAccCardNo.isEmpty) {
      ref.read(ownCardPaymentBtnEnableState.notifier).state = false;
      return;
    } else {
      ref.read(ownCardPaymentBtnEnableState.notifier).state = true;
    }
  }

  //Generate OTP for Bill Payment
  Future<void> submitForm() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (ref.read(amountControllerProvider).text.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).zero_balance_warning_msg,
            isError: true);
      }
      return;
    }
    final amountProvider = ref.read(amountControllerProvider);
    paymentAmount = double.parse(amountProvider.text);
    if (paymentAmount <= 0.0) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).zero_balance_warning_msg,
            isError: true);
      }
      return;
    }
    if (paymentAmount > double.parse(sourceAvailableBalance)) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
            isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await OTPPurposeTypeIdConstants.ownCardBillPaymentOtpPurpose
            .encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.ownCarownCardBillPaymentOtpID
            .toString()
            .encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await destinationAccCardNo.encrypted(),
            amount: await paymentAmount.toString().encrypted(),
            txnType: await "Bill Payment".encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(name: 'Payment From', value: sourceAccCardNo),
          NameValuePairModel(
              name: 'Payment To', value: destinationAccCardNo.maskingCard()),
          NameValuePairModel(
              name: 'Payment Amount',
              value:
                  '${ref.read(cardPaymentCurrencyProvider).name} ${paymentAmount.formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Payment Standard', value: paymentStandard),
          NameValuePairModel(name: 'Remarks', value: remarksController.text)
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

  //Final API Call for Own Card Bill Payment
  Future<void> ownCardBillPaymentRequest() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await OTPPurposeTypeIdConstants.ownCardBillPaymentOtpPurpose
            .encrypted());

    CardBillPaymentRequestData requestData = CardBillPaymentRequestData(
        beneficiaryId: '0',
        beneficiaryName: '',
        beneficiaryNickName: '',
        isSavedAsBeneficiary: false,
        drAccountNo: sourceAccCardNo,
        drAccountType: sourceType,
        crAccountNo: destinationAccCardNo,
        crAccountType: destinationType,
        transferAmount: paymentAmount.toString(),
        vAT: vat,
        serviceCharge: serviceCharge,
        remarks: remarks,
        paymentCurrency: ref.read(cardPaymentCurrencyProvider).name,
        clientId: "",
        oTPServiceVerification: otpData);

    OwnTransferResponseDOM? response = await ref.read(
        ownCardBillPaymentResponseProvider(
                Tuple2(requestData, 'OWNCARDPAYMENT'))
            .future);
    AppHelper.hideLoader(loader);

    if (sourceType == SourceType.card.name.toUpperCase()) {
      paymentResult.source = sourceAccCardNo.maskingCard();
    } else {
      paymentResult.source = sourceAccCardNo;
    }
    if (destinationType == SourceType.card.name.toUpperCase()) {
      paymentResult.destination = destinationAccCardNo.maskingCard();
    } else {
      paymentResult.destination = destinationAccCardNo;
    }

    paymentResult.amount = paymentAmount.toString();

    if (ref.read(cardPaymentCurrencyProvider).name == 'USD') {
      paymentResult.balance = (sourceAvailableBalance
                  .toDoubleWithTwoDecimals() -
              ref.read(equivalentBdtAmountProvider).toDoubleWithTwoDecimals())
          .toString();
    } else {
      paymentResult.balance =
          (sourceAvailableBalance.toDoubleWithTwoDecimals() - paymentAmount)
              .toString();
    }

    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'Own Card Bill Payment is Successful';

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'CardPayment',
                    transactionId: response.data!.trxnId ?? '0'))
                .future);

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
      paymentResult.title = 'Own Card Bill Payment Failed';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Own Card Bill Payment Failed';
      paymentResult.subTitle = "";
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () async {
      ref.read(cardPaymentCurrencyProvider.notifier).state = CurrencyType.BDT;
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };
    if (context.mounted) {
      Navigator.of(context).pushNamed('/SchoolSuccessFailed');
    }
  }

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    sourceType = sourceOrDestination.name;
    sourceAccCardNo = selectedAccdNumber;
    sourceAvailableBalance = selectedAccAmount;
    updatePaymentBtnEnableState();
  }

  @override
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index) async {
    destinationType = sourceOrDestination.name;
    destinationAccCardNo = await selectedAccdNumber.decrypted();
    updatePaymentBtnEnableState();
  }

  @override
  void onPaymentSelected(String paymentStandard) {
    this.paymentStandard = paymentStandard;
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    ownCardBillPaymentRequest();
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

  Future<void> setInitiateDate() async {
    if (widget.cardSummaryData != null) {
      destinationType = SourceOrDestination.source.name;
      destinationAccCardNo =
          await widget.cardSummaryData!.accountNumber?.decrypted() ?? "";
      updatePaymentBtnEnableState();
    }
  }
}
