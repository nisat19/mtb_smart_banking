/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:tuple/tuple.dart';
import '../../generated/l10n.dart';
import '../../res/util/app_helper.dart';
import '../../res/util/connection_status.dart';
import '../school_fees/model/institute_detail_req.dart';
import '../school_fees/model/payment_result.dart';
import '../school_fees/model/send_otp_model.dart';
import '../school_fees/school_fees_payment.dart';
import 'commons/own_account_card_transfer_common_widgets.dart';
import 'dom/own_tranfer_DOM.dart';
import 'view_model/OwnAccountCardTransferViewModel.dart';

final selectedSourceType = StateProvider<String>((ref) => '');
final selectedDestinationType = StateProvider<String>((ref) => '');
final selectedSourceTypeInt = StateProvider<int>((ref) => -1);
final selectedAccountCardPositionInt = StateProvider<int>((ref) => -1);
final selectedAccountCard = StateProvider<String>((ref) => '');
final selectedAccountCardBalance = StateProvider<String>((ref) => '');
final isTransferButtonEnable = StateProvider<bool>((ref) => true);

final otpGenParamState = StateProvider<OTPGenParams>((ref) => OTPGenParams());

final ownTransferBtnEnableState = StateProvider((ref) => false);

class OwnAccountCardTransfer extends ConsumerStatefulWidget {
  const OwnAccountCardTransfer({super.key});

  @override
  ConsumerState<OwnAccountCardTransfer> createState() =>
      _OwnAccountCardTransferState();
}

