/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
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
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/beneficiary_selection_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

final ownSaveBeneficiaryTransferBtnEnableState = StateProvider((ref) => false);

class MtbOtherTransferFromSavebeneficiary extends ConsumerStatefulWidget {
  const MtbOtherTransferFromSavebeneficiary({super.key});

  @override
  ConsumerState<MtbOtherTransferFromSavebeneficiary> createState() =>
      _MtbOtherTransferFromSavebeneficiaryState();
}

class _MtbOtherTransferFromSavebeneficiaryState
    extends ConsumerState<MtbOtherTransferFromSavebeneficiary>
    implements
        AmountCallbacks,
        SourceDestinationCallbacks,
        BeneficiarySelectionCallback,
        OTPInputWidgetCallback {
  String transferAmount = '';

  String remarks = '';

  double serviceCharge = 0;
  double chargeVat = 0;

  String receiverBeneficiaryNo = '';
  String receiverType = '';
  String receiverBeneficiaryId = '';
  late OverlayEntry loader;

  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';

  String sourceType = '';

  String sourceCardClientId = '';

  String userOtpRefCode = '';
  String userOtpValue = '';

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String appSignature = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(selectedBeneficiaryID.notifier).state = '';
      ref.read(selectedBankCode.notifier).state = '';
      ref.read(globalSelectedSourceType.notifier).state = 'ACCOUNT';
      ref.read(selectedBeneficiary.notifier).state = '';
    });

    loader = AppHelper.overlayLoader(context);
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
    return GestureDetector(
      onTap: () {
        AppHelper.unfocus();
      },
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                width: double.infinity,
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      SourceDestinationAccountCardSelectionWidget(
                        sourceOrDestination: SourceOrDestination.source,
                        sourceDestinationCallbacks: this,
                        transactionType: 'FAST_FUND',
                      ),
                      SizedBox(
                        height: minHeight / 2,
                      ),
                      BeneficiarySelection(this),
                      SizedBox(
                        height: minHeight / 2,
                      ),
                      AmountPickerWidget(
                        amountCallbacks: this,
                        showAmount: true,
                        showRemarks: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomButton(
              onPressed: ref.watch(ownSaveBeneficiaryTransferBtnEnableState)
                  ? () async {
                      submitForm();
                    }
                  : null,
              text: S.of(context).transfer,
            ),
          ),
        ],
      ),
    );
  }

  void updateTransferBtnEnableState() {
    if (sourceAccCardNo.isEmpty ||
        receiverBeneficiaryNo.isEmpty ||
        transferAmount.isEmpty) {
      return;
    } else {
      ref.read(ownSaveBeneficiaryTransferBtnEnableState.notifier).state = true;
    }
  }

  Future<void> submitForm() async {
    AppHelper.unfocus();
    // List<NameValuePairModel> transferData = [];
    // AppHelper.of(context).showOTPInputDialog(this, transferData);
    if (transferTypeProvider == "RTGS" &&
        double.parse(transferAmount) < 100000) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).amount_below_lac,
            isWarning: true);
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
    if (receiverBeneficiaryNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_receiver_beneficiary,
            isWarning: true);
      }

      return;
    }
    if (sourceAccCardNo == receiverBeneficiaryNo) {
      if (context.mounted) {
        showCustomSnackBar(
            context, S.of(context).same_number_transfer_not_possible,
            isWarning: true);
      }
      return;
    }

    if (formKey.currentState == null || !formKey.currentState!.validate()) {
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
    var transactionType = TransactionsType.MTBFT.name;
    if (sourceType == SourceType.account.name.toUpperCase()) {
      if (receiverType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.MTBFT.name;
      } else {
        transactionType = TransactionsType.OWNBANKBENCARDPAYMENT.name;
      }
    } else if (sourceType == SourceType.card.name.toUpperCase()) {
      if (receiverType == SourceType.account.name.toUpperCase()) {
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
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isWarning: true);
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
            crAccountNo: await receiverBeneficiaryNo.encrypted(),
            amount: await transferAmount.encrypted(),
            txnType: await transactionType.encrypted()));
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
          NameValuePairModel(name: 'Transfer To', value: receiverBeneficiaryNo),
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
    var transactionType = TransactionsType.MTBFT.name;
    if (sourceType == SourceType.account.name.toUpperCase()) {
      if (receiverType == SourceType.account.name.toUpperCase()) {
        transactionType = TransactionsType.MTBFT.name;
      } else {
        transactionType = TransactionsType.OWNBANKBENCARDPAYMENT.name;
      }
    } else if (sourceType == SourceType.card.name.toUpperCase()) {
      if (receiverType == SourceType.account.name.toUpperCase()) {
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
        beneficiaryId: receiverBeneficiaryId,
        beneficiaryName: '',
        beneficiaryNickName: '',
        isSavedAsBeneficiary: false,
        drAccountNo: sourceAccCardNo,
        drAccountType: sourceType,
        crAccountNo: receiverBeneficiaryNo,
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

    if (sourceType == "CARD") {
      paymentResult.source = sourceAccCardNo.maskingCard();
      paymentResult.title = 'Other MTB $sourceType payment is Successful';
    } else {
      paymentResult.source = sourceAccCardNo;
      paymentResult.title = 'Other MTB $sourceType Transfer is Successful';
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
      // paymentResult.title = 'Other MTB $sourceType Transfer is Successful';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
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
      paymentResult.title = 'Other MTB Transfer Failed';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Other MTB Transfer Failed';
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

  @override
  void onAmountListen(String amount) {
    transferAmount = amount.replaceCommasBdt();
    updateTransferBtnEnableState();
  }

  @override
  void onCancelOTP() {}

  @override
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    chargeVat = double.parse(vat);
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
    } else {
      receiverBeneficiaryNo = '';
    }

    serviceCharge = 0;
    chargeVat = 0;
    remarks = "";
    updateTransferBtnEnableState();
  }

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    mtbTransferRequest();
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
      log('Resend Timer Start initiated');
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
    receiverBeneficiaryNo = beneficiaryNo.trim();
    receiverType = beneficiaryType;
    receiverBeneficiaryId = beneficiaryId;
    updateTransferBtnEnableState();
    log('Beneficiary ID : $receiverBeneficiaryId');
  }
}
