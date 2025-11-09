/*
 * Created on Mon Jan 13 2025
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
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_accept_reject_rtp_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class BinimoyAcceptRtpScreen extends ConsumerStatefulWidget {
  RtpRequestListSingleModel selectedRtpRequest;
  BinimoyAcceptRtpScreen({super.key, required this.selectedRtpRequest});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BinimoyAcceptRtpScreenState();
}

class _BinimoyAcceptRtpScreenState extends ConsumerState<BinimoyAcceptRtpScreen>
    with WidgetsBindingObserver
    implements
        AccountSelectionCallback,
        BinimoyRegistrationCallBack,
        OTPInputWidgetCallback {
  final submitBtnEnableSateProvider = StateProvider<bool>((ref) {
    return false;
  });
  var sourceType = '';
  var sourceAccCardNo = '';
  var sourceAvailableBalance = '';

  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';
  var userOtpValue = '';

  var userVirtuaId = '';
  var userMobileNo = '';
  PaymentResult paymentResult = PaymentResult();

  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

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
    amountController.text = widget.selectedRtpRequest.requestAmount ?? '0.0';
    remarksController.text = 'ACCEPT RTP';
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
            extendedAppbar(context, "Binimoy Accept RTP", false),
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
                          Container(
                            margin: const EdgeInsets.all(8.0),
                            padding: const EdgeInsets.all(8.0),
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                 Text(
                                  'Request Amount',
                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                ),
                                TextFormField(
                                  validator: (input) {
                                    if (input!.isEmpty) {
                                      return S
                                          .of(context)
                                          .fieldShouldNotBeEmpty;
                                    } else if (!input.contains(
                                        RegExp(r'^[\.\,\৳\s0-9]+$'))) {
                                      return S.of(context).invalidNumber;
                                    } else if (input.contains('..') ||
                                        input.contains(',,') ||
                                        input.contains(RegExp(r'\s\s$'))) {
                                      return S.of(context).invalidNumber;
                                    } else {
                                      return null;
                                    }
                                  },
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  textAlignVertical: TextAlignVertical.center,
                                  controller: amountController,
                                  enabled: false,
                                  textInputAction: TextInputAction.done,
                                  style: textBody.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.w600),
                                  decoration: const InputDecoration(
                                      hintText:
                                          "Amount", // S.of(context).enter_amount,
                                      ),
                                ),
                                const SizedBox(
                                  height: 8.0,
                                ),
                                 Text(
                                  'Remarks',
                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                ),
                                TextFormField(
                                  validator: (input) {
                                    if (input!.isEmpty) {
                                      return S
                                          .of(context)
                                          .fieldShouldNotBeEmpty;
                                    } else if (!input.contains(
                                        RegExp(r'^[\.\,\৳\s0-9]+$'))) {
                                      return S.of(context).invalidNumber;
                                    } else if (input.contains('..') ||
                                        input.contains(',,') ||
                                        input.contains(RegExp(r'\s\s$'))) {
                                      return S.of(context).invalidNumber;
                                    } else {
                                      return null;
                                    }
                                  },
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  textAlignVertical: TextAlignVertical.center,
                                  controller: remarksController,
                                  enabled: false,
                                  textInputAction: TextInputAction.done,
                                  style: textBody.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.w600),
                                  decoration: const InputDecoration(
                                      hintText:
                                          "ACCEPT RTP", // S.of(context).enter_amount,
                                    ),
                                )
                              ],
                            ),
                          )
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
        double.parse(widget.selectedRtpRequest.requestAmount ?? '0')) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
            isWarning: true);
      }
      return;
    }
    if ((widget.selectedRtpRequest.requestAmount ?? '0')
            .toDoubleWithTwoDecimals() <=
        0) {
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
        purpose: await 'ACCEPT_RTP'.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await '13'.encrypted(),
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
          NameValuePairModel(
              name: 'Receiver VID',
              value: widget.selectedRtpRequest.senderIDTPID ?? ''),
          NameValuePairModel(
              name: 'Transfer Amount',
              value:
                  'BDT ${double.parse((widget.selectedRtpRequest.requestAmount ?? '0')).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Remarks', value: 'ACCEPT RTP')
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

  //Submit Button Enable State
  void updateTransferBtnEnableState() {
    if (sourceAccCardNo.isEmpty) {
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
  void setRegistrationValue(String value, String senderVid, bool isValid) {
    if (isValid) {
      acceptRTPRequest(value, senderVid);
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;

    double transferAmountBinimoy =
        double.parse(widget.selectedRtpRequest.requestAmount ?? '0');
    String formattedAmount = NumberFormat("0.00").format(transferAmountBinimoy);
    determinePosition().then((value) {
      String latitude = value.latitude.toStringAsFixed(6);
      String longitude = value.longitude.toStringAsFixed(6);
      getBinimoyWebSDKResource(
          context,
          loader,
          ref,
          userVirtuaId,
          userMobileNo,
          latitude,
          longitude,
          widget.selectedRtpRequest.senderIDTPID ?? '',
          formattedAmount,
          '3',
          this);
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

  //Accept RTP Request
  Future<void> acceptRTPRequest(
    String value,
    String senderVid,
  ) async {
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
        purpose: await 'ACCEPT_RTP'.encrypted());
    //Reject Reqeust Data
    IDTPGetRequestToPay rejectData = IDTPGetRequestToPay(
      receiverIDTPID:
          await widget.selectedRtpRequest.receiverIDTPID?.encrypted(),
      senderIDTPID: await widget.selectedRtpRequest.senderIDTPID?.encrypted(),
      requestAmount: await widget.selectedRtpRequest.requestAmount?.encrypted(),
      debitAccount: await widget.selectedRtpRequest.debitAccountNo?.encrypted(),
      purpose: await widget.selectedRtpRequest.purpose?.encrypted(),
      senderMobileNo:
          await widget.selectedRtpRequest.senderMobileNo?.encrypted(),
      requestDateTime:
          await widget.selectedRtpRequest.requestDateTime?.encrypted(),
      location: await widget.selectedRtpRequest.location?.encrypted(),
      referenceNo: await widget.selectedRtpRequest.referenceNo?.encrypted(),
      receiverMobileNo:
          await widget.selectedRtpRequest.receiverMobileNo?.encrypted(),
      requestProcessStatus:
          await widget.selectedRtpRequest.requestProcessStatus?.encrypted(),
      requestToPayID:
          await widget.selectedRtpRequest.requestToPayID?.encrypted(),
      debitAccountNo:
          await widget.selectedRtpRequest.debitAccountNo?.encrypted(),
      expiryDateTime:
          await widget.selectedRtpRequest.expiryDateTime?.encrypted(),
    );

    CommonGlobalResponse? response = await ref.read(
        binimoyAcceptRejectRTPProvider(Tuple2(rejectData, otpData)).future);
    AppHelper.hideLoader(loader);
    paymentResult.amount =
        '${double.parse(widget.selectedRtpRequest.requestAmount ?? '0')}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            (widget.selectedRtpRequest.requestAmount ?? '0')
                .toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'RTP Accept Successful';

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.remarks = 'ACCEPT RTP';
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {};
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (response != null && !response.globalResponse!.isValid!) {
      paymentResult.success = false;
      paymentResult.title = 'RTP Accept Failed';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = "ACCEPT RTP";
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'RTP Accept Failed';
      paymentResult.subTitle = "";
      paymentResult.remarks = 'ACCEPT RTP';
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
}
