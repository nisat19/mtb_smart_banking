/*
 * Created on Sun Jan 12 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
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
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_direct_pay_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/binimoy/widgets/binimoy_beneficiary_list_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class BinimoyDirectPayScreen extends ConsumerStatefulWidget {
  const BinimoyDirectPayScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BinimoyDirectPayScreenState();
}

class _BinimoyDirectPayScreenState extends ConsumerState<BinimoyDirectPayScreen>
    with WidgetsBindingObserver
    implements
        AccountSelectionCallback,
        AmountCallbacks,
        BeneficiarySelectionCallback,
        OTPInputWidgetCallback,
        BinimoyRegistrationCallBack {
  final submitBtnEnableSateProvider = StateProvider<bool>((ref) {
    return false;
  });
  var sourceType = '';
  var sourceAccCardNo = '';
  var sourceAvailableBalance = '';

  late OverlayEntry loader;
  String appSignature = '';
  var transferAmount = '';
  var remarks = '';
  var userOtpRefCode = '';
  var userOtpValue = '';

  var binimoyReceiver = '';
  var binimoyReceiverBankCode = '';
  var binimoyReceiverId = 0;
  var userVirtuaId = '';
  var userMobileNo = '';
  PaymentResult paymentResult = PaymentResult();

  late MTBOtherAccountBeneficiaryResponseData selectedBeneficiary;

  @override
  void initState() {
    super.initState();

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
            extendedAppbar(context, "Binimoy Direct Pay", false),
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
                              sourceOrDestination: SourceOrDestination.source),
                          BeneficiaryListWidget(
                              beneficiaryFor: 'IDTP',
                              beneficiarySelectionCallback: this,
                              title: 'Binimoy Beneficiary'),
                          AmountPickerWidget(
                            amountCallbacks: this,
                            showAmount: true,
                            showRemarks: true,
                          ),
                        ],
                      ),
                    ),
                  )),
                  CustomButton(
                    onPressed: ref.watch(submitBtnEnableSateProvider)
                        ? () async {
                            getUserBinimoyDetails();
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
    );
  }

  //Get User BiniMoy Account Details
  Future<void> getUserBinimoyDetails() async {
    AppHelper.unfocus();

    //Balance Validation
    if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
        double.parse(transferAmount)) {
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
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    BinimoyUserModel? response =
        await ref.read(binimoyUserDetailsProvider.future);

    if (response != null && response.globalResponse!.isValid!) {
      userVirtuaId = response.requestedVirtualID ?? '';
      userMobileNo = response.mobileNo ?? '';

      //If User Binimoy Details is not valid then generate OTP
      generateOTP();
    } else {
      AppHelper.hideLoader(loader);
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  //Generate OTP if everything is valid
  Future<void> generateOTP() async {
    SendOTPData otpRequest = SendOTPData(
        purpose: await (selectedBeneficiary.purpose ?? '').encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await selectedBeneficiary.otpId.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: null);
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);

    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data!.oTPReferenceCode ?? '';
    }
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(name: 'Sender VID', value: userVirtuaId),
          NameValuePairModel(name: 'Sender Mobile', value: userMobileNo),
          NameValuePairModel(name: 'Receiver VID', value: binimoyReceiver),
          NameValuePairModel(
              name: 'Transfer Amount',
              value:
                  'BDT ${(double.parse(transferAmount)).formatWithCommasAndTwoDecimals()}'),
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

  //Do Binimoy FT
  Future<void> doBinimoyFT(String binimoyPIN, String userVID) async {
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
        purpose: await (selectedBeneficiary.purpose ?? '').encrypted());

    //Form Beneficiary Data
    MFSBeneficiary mFSBeneficiary = MFSBeneficiary(
        mFSAccount: await binimoyReceiver.encrypted(),
        mFSTypeId: await selectedBeneficiary.otpId.toString().encrypted(),
        benNickName: await selectedBeneficiary.nickName!.encrypted(),
        mFSBenAccountName:
            await (selectedBeneficiary.bankName ?? '').encrypted(),
        benId: await selectedBeneficiary.beneficiaryId.toString().encrypted());

    //Form Request Data
    MFSFundTransfer mfsFundTransfer = MFSFundTransfer(
        mFSBeneficiary: mFSBeneficiary,
        senderMobileNo: await userMobileNo.encrypted(),
        receiverMobileNo: await binimoyReceiver.encrypted(),
        transferAmount: await transferAmount.encrypted(),
        transferRemarks: await remarks.encrypted(),
        fromAccount: await sourceAccCardNo.encrypted(),
        senderID: await userVirtuaId.encrypted(),
        senderPIN: await binimoyPIN.encrypted());

    GlobalResponse? response = await ref.read(
        binimoyDirectPayResponseProvider(Tuple2(mfsFundTransfer, otpData))
            .future);
    AppHelper.hideLoader(loader);

    if (sourceType == SourceType.card.name.toUpperCase()) {
      paymentResult.source = sourceAccCardNo.maskingCard();
    } else {
      paymentResult.source = sourceAccCardNo;
    }
    paymentResult.destination = binimoyReceiver;

    paymentResult.amount = '${double.parse(transferAmount)}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'Binimoy Transfer is Successful';

      paymentResult.subTitle =
          await AppHelper.getDecrypted(response.executionMessage ?? '');
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
//         ReceiptDownloadRes? downloadRes = await ref.read(
//             feesDownloadInvoiceProvider(ReceiptDownloadData(
//                     type: 'IDTP', transactionId: response.data!.trxnId ?? '0'))
//                 .future);

//         if (downloadRes != null) {
//           AppHelper.launchURL(downloadRes.data!.sourceUrl!);
//         } else {
// // ignore: use_build_context_synchronously
//           showCustomSnackBar(context, S.of(context).failed_report_download);
//         }
        //showCustomSnackBar(context, S.of(context).not_available);
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (response != null && !response.isValid!) {
      paymentResult.success = false;
      paymentResult.title = 'Binimoy Transfer Failed';
      paymentResult.subTitle =
          await AppHelper.getDecrypted(response.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Binimoy Transfer Failed';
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

  //Submit Button Enable State
  void updateTransferBtnEnableState() {
    if (sourceAccCardNo.isEmpty ||
        transferAmount.isEmpty ||
        binimoyReceiver.isEmpty) {
      return;
    } else {
      ref.read(submitBtnEnableSateProvider.notifier).state = true;
    }
  }

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    sourceType = sourceOrDestination.name;
    sourceAccCardNo = selectedAccdNumber;
    sourceAvailableBalance = selectedAccAmount;
    updateTransferBtnEnableState();
  }

  @override
  void onAmountListen(String amount) {
    transferAmount = amount.replaceCommasBdt();
    updateTransferBtnEnableState();
  }

  @override
  void onBeneficiarySelect(MTBOtherAccountBeneficiaryResponseData beneficiary) {
    selectedBeneficiary = beneficiary;
    binimoyReceiver = beneficiary.beneficiaryAccountNo!;
    binimoyReceiverId = beneficiary.beneficiaryId ?? 0;
    updateTransferBtnEnableState();
  }

  @override
  void onCancelOTP() {}

  @override
  void onChargeVatListen(String vat, String charge) {}

  @override
  void onRemarksListen(String value) {
    remarks = value;
  }

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;

    double transferAmountBinimoy = double.parse(transferAmount);
    String formattedAmount = NumberFormat("0.00").format(transferAmountBinimoy);
    determinePosition().then((value) {
      String latitude = value.latitude.toStringAsFixed(6);
      String longitude = value.longitude.toStringAsFixed(6);
      getBinimoyWebSDKResource(context, loader, ref, userVirtuaId, userMobileNo,
          latitude, longitude, binimoyReceiver, formattedAmount, '3', this);
    }).catchError((error) {
      showDialog(
          context: context,
          builder: (context) => Padding(
                padding: MediaQuery.of(context).viewInsets,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              error,
                              style: textSemiMediumBold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Row(
                            children: [
                              const Spacer(),
                              Expanded(
                                flex: 3,
                                child: MiniButton(
                                  text: S.of(context).close,
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ),
                              const Spacer(),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ));
    });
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
  void setRegistrationValue(String value, String senderVid, bool isSuccess) {
    if (isSuccess) {
      doBinimoyFT(value, senderVid);
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }
}
