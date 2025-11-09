/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';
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
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/other_bank_beneficiary_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/other_bank_transfer_type_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/other_bank_account_transfer.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

final ownSaveBeneficiaryTransferBtnEnableState = StateProvider((ref) => false);

class OtherBankTransferFromSaveBeneficiary extends ConsumerStatefulWidget {
  const OtherBankTransferFromSaveBeneficiary({super.key});

  @override
  ConsumerState<OtherBankTransferFromSaveBeneficiary> createState() =>
      _MtbOtherTransferFromSavebeneficiaryState();
}

class _MtbOtherTransferFromSavebeneficiaryState
    extends ConsumerState<OtherBankTransferFromSaveBeneficiary>
    implements
        AmountCallbacks,
        SourceDestinationCallbacks,
        TransferTypeSelectionCallback,
        OtherBeneficiarySelectionCallback,
        OTPInputWidgetCallback {
  String transferAmount = '';

  String remarks = '';

  double serviceCharge = 0;
  double chargeVat = 0;

  String receiverBeneficiaryNo = '';
  String receiverType = 'ACCOUNT';
  late OverlayEntry loader;

  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';

  String sourceType = '';

  String sourceCardClientId = '';

  String userOtpRefCode = '';
  String userOtpValue = '';

  bool isSaveAsBeneficiary = false;
  String nickNameForSave = '';
  String saveAsBeneficiaryName = '';

  String serviceType = '';
  String purpose = '';
  String otpId = '';

  String bankId = '';
  String bankCode = '';
  String branchId = '';
  String branchCode = '';
  String routingNo = '';

  String platformChargeType = 'N/A';
  String platformChargeAmount = '0';

  String beneficiaryId = '';

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String appSignature = "";

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      ref.read(selectedBeneficiaryID.notifier).state = "";
      ref.read(selectedBankCode.notifier).state = "";
      ref.read(globalSelectedTransferTypeProvider.notifier).state = 'BEFTN';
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
                      const SizedBox(
                        height: 8,
                      ),
                      OtherBankBeneficiarySelectionWidget(
                          beneficiarySelectionCallback: this),
                      const SizedBox(
                        height: 8,
                      ),
                      OtherBankTransferTypeWidget(
                        transferTypeSelectionCallback: this,
                        transferType: TransferType.saveBeneficiary,
                      ),
                      const SizedBox(
                        height: 8,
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
                      if (formKey.currentState != null &&
                          formKey.currentState!.validate()) {
                        submitForm();
                      }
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
        serviceType.isEmpty ||
        transferAmount.isEmpty) {
      ref.read(ownSaveBeneficiaryTransferBtnEnableState.notifier).state = false;
    } else {
      ref.read(ownSaveBeneficiaryTransferBtnEnableState.notifier).state = true;
    }
  }

  Future<void> submitForm() async {
    AppHelper.unfocus();
    if (sourceAccCardNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_source_acc_card,
            isWarning: true);
      }

      return;
    }

    if (receiverBeneficiaryNo.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).enter_receiver_acc_card_no,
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

    if (branchId.isEmpty || branchId == '0') {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).field_required,
            isWarning: true);
      }
      return;
    }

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
        purpose: await purpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await otpId.encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await receiverBeneficiaryNo.encrypted(),
            amount: await transferAmount.encrypted(),
            txnType: await serviceType.encrypted(),
            beneficiaryID: await beneficiaryId.encrypted()));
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
          NameValuePairModel(name: 'Transfer Mode', value: serviceType),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];

        if (platformChargeType != 'N/A') {
          //Platform Charge Calculation when Charge Type is Percentage
          if (platformChargeType == 'PERCENTAGE') {
            var percentagePlatformCharge = (double.parse(platformChargeAmount) *
                    double.parse(transferAmount)) /
                100;

            platformChargeAmount = percentagePlatformCharge.toString();
          }
          transferData.add(NameValuePairModel(
              name: 'Platform Charge (Inc. VAT)',
              value: double.parse(platformChargeAmount)
                  .formatWithCommasAndTwoDecimals()
                  .toString()));
        }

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

  Future<void> otherBankAccountTransferRequest() async {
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

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await purpose.encrypted());

    OtherBankTransferRequestData requestData = OtherBankTransferRequestData(
        clientId: await sourceCardClientId.encrypted(),
        crAccountNo: await receiverBeneficiaryNo.encrypted(),
        transferAmount: await transferAmount.encrypted(),
        crAccountBranchId: await branchId.encrypted(),
        crAccontBranchCode: await branchCode.encrypted(),
        beneficiaryId: await beneficiaryId.encrypted(),
        remarks: await remarks.encrypted(),
        email: '',
        beneficiaryNickName: await nickNameForSave.encrypted(),
        paymentCurrency: '',
        drAccountNo: await sourceAccCardNo.encrypted(),
        drAccountType: await sourceType.encrypted(),
        operatorId: '',
        vAT: await '$chargeVat'.encrypted(),
        serviceCharge: await '$serviceCharge'.encrypted(),
        crAccountBankId: await bankId.encrypted(),
        crAccountBankCode: await bankCode.encrypted(),
        beneficiaryBankCode: await bankCode.encrypted(),
        crAccontRoutingNo: await routingNo.encrypted(),
        beneficiaryName: await saveAsBeneficiaryName.encrypted(),
        crAccountType: await receiverType.encrypted(),
        connectionType: '',
        isSavedAsBeneficiary: isSaveAsBeneficiary,
        mobileNo: '',
        oTPServiceVerification: otpData);

    OtherBankTransferResponseDOM response = await ref.read(
        getOtherBankTransferResponse(Tuple2(requestData, serviceType)).future);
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
    if (response.globalResponse!.isValid! && response.data != null) {
      paymentResult.success = true;
      paymentResult.title = 'Other Bank Account Transfer is Successful';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        if (context.mounted) AppHelper.showLoader(context, loader);
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: serviceType,
                    transactionId: response.data!.transactionId ?? '0'))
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
    } else if (!response.globalResponse!.isValid!) {
      paymentResult.success = false;
      paymentResult.title = 'Other Bank Account Transfer Failed';
      paymentResult.subTitle = response.globalResponse?.executionMessage ?? '';
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Other Bank Account Transfer Failed';
      paymentResult.subTitle = response.globalResponse?.executionMessage ?? '';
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
    otherBankAccountTransferRequest();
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

  @override
  void onTransferTypeSelection(String serviceType, String purpose, int otpID,
      String platformChargeType, String platformChargeAmount) {
    this.serviceType = serviceType;
    this.purpose = purpose;
    otpId = otpID.toString();

    this.platformChargeType = platformChargeType;
    this.platformChargeAmount = platformChargeAmount;

    updateTransferBtnEnableState();

    log('Service Type : $serviceType , Purpose : $purpose , OTP ID : $otpId');
  }

  @override
  void onBeneficiarySelect(
      MTBOtherAccountBeneficiaryResponseData selectedBene) async {
    receiverBeneficiaryNo = selectedBene.beneficiaryAccountNo ?? '';
    bankCode = selectedBene.bankCode ?? '';
    bankId = selectedBene.bankId.toString();
    branchId = selectedBene.branchId.toString();
    routingNo = selectedBene.routingNo ?? '';
    beneficiaryId = selectedBene.beneficiaryId.toString();

    ref.read(selectedBeneficiaryID.notifier).state =
        selectedBene.beneficiaryId.toString();

    //Update Transfer Type Selection to reset
    serviceType = '';
    purpose = '';
    otpId = '';
    updateTransferBtnEnableState();
  }

  @override
  void onOtherBankBranchSelection(String bankId, String bankCode,
      String branchId, String branchCode, String routingNo) {
    this.bankId = bankId;
    this.bankCode = bankCode;
    this.branchId = branchId;
    this.branchCode = branchCode;
    this.routingNo = routingNo;
    updateTransferBtnEnableState();

    log('Bank id : $bankId, Bank Code : $bankCode, Branch Id : $branchId, Branch Code : $branchCode, Routing No : $routingNo');
  }
}
