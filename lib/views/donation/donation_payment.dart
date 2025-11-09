import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/dotted_separator.dart';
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
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class DonationPayment extends ConsumerStatefulWidget {
  TransferTypeResponseData instituteInfo;
  DonationPayment({super.key, required this.instituteInfo});

  @override
  ConsumerState<DonationPayment> createState() => _DonationPaymentState();
}

class _DonationPaymentState extends ConsumerState<DonationPayment>
    with SourceDestinationCallbacks, AmountCallbacks, OTPInputWidgetCallback {
  late OverlayEntry loader;

  String sourceType = '';
  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';
  String appSignature = "";
  String transferAmount = '';
  double serviceCharge = 0;
  double chargeVat = 0;
  String sourceCardClientId = '';
  String userOtpRefCode = '';
  String userOtpValue = '';
  String receiverType = '';
  String remarks = '';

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

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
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
            extendedAppbar(context, S.of(context).donation.capitalize(), false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  AppHelper.of(context).getNetworkImageWithSize(
                                      widget.instituteInfo.image ?? '',
                                      height: 50,
                                      width: 50),
                                  SizedBox(
                                    width: minHeight,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).donating_to,
                                          style: textSmall.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        Text(
                                          widget.instituteInfo.name!,
                                          style: textSemiMediumBold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: DottedSeparator(
                                color: Colors.grey,
                              ),
                            ),
                            SourceDestinationAccountCardSelectionWidget(
                              sourceOrDestination: SourceOrDestination.source,
                              sourceDestinationCallbacks: this,
                              transactionType: 'FAST_FUND',
                            ),
                            AmountPickerWidget(
                              amountCallbacks: this,
                              showAmount: true,
                              showRemarks: true,
                              usingFor: 'MFS',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  CustomButton(
                    text: S.of(context).submit,
                    onPressed:
                        sourceAccCardNo.isNotEmpty && transferAmount.isNotEmpty
                            ? () {
                                submitForm(false);
                              }
                            : null,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
    chargeVat = 0;
    remarks = "";
    setState(() {});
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
    chargeVat = double.parse(vat);
  }

  @override
  void onRemarksListen(String value) {
    remarks = value;
  }

  Future<void> submitForm(bool isResent) async {
    AppHelper.unfocus();
    if (sourceAccCardNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_source_acc_card,
            isWarning: true);
      }

      return;
    }

    if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
        (double.parse(transferAmount) + serviceCharge + chargeVat)) {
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
    var transactionType = TransactionsType.DONATION.name;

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
        purpose: await widget.instituteInfo.purpose!.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await widget.instituteInfo.oTPId.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: isResent,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await widget.instituteInfo.id!.toString().encrypted(),
            amount: await transferAmount.encrypted(),
            txnType: await transactionType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (!isResent && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType == "CARD"
                  ? sourceAccCardNo.maskingCard()
                  : sourceAccCardNo),
          NameValuePairModel(
              name: 'Transfer To', value: widget.instituteInfo.name!),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(double.parse(transferAmount) + serviceCharge + chargeVat).formatWithCommasAndTwoDecimals()}'),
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

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;
    mtbTransferRequest();
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  Future<void> mtbTransferRequest() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    PaymentResult paymentResult = PaymentResult();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    /*Transaction Type Identification*/
    var transactionType = TransactionsType.DONATION.name;

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await widget.instituteInfo.purpose!.toString().encrypted());

    OwnTransferRequestData requestData = OwnTransferRequestData(
        beneficiaryId: '${widget.instituteInfo.id!}',
        beneficiaryName: '',
        beneficiaryNickName: '',
        isSavedAsBeneficiary: true,
        drAccountNo: sourceAccCardNo,
        drAccountType: sourceType,
        crAccountNo: '${widget.instituteInfo.id!}',
        crAccountType: receiverType,
        transferAmount: transferAmount,
        vat: '$chargeVat',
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
    paymentResult.amount =
        '${double.parse(transferAmount) + serviceCharge + chargeVat}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'Donation transferred Successfully';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        if (context.mounted) AppHelper.showLoader(context, loader);
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'MTB', transactionId: response.data!.trxnId ?? '0'))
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
      paymentResult.title = 'Donation Failed';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Donation Failed';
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
}
