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
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_accept_reject_rtp_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

final isRefresh = StateProvider<bool>((ref) => false);

class BinimoyRequestToPayResponseScreen extends ConsumerStatefulWidget {
  const BinimoyRequestToPayResponseScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BinimoyRequestToPayResponseScreenState();
}

class _BinimoyRequestToPayResponseScreenState
    extends ConsumerState<BinimoyRequestToPayResponseScreen>
    with WidgetsBindingObserver
    implements OTPInputWidgetCallback {
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';
  var userOtpValue = '';

  late RtpRequestListSingleModel selectedRtpRequest;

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
    final refreshProvider = ref.watch(isRefresh);
    //Airport Service List Provider
    final rtpListProvider = ref.watch(rtpRequestListProvider(refreshProvider));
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
            extendedAppbar(context, "Binimoy RTP Response", false),
            Expanded(
              child: rtpListProvider.when(data: (data) {
                final listData = data.rtpRequestListModel ?? [];
                List<RtpRequestListSingleModel>? requestList = listData;

                return Column(
                  children: [
                    Text('Swipe to Accept or Reject Request',
                        style: textSmall.copyWith(
                            color: Theme.of(context).primaryColor)),
                    requestList.isNotEmpty
                        ? Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: requestList.length,
                              itemBuilder: (context, index) {
                                //Pick Item Card Data
                                final itemData = requestList[index];
                                return Dismissible(
                                  key: Key(index
                                      .toString()), // Provide a unique key for each item.
                                  background: Container(
                                    margin: const EdgeInsets.only(
                                        left: 16.0, right: 16.0, top: 16.0),
                                    color: Colors.green,
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20.0),
                                    child: const Icon(Icons.check,
                                        color: Colors.white),
                                  ),
                                  secondaryBackground: Container(
                                    margin: const EdgeInsets.only(
                                        left: 16.0, right: 16.0, top: 16.0),
                                    color: Colors.red,
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20.0),
                                    child: const Icon(Icons.close,
                                        color: Colors.white),
                                  ),
                                  confirmDismiss: (direction) async {
                                    if (direction ==
                                        DismissDirection.endToStart) {
                                      // Swipe right-to-left: Reject action
                                      final confirm = await showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text("Reject Request"),
                                          content: const Text(
                                              "Are you sure you want to reject this request?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.of(context)
                                                      .pop(false),
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                //Reject This Request
                                                selectedRtpRequest = itemData;
                                                generateOTP(
                                                    'REJECT_RTP', '14', false);
                                                Navigator.of(context)
                                                    .pop(false);
                                              },
                                              child: const Text("Reject"),
                                            ),
                                          ],
                                        ),
                                      );
                                      return confirm ?? false;
                                    } else if (direction ==
                                        DismissDirection.startToEnd) {
                                      // Swipe left-to-right: Accept action
                                      final confirm = await showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text("Accept Request"),
                                          content: const Text(
                                              "Are you sure you want to accept this request?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.of(context)
                                                      .pop(false),
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                //Accept This Request
                                                Navigator.of(context)
                                                    .pop(false);
                                                selectedRtpRequest = itemData;
                                                Navigator.of(context).pushNamed(
                                                    "/BinimoyAcceptRtpScreen",
                                                    arguments:
                                                        selectedRtpRequest);
                                              },
                                              child: const Text("Accept"),
                                            ),
                                          ],
                                        ),
                                      );
                                      return confirm ?? false;
                                    }
                                    return false;
                                  },
                                  onDismissed: (direction) {
                                    if (direction ==
                                        DismissDirection.endToStart) {
                                      // Perform reject action
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                "Request Rejected: ${itemData.senderIDTPID}")),
                                      );
                                    } else if (direction ==
                                        DismissDirection.startToEnd) {
                                      // Perform accept action
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                "Request Accepted: ${itemData.senderIDTPID}")),
                                      );
                                    }
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        left: 16.0, right: 16.0, top: 16.0),
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Sender VID: ${itemData.senderIDTPID}",
                                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                              ),
                                            ),
                                            Text(
                                              itemData.requestAmount ?? "",
                                              style: textBodyBold,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8.0),
                                        Text("Purpose: ${itemData.purpose}",
                                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                        const SizedBox(height: 8.0),
                                        Text(
                                            "Receiving Time: ${itemData.requestDateTime}",
                                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                        const SizedBox(height: 8.0),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                  "Expiry Time: ${itemData.expiryDateTime}",
                                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                            ),
                                            Text(
                                              itemData.requestProcessStatus ??
                                                  "",
                                              style: textBodyBold,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        : noDataFoundWidget(context, 
                            data.globalResponse!.executionMessage!),
                  ],
                );
              }, error: (error, stacktrace) {
                return noDataFoundWidget(context, error.toString());
              }, loading: () {
                return Center(
                    child: Lottie.asset("assets/json/ic_mtb_loader.json",
                        height: 150.0));
              }),
            ),
          ],
        ),
      ),
    );
  }

  //Generate OTP
  //Generate OTP if everything is valid
  Future<void> generateOTP(String purpose, String otpId, bool isAccept) async {
    SendOTPData otpRequest = SendOTPData(
        purpose: await purpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await otpId.encrypted(),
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
          NameValuePairModel(
              name: 'RTP Request ${isAccept ? 'Accepting' : 'Rejecting'} To ',
              value: selectedRtpRequest.senderIDTPID ?? ''),
          NameValuePairModel(
              name: 'Amount', value: selectedRtpRequest.requestAmount ?? ''),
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

  //Reject RTP Request
  Future<void> rejectRTPRequest() async {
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
        purpose: await 'REJECT_RTP'.encrypted());
    //Reject Reqeust Data
    IDTPGetRequestToPay rejectData = IDTPGetRequestToPay(
      receiverIDTPID: await selectedRtpRequest.receiverIDTPID?.encrypted(),
      senderIDTPID: await selectedRtpRequest.senderIDTPID?.encrypted(),
      requestAmount: await selectedRtpRequest.requestAmount?.encrypted(),
      debitAccount: await selectedRtpRequest.debitAccountNo?.encrypted(),
      purpose: await selectedRtpRequest.purpose?.encrypted(),
      senderMobileNo: await selectedRtpRequest.senderMobileNo?.encrypted(),
      requestDateTime: await selectedRtpRequest.requestDateTime?.encrypted(),
      location: await selectedRtpRequest.location?.encrypted(),
      referenceNo: await selectedRtpRequest.referenceNo?.encrypted(),
      receiverMobileNo: await selectedRtpRequest.receiverMobileNo?.encrypted(),
      requestProcessStatus:
          await selectedRtpRequest.requestProcessStatus?.encrypted(),
      requestToPayID: await selectedRtpRequest.requestToPayID?.encrypted(),
      debitAccountNo: await selectedRtpRequest.debitAccountNo?.encrypted(),
      expiryDateTime: await selectedRtpRequest.expiryDateTime?.encrypted(),
    );

    CommonGlobalResponse? rejectRTPResponse = await ref.read(
        binimoyAcceptRejectRTPProvider(Tuple2(rejectData, otpData)).future);

    if (rejectRTPResponse!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Binimoy RTP Request Reject Successful',
          message:
              'Binimoy RTP Request Reject Succesfully for ${selectedRtpRequest.senderIDTPID}',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(
          context, rejectRTPResponse.globalResponse);
    }
    AppHelper.hideLoader(loader);
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;
    rejectRTPRequest();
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
