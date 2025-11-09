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
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/rtp_request_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/binimoy/widgets/binimoy_beneficiary_list_widget.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class BinimoyRequestToPayRequestScreen extends ConsumerStatefulWidget {
  const BinimoyRequestToPayRequestScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BinimoyRequestToPayScreenState();
}

class _BinimoyRequestToPayScreenState
    extends ConsumerState<BinimoyRequestToPayRequestScreen>
    with WidgetsBindingObserver
    implements
        AmountCallbacks,
        BeneficiarySelectionCallback,
        OTPInputWidgetCallback {
  final submitBtnEnableSateProvider = StateProvider<bool>((ref) {
    return false;
  });

  late OverlayEntry loader;
  String appSignature = '';
  var requestAmount = '';
  var sourceAvailableBalance = '';
  var remarks = '';
  var userOtpRefCode = '';
  var userOtpValue = '';

  var rtpReceiver = '';
  var rtpReceiverBankCode = '';
  var rtpReceiverId = 0;
  var userVirtuaId = '';
  var userMobileNo = '';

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
            extendedAppbar(context, "Binimoy RTP Request", false),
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
                          BeneficiaryListWidget(
                              beneficiaryFor: 'IDTP',
                              beneficiarySelectionCallback: this,
                              title: 'RTP Receiver'),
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
                    text: S.of(context).submit,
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
        purpose: await 'Create RTP'.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await '48'.encrypted(),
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
          NameValuePairModel(name: 'RTP Sender VID', value: userVirtuaId),
          NameValuePairModel(name: 'RTP Sender Mobile', value: userMobileNo),
          NameValuePairModel(name: 'RTP Receiver VID', value: rtpReceiver),
          NameValuePairModel(
              name: 'Request Amount',
              value:
                  'BDT ${(double.parse(requestAmount)).formatWithCommasAndTwoDecimals()}'),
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

//Create RTP Request
  Future<void> createRTPRequest() async {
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
        purpose: await 'Create RTP'.encrypted());
    RTPRequestDataModel requestData = RTPRequestDataModel(
        senderIDTPID: await userVirtuaId.encrypted(),
        senderMobileNo: await userMobileNo.encrypted(),
        senderPIN: await "".encrypted(),
        receiverIDTPID: await rtpReceiver.encrypted(),
        requestAmount: await requestAmount.encrypted(),
        purpose: await remarks.encrypted());

    RtpCreateResponseModel? createRTPResponse = await ref
        .read(binimoyCreateRTPResProvider(Tuple2(requestData, otpData)).future);

    if (createRTPResponse!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Binimoy RTP Request Successful',
          message:
              'Your Binimoy RTP Request Sent Succesfully to $rtpReceiver. You will be notified once the request is accepted.',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(
          context, createRTPResponse.globalResponse);
    }
    AppHelper.hideLoader(loader);
  }

  @override
  void onAmountListen(String amount) {
    requestAmount = amount.replaceCommasBdt();
    updateTransferBtnEnableState();
  }

  @override
  void onChargeVatListen(String vat, String charge) {}

  @override
  void onRemarksListen(String value) {
    remarks = value;
  }

  //Submit Button Enable State
  void updateTransferBtnEnableState() {
    if (requestAmount.isEmpty || rtpReceiver.isEmpty) {
      return;
    } else {
      ref.read(submitBtnEnableSateProvider.notifier).state = true;
    }
  }

  @override
  void onBeneficiarySelect(MTBOtherAccountBeneficiaryResponseData beneficiary) {
    rtpReceiver = beneficiary.beneficiaryAccountNo!;
    rtpReceiverId = beneficiary.beneficiaryId ?? 0;
    updateTransferBtnEnableState();
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;
    createRTPRequest();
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
