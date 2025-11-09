/*
 * Created on Mon Jan 07 2024
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class RegistrationVerifyMobileOtp extends ConsumerStatefulWidget {
  final SelfRegistrationInfo otpData;
  const RegistrationVerifyMobileOtp({super.key, required this.otpData});

  @override
  ConsumerState<RegistrationVerifyMobileOtp> createState() =>
      _RegistrationVerifyMobileOtpState();
}

class _RegistrationVerifyMobileOtpState
    extends ConsumerState<RegistrationVerifyMobileOtp> {
  String smsVerificationCode = '';

  final isSmsVerifiedProvider = StateProvider<bool>((ref) => false);

  final isSmsButtonEnableProvider = StateProvider((ref) => false);

  final smsProgressValueProvider = StateProvider<int>((ref) => 120);
  final smsProgressProvider = StateProvider<double>((ref) => 0.0);

  Timer? smsTimer;
  final smsOTPProvider = StateProvider<String>((ref) => '');
  bool isSetOpt = false;
  final smsOtpController = TextEditingController();
  var otpRefCode = '';

  @override
  void initState() {
    super.initState();
    smsStartTimer();

    AppHelper.platform.setMethodCallHandler((call) async {
      if (call.method == 'updateMessage') {
        ref
            .read(smsOTPProvider.notifier)
            .update((state) => call.arguments['message']);
        isSetOpt = true;
      }
    });
  }

  void smsStartTimer() {
    smsTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      ref.read(smsProgressProvider.notifier).state += 0.0083;
      ref.read(smsProgressValueProvider.notifier).state -= 1;
      if (ref.watch(smsProgressValueProvider) == 0) {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    smsTimer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    otpRefCode = widget.otpData.otpReferenceCode ?? "";
    String smsOtpValue = ref.watch(smsOTPProvider);
    if (isSetOpt && smsOtpValue.isNotEmpty) {
      smsOtpController.text = smsOtpValue;
    }
    final isSmsVerified = ref.watch(isSmsVerifiedProvider);
    final isSmsButtonEnable = ref.watch(isSmsButtonEnableProvider);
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
                extendedAppbar(context, 'Verify User Mobile', false),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Visibility(
                            visible: !isSmsVerified,
                            child: Card(
                              elevation: 1,
                              color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.0)),
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                     Text(
                                      'Verify Mobile OTP',
                                      style: textLarge.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                    ),
                                    const SizedBox(
                                      height: 32,
                                    ),
                                     Text(
                                      'A 6 digit OTP has sent to your registered mobile no',
                                      style: textMedium.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    // Platform.isAndroid
                                    //     ? Center(
                                    //         child: SingleChildScrollView(
                                    //             scrollDirection: Axis.horizontal,
                                    //             child: OtpTextField(
                                    //               numberOfFields: 6,
                                    //               fieldWidth: 50,
                                    //               margin: const EdgeInsets.all(2),
                                    //               borderColor: Theme.of(context).colorScheme.primary,
                                    //               autoFocus: true,
                                    //               focusedBorderColor: Theme.of(context).colorScheme.primary,
                                    //               cursorColor: Theme.of(context).colorScheme.primary,
                                    //               //set to true to show as box or false to show as dash
                                    //               showFieldAsBox: true,
                                    //               //runs when a code is typed in
                                    //               onCodeChanged: (String code) {
                                    //                 if (code.isEmpty) {
                                    //                   smsVerificationCode = '';
                                    //                   ref
                                    //                       .read(
                                    //                           isSmsButtonEnableProvider
                                    //                               .notifier)
                                    //                       .state = false;
                                    //                 }
                                    //               },
                                    //               handleControllers:
                                    //                   (List<TextEditingController?>
                                    //                       controllers) {
                                    //                 if (ref.read(
                                    //                         smsProgressValueProvider) ==
                                    //                     0) {
                                    //                   for (int i = 0;
                                    //                       i < controllers.length;
                                    //                       i++) {
                                    //                     if (controllers[i] != null) {
                                    //                       controllers[i]!.text = "";
                                    //                     }
                                    //                   }
                                    //                 }
                                    //               },

                                    //               //runs when every textfield is filled
                                    //               onSubmit: (String verificationCode) {
                                    //                 smsVerificationCode =p
                                    //                     verificationCode;
                                    //                 ref
                                    //                     .read(isSmsButtonEnableProvider
                                    //                         .notifier)
                                    //                     .state = true;
                                    //               },
                                    //             )),
                                    //       )
                                    //     :
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 32),
                                      child: TextFormField(
                                        showCursor: true,
                                        textInputAction: TextInputAction.done,
                                        textAlign: TextAlign.center,
                                        maxLength: 6,
                                        autofocus: true,
                                        controller: smsOtpController,
                                        keyboardType: TextInputType
                                            .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                                        cursorColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        style: textBody.copyWith(
                                            letterSpacing: 8,
                                            color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                                            fontWeight: FontWeight.bold),
                                        autofillHints: const [
                                          AutofillHints.oneTimeCode
                                        ],
                                        decoration: InputDecoration(
                                          hintText: 'Enter 6 digit OTP',
                                          hintStyle: textBody.copyWith(
                                              letterSpacing: 0,
                                              color: AppColor.gray,
                                              fontWeight: FontWeight.normal),
                                          
                                        ),
                                        onChanged: (String value) {
                                          if (value.length == 6) {
                                            smsVerificationCode = value;
                                            ref
                                                .read(isSmsButtonEnableProvider
                                                    .notifier)
                                                .state = true;
                                          } else {
                                            smsVerificationCode = '';
                                            ref
                                                .read(isSmsButtonEnableProvider
                                                    .notifier)
                                                .state = false;
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          S.of(context).not_received_otp,
                                          style: textTitlePrimary14.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        ),
                                        ElevatedButton(
                                          onPressed: ref.read(
                                                      smsProgressValueProvider) ==
                                                  0
                                              ? () {
                                                  ref
                                                      .read(
                                                          smsProgressValueProvider
                                                              .notifier)
                                                      .state = 120;
                                                  verifyUserMobileInfo(
                                                      context, ref);
                                                }
                                              : null,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: ref.watch(
                                                        smsProgressValueProvider) ==
                                                    0
                                                ? Theme.of(context)
                                                    .colorScheme
                                                    .primary
                                                : AppColor.lightGray,
                                          ),
                                          child: Wrap(
                                            children: [
                                              Text(S.of(context).resend)
                                            ],
                                          ),
                                        ),
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            CircularProgressIndicator(
                                              value: ref.watch(
                                                  smsProgressProvider), // Primary progress value (0.0 to 1.0)
                                              valueColor:
                                                  const AlwaysStoppedAnimation<
                                                      Color>(AppColor.gray),
                                              backgroundColor: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                            ),
                                            if (ref.watch(
                                                    smsProgressValueProvider) >
                                                0)
                                              Text(
                                                  ref
                                                      .watch(
                                                          smsProgressValueProvider)
                                                      .toString(),
                                                  style: textBody.copyWith(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w100,
                                                      color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    MiniButton(
                                      onPressed: isSmsButtonEnable
                                          ? () {
                                              if (smsVerificationCode.isEmpty) {
                                                if (context.mounted) {
                                                  showCustomSnackBar(context,
                                                      S.of(context).otp_empty,
                                                      isError: true);
                                                }
                                              } else {
                                                verifyOTP(context, ref, 'SMS',
                                                    smsVerificationCode);
                                              }
                                            }
                                          : null,
                                      text: S.of(context).verify,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      radius: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }

  //Verify SMS Email OTP
  Future<void> verifyOTP(BuildContext context, WidgetRef ref,
      String verifyMedia, String verificationCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    if (context.mounted) {
      loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
    }

    SelfRegVerifyMobileRequestData reqData = SelfRegVerifyMobileRequestData(
        selfRegistrationReferenceNo: widget.otpData.selfRegistrationReferenceNo,
        otpRefNum: otpRefCode,
        mediaAddress: widget.otpData.mobileNumber,
        otpValue: smsOtpController.text,
        os: widget.otpData.os,
        browser: widget.otpData.browser);

    final verifyResponse =
        await ref.read(selfRegVerifyMobileProvider(reqData).future);

    if (verifyResponse.globalResponse!.isValid!) {
      ref.read(isSmsVerifiedProvider.notifier).state = true;
      smsTimer?.cancel();

      Navigator.of(context).popAndPushNamed(
          '/RegstrationMethodSelectionStepTwo',
          arguments: widget.otpData);
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }

  Future<void> verifyUserMobileInfo(BuildContext context, WidgetRef ref) async {
    //resend otp will be this
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    if (context.mounted) {
      loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
    }

    final verifyResponse = await ref.read(validateUserMobileProvider(
            VerificationData(
                userMobileNo: widget.otpData.mobileNumber,
                selfRegistrationReferenceNo:
                    widget.otpData.selfRegistrationReferenceNo,
                oTPReferenceNumber: widget.otpData.otpReferenceCode))
        .future);

    if (verifyResponse.globalResponse.isValid! &&
        verifyResponse.verificationData != null) {
      otpRefCode = verifyResponse.verificationData!.oTPReferenceCode ?? '';
      widget.otpData.otpReferenceCode = otpRefCode;
      ref.read(smsProgressProvider.notifier).state = 0.0;
      ref.read(smsProgressValueProvider.notifier).state = 120;
      smsStartTimer();
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }

  // //Resend sms email otp
  // Future<void> resendSmsEmailOtp(
  //     BuildContext context, WidgetRef ref, String verifyMedia) async {
  //   bool connectionStatus =
  //       await ConnectionStatusSingleton.getInstance().checkConnection();

  //   if (!connectionStatus) {
  //     if (context.mounted) {
  //       showCustomSnackBar(context, S.of(context).no_internet, isError: true);
  //     }
  //     return;
  //   }
  //   late OverlayEntry loader;
  //   if (context.mounted) {
  //     loader = AppHelper.overlayLoader(context);
  //     AppHelper.showLoader(context, loader);
  //   }

  //   ResendSmsEmailOTPReqData reqData = ResendSmsEmailOTPReqData(
  //       resetReferenceCode: widget.otpData.oTPReferenceCode,
  //       verificationMedia: verifyMedia);

  //   final resendResponse =
  //       await ref.read(resendSmsEmailOtpProvider(reqData).future);

  //   if (resendResponse.globalResponse!.isValid! &&
  //       resendResponse.data != null) {
  //     widget.otpData.oTPReferenceCode =
  //         resendResponse.data!.oTPReferenceCode ?? '';

  //     if (verifyMedia == 'SMS') {
  //       ref.read(smsProgressProvider.notifier).state = 0.0;
  //       ref.read(smsProgressValueProvider.notifier).state = 120;
  //       smsStartTimer();
  //     } else {
  //       ref.read(emailProgressProvider.notifier).state = 0.0;
  //       ref.read(emailProgressValueProvider.notifier).state = 120;
  //       emailStartTimer();
  //     }

  //     AppHelper.showSnackbar(
  //         context, resendResponse.globalResponse!.executionMessage ?? '');
  //   } else {
  //     if (context.mounted) {
  //       AppHelper.showSnackbar(
  //           context, resendResponse.globalResponse!.executionMessage ?? '');
  //     }
  //   }

  //   AppHelper.hideLoader(loader);
  // }
}