class _OwnAccountCardTransferState extends ConsumerState<OwnAccountCardTransfer>
    with WidgetsBindingObserver
    implements
        AmountCallbacks,
        SourceDestinationCallbacks,
        OTPInputWidgetCallback,
        BeneficiarySelectionCallback {
  late OverlayEntry loader;
  var sourceAccCardNo = '';
  var sourceType = '';
  var destinationAccCardNo = '';
  var destinationType = '';
  var transferAmount = '';
  var sourceAvailableBalance = '';
  var remarks = '';
  var userOtpValue = '';
  var userOtpRefCode = '';
  double serviceCharge = 0;
  double vat = 0;

  PaymentResult paymentResult = PaymentResult();

  String? sourceCardClientId;
  final GlobalKey<FormState> amountFormKey = GlobalKey<FormState>();
  String appSignature = '';
  String messageFromNative = '';

  @override
  void initState() {
    super.initState();
    setInitData();
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addObserver(this);
    loader = AppHelper.overlayLoader(context);
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    appSignature = await AppHelper.appsSignatureCode();

  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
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
                  context, S.of(context).own_account_card_transfer, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          width: double.infinity,
                          child: Form(
                            key: amountFormKey,
                            child: Column(
                              children: [
                                SourceDestinationAccountCardSelectionWidget(
                                  sourceOrDestination:
                                      SourceOrDestination.source,
                                  sourceDestinationCallbacks: this,
                                  transactionType: 'FAST_FUND',
                                ),
                                SourceDestinationAccountCardSelectionWidget(
                                  sourceOrDestination:
                                      SourceOrDestination.destination,
                                  sourceDestinationCallbacks: this,
                                  transactionType: 'FAST_FUND',
                                ),
                                AmountPickerWidget(
                                  amountCallbacks: this,
                                  showAmount: true,
                                  showRemarks: true,
                                ),
                                SizedBox(
                                  height: minHeight,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    CustomButton(
                      onPressed: ref.watch(ownTransferBtnEnableState)
                          ? () async {
                              submitForm();
                            }
                          : null,
                      text: S.of(context).transfer,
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

  void updateTransferBtnEnableState() {
    if (sourceAccCardNo.isNotEmpty &&
        destinationAccCardNo.isNotEmpty &&
        sourceAccCardNo == destinationAccCardNo) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).acc_card_diff_alert,
                  textAlign: TextAlign.center,
                ),
                const Divider(
                  color: Colors.grey,
                ),
                TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      S.of(context).close,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    }),
              ],
            ),
          );
        },
      );
    } else if (sourceAccCardNo.isEmpty ||
        destinationAccCardNo.isEmpty ||
        transferAmount.isEmpty) {
      return;
    } else {
      ref.read(ownTransferBtnEnableState.notifier).state = true;
    }
  }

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
    if (sourceAccCardNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_source_acc_card,
            isWarning: true);
      }
      return;
    }
    if (destinationAccCardNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_destination_acc_card,
            isWarning: true);
      }
      return;
    }

    if (sourceAccCardNo == destinationAccCardNo) {
      if (context.mounted) {
        showCustomSnackBar(
            context, S.of(context).same_number_transfer_not_possible,
            isWarning: true);
      }
      return;
    }

    if (amountFormKey.currentState == null ||
        !amountFormKey.currentState!.validate()) {
      return;
    }

    if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
        (double.parse(transferAmount) + serviceCharge + vat)) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
            isWarning: true);
      }
      return;
    }
    if (transferAmount.toDoubleWithTwoDecimals() <= 0) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).zero_balance_warning_msg,
            isWarning: true);
      }
      return;
    }
    /*Transaction Type Identification*/
    var transactionType = TransactionsType.MTBFT.name;
    if (sourceType == SourceType.account.name.toUpperCase()) {
      if (destinationType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.MTBFT.name;
      } else {
        transactionType = TransactionsType.OWNCARDPAYMENT.name;
      }
    } else {
      if (destinationType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.FASTFUND.name;
      } else {
        transactionType = '';
      }
    }

    if (transactionType.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).transaction_not_possible,
            isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await OTPPurposeTypeIdConstants.ownTransferPurpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.ownTransferTypeID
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
            amount: await transferAmount.encrypted(),
            txnType: await transactionType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data!.oTPReferenceCode ?? "";

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType == SourceType.card.name.toUpperCase()
                  ? sourceAccCardNo.maskingCard()
                  : sourceAccCardNo),
          NameValuePairModel(
              name: 'Transfer To',
              value: destinationType == SourceType.card.name.toUpperCase()
                  ? destinationAccCardNo.maskingCard()
                  : destinationAccCardNo),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(double.parse(transferAmount) + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Remarks', value: remarks)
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

  Future<void> mtbTransferRequest() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    /*Transaction Type Identification*/
    var transactionType = TransactionsType.MTBFT.name;
    if (sourceType == SourceType.account.name.toUpperCase()) {
      if (destinationType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.MTBFT.name;
      } else {
        transactionType = TransactionsType.OWNCARDPAYMENT.name;
      }
    } else if (sourceType == SourceType.card.name.toUpperCase()) {
      if (destinationType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.FASTFUND.name;
      } else {
        transactionType = "";
      }
    }
    if (transactionType.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).transaction_not_possible,
            isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose:
            await OTPPurposeTypeIdConstants.ownTransferPurpose.encrypted());

    OwnTransferRequestData requestData = OwnTransferRequestData(
        beneficiaryId: '0',
        beneficiaryName: '',
        beneficiaryNickName: '',
        isSavedAsBeneficiary: false,
        drAccountNo: sourceAccCardNo,
        drAccountType: sourceType,
        crAccountNo: destinationAccCardNo,
        crAccountType: destinationType,
        transferAmount: transferAmount,
        vat: '$vat',
        serviceCharge: '$serviceCharge',
        remarks: remarks,
        currency: "BDT",
        clientID: sourceCardClientId,
        otpServiceVerification: otpData);
    OwnTransferResponseDOM? response = await ref.read(
        ownAccountCardTransferResponse(Tuple2(requestData, transactionType))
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

    paymentResult.amount =
        '${double.parse(transferAmount) + serviceCharge + vat}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      if (destinationType == SourceType.card.name.toUpperCase()) {
        paymentResult.title = 'Own Card Payment is Successful';
      } else {
        paymentResult.title = 'Own Account Transfer is Successful';
      }

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'MTB', transactionId: response.data!.trxnId ?? '0'))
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
      if (destinationType == SourceType.card.name.toUpperCase()) {
        paymentResult.title = 'Own Card Transfer Failed';
      } else {
        paymentResult.title = 'Own Account Transfer Failed';
      }
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      if (destinationType == SourceType.card.name.toUpperCase()) {
        paymentResult.title = 'Own Card Transfer Failed';
      } else {
        paymentResult.title = 'Own Account Transfer Failed';
      }
      paymentResult.subTitle = "";
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () async {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };
    if (context.mounted) {
      Navigator.of(context).pushNamed('/SchoolSuccessFailed');
    }
  }

  void setInitData() {
    // ref.read(selectedSourceType.notifier).state = S.of(context).source_type;
  }

  @override
  void onAmountListen(String amount) {
    transferAmount = amount.replaceCommasBdt();
    updateTransferBtnEnableState();
  }

  @override
  void onRemarksListen(String value) {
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
      this.sourceType = sourceType.name.toUpperCase();
      sourceAccCardNo = selectedAccCardNumber.trim();
      sourceAvailableBalance = selectedAccCardAmount.replaceCommasBdt();
      if (sourceType == SourceType.card && cardClientID!.isNotEmpty) {
        sourceCardClientId = cardClientID;
      }
    } else {
      destinationAccCardNo = selectedAccCardNumber.trim();
      destinationType = sourceType.name.toUpperCase();
    }
    serviceCharge = 0;
    vat = 0;
    remarks = "";
    updateTransferBtnEnableState();
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    mtbTransferRequest();
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    this.vat = double.parse(vat);
  }

  @override
  Future<void> resendOtp(ResendCallback callback) async {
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

  @override
  void onBeneficiarySelectOrInput(
      String beneficiaryNo, String beneficiaryId, String beneficiaryType) {
    // TODO: implement onBeneficiarySelectOrInput
  }
}
