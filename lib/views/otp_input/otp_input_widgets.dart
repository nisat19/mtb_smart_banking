/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import '../../generated/l10n.dart';
import '../../res/color/app_color.dart';
import '../../res/string/text_styles.dart';
import '../../res/util/app_helper.dart';
import '../../res/widget/button_primary.dart';
import '../../res/widget/form_field_style.dart';

final progressProvider = StateProvider<double>((ref) => 0.0);
final progressValueProvider = StateProvider<int>((ref) => 120);
final smsOTPProvider = StateProvider<String>((ref) => '');

// ignore: must_be_immutable
class OTPInputWidget extends ConsumerStatefulWidget {
  OTPInputWidgetCallback callback;
  List<NameValuePairModel> transferData;
  String? otpSentToMessage;
  String otpReferenceCode;
  String? title;
  String? notice;
  bool? needPop = true;
  String? submitText;

  OTPInputWidget(
      {super.key,
      required this.callback,
      required this.transferData,
      this.otpSentToMessage,
      required this.otpReferenceCode,
      this.title,
      this.notice,
      this.needPop,
      this.submitText});

  @override
  ConsumerState<OTPInputWidget> createState() => _OTPInputWidgetState();
}

class _OTPInputWidgetState extends ConsumerState<OTPInputWidget>
    implements ResendCallback {
  late OverlayEntry loader;
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  String otpRefCode = '';
  Timer? timer;
  bool isSetOpt = false;
  bool autoCleanField = true;
  final otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loader = AppHelper.overlayLoaderCircularIndicator(context);
    // Start a timer to increase the progress value
    startTimer();

    AppHelper.platform.setMethodCallHandler((call) async {
      if (call.method == 'updateMessage') {
        ref
            .read(smsOTPProvider.notifier)
            .update((state) => call.arguments['message']);
        isSetOpt = true;
      }
    });
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      ref.read(progressProvider.notifier).state += 0.0083;
      ref.read(progressValueProvider.notifier).state -= 1;
      if (ref.watch(progressValueProvider) == 0) {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    String otpValue = ref.watch(smsOTPProvider);
    if (isSetOpt && otpValue.isNotEmpty) {
      isSetOpt = false;
      otpController.text = otpValue;
    }

    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          child: Center(
            child: Wrap(
              children: [
                Form(
                  key: _formKey,
                  onChanged: () => setState(
                      () => _enableSubmit = otpController.text.isNotEmpty),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor, // Container background color
                      borderRadius:
                          BorderRadius.circular(8.0), // Set the corner radius
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(widget.title ?? S.of(context).otp,
                            style: textLarge),
                        SizedBox(
                          height: minHeight * 2,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                              textAlign: TextAlign.center,
                              widget.otpSentToMessage != null
                                  ? widget.otpSentToMessage!
                                  : S.of(context).otp_sent_to_common,
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ),
                        SizedBox(
                          height: minHeight * 2,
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
                        //                   verificationCode = '';
                        //                 }
                        //               },
                        //               handleControllers:
                        //                   (List<TextEditingController?>
                        //                       controllers) {
                        //                 if (isSetOpt && otpValue.isNotEmpty) {
                        //                   for (int i = 0;
                        //                       i < otpValue.length;
                        //                       i++) {
                        //                     var char = otpValue[i];
                        //                     if (controllers[i] != null) {
                        //                       controllers[i]!.text = char;
                        //                     }
                        //                   }
                        //                   verificationCode = otpValue;
                        //                   isSetOpt = false;
                        //                 } else if (autoCleanField &&
                        //                     ref.watch(progressValueProvider) == 0) {
                        //                       autoCleanField = false;
                        //                   for (int i = 0;
                        //                       i < controllers.length;
                        //                       i++) {
                        //                     if (controllers[i] != null) {
                        //                       controllers[i]!.text = "";
                        //                     }
                        //                   }
                        //                 }
                        //               },
                        //               onSubmit: (String verificationCode) {
                        //                 this.verificationCode = verificationCode;
                        //               },
                        //             )),
                        //       )
                        //     :
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: TextFormField(
                            showCursor: true,
                            textInputAction: TextInputAction.done,
                            textAlign: TextAlign.center,
                            maxLength: 6,
                            autofocus: true,
                            controller: otpController,
                            keyboardType: TextInputType
                                .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                            cursorColor: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary,
                            style: textBody.copyWith(
                                letterSpacing: 8,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold),
                            autofillHints: const [AutofillHints.oneTimeCode],
                            decoration: InputDecoration(
                              counterStyle: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.primaryAltarColor ??
                                      Theme.of(context).colorScheme.primary),
                              hintText: 'Enter 6 digit OTP',
                              hintStyle: textBody.copyWith(
                                  letterSpacing: 0,
                                  color: AppColor.gray,
                                  fontWeight: FontWeight.normal),
                              /*focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.primaryAltarColor ??
                                        Theme.of(context)
                                            .colorScheme
                                            .primary), // Change the color as needed
                              ),
                              enaOTPValidationedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Colors
                                        .grey), // Change the color as needed
                              ),*/
                            ),
                            validator: (input) {
                              if (input!.isEmpty) {
                                return S.of(context).fieldShouldNotBeEmpty;
                              } else if (input.length < 6) {
                                return S.of(context).invalid_otp;
                              } else {
                                return null;
                              }
                            },
                          ),
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              S.of(context).not_received_otp,
                              style: textTitlePrimary14.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: minHeight,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: MiniButton(
                                text: 'Resend',
                                isDefault: false,
                                onPressed: ref.read(progressValueProvider) == 0
                                    ? () {
                                        otpController.text = "";
                                        timerReset();
                                        widget.callback.resendOtp(this);
                                      }
                                    : null,
                              ),
                            ),
                            SizedBox(
                              width: minHeight,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    value: ref.watch(
                                        progressProvider), // Primary progress value (0.0 to 1.0)
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                            AppColor.gray),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  if (ref.watch(progressValueProvider) > 0)
                                    Text(
                                        ref
                                            .watch(progressValueProvider)
                                            .toString(),
                                        style: textBody.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w100,
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.transferData.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return widget.transferData[index].value.isNotEmpty
                                ? const CustomDivider(
                                    dividerColor: AppColor.platinumGray,
                                    horizontalPadding: 8.0,
                                    verticalPadding: 8.0,
                                  )
                                : Container();
                          },
                          itemBuilder: (context, index) {
                            final item = widget.transferData[index];
                            return widget.transferData[index].value.isNotEmpty
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                          child: Text(
                                        item.name,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      )),
                                      Expanded(
                                        child: Text(
                                          textAlign: TextAlign.end,
                                          item.value,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      )
                                    ],
                                  )
                                : Container();
                          },
                        ),

                        SizedBox(
                          height: minHeight,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: MiniButton(
                                isDefault: false,
                                onPressed: () async {
                                  // ref
                                  //     .read(smsOTPProvider.notifier)
                                  //     .update((state) => '987655');
                                  Navigator.of(context).pop();
                                  widget.callback.onCancelOTP();
                                },
                                text: (S.of(context).cancel),
                              ),
                            ),
                            Expanded(
                              child: MiniButton(
                                isDefault: true,
                                onPressed: _enableSubmit
                                    ? () {
                                        if (_formKey.currentState != null &&
                                            _formKey.currentState!.validate()) {
                                          if (widget.needPop == null ||
                                              widget.needPop!) {
                                            Navigator.of(context).pop();
                                          }
                                          widget.callback.onSubmitOTP(
                                              otpController.text,
                                              widget.otpReferenceCode);
                                        }
                                      }
                                    : null,
                                text: widget.submitText ?? S.of(context).submit,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        if (widget.notice != null)
                          Align(
                              alignment: Alignment.center,
                              child: Text(
                                widget.notice!,
                                textAlign: TextAlign.center,
                              ))
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void resendAction() {}

  void timerReset() {
    log('Resend Timer Started');
    autoCleanField = true;
    ref.read(progressValueProvider.notifier).state = 120;
    ref.read(progressProvider.notifier).state = 0.0;
    timer?.cancel();
    startTimer();
  }
}

mixin OTPInputWidgetCallback {
  void onCancelOTP();
  void onSubmitOTP(String value, String refCode);
  void resendOtp(ResendCallback callback);
}

mixin ResendCallback {
  void resendAction();
}
