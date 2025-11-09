/*
 * Created on Tue Dec 03 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class QrPaymentOtpDialogScreen extends ConsumerStatefulWidget {
  final QrPaymentOtpDialogScreenCallback callback;
  List<NameValuePairModel> transferData;
  bool isMerchantOtpNeed, cardPinNeed;
  QrPaymentOtpDialogScreen(
      {super.key,
      required this.callback,
      required this.transferData,
      required this.isMerchantOtpNeed,
      required this.cardPinNeed});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _QrPaymentOtpDialogScreenState();
}

class _QrPaymentOtpDialogScreenState
    extends ConsumerState<QrPaymentOtpDialogScreen> {
  final progressProvider = StateProvider<double>((ref) => 0.0);
  final progressValueProvider = StateProvider<int>((ref) => 120);
  final smsOTPProvider = StateProvider<String>((ref) => '');
  bool isSetOpt = false;
  Timer? timer;
  bool autoCleanField = true;

  String cardPin = '';
  String merchantOTP = '';

  @override
  void initState() {
    super.initState();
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

  void timerReset() {
    log('Resend Timer Started');
    autoCleanField = true;
    ref.read(progressValueProvider.notifier).state = 120;
    ref.read(progressProvider.notifier).state = 0.0;
    timer?.cancel();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white, // Container background color
              borderRadius: BorderRadius.circular(8.0), // Set the corner radius
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/png/ic_mtb_logo_red.png',
                  width: 80,
                ),
                SizedBox(
                  height: minHeight * 2,
                ),
                Visibility(
                  visible: widget.isMerchantOtpNeed,
                  child: Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    child: Padding(
                      padding: EdgeInsets.all(minHeight / 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Enter 6 Digit OTP From Merchant',
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 32),
                            child: TextFormField(
                              showCursor: true,
                              textInputAction: TextInputAction.done,
                              textAlign: TextAlign.center,
                              maxLength: 6,
                              autofocus: false,
                              keyboardType: TextInputType
                                  .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                              cursorColor:
                                  Theme.of(context).colorScheme.primary,
                              style: textBody.copyWith(
                                  letterSpacing: 8,
                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold),
                              autofillHints: const [AutofillHints.oneTimeCode],
                              decoration: InputDecoration(
                                hintText: 'Enter 6 digit OTP',
                                hintStyle: textBody.copyWith(
                                    letterSpacing: 0,
                                    color: AppColor.gray,
                                    fontWeight: FontWeight.normal),
                               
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
                              onChanged: (String value) {
                                merchantOTP = value;
                              },
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text(
                                  S.of(context).not_received_otp,
                                  style: textTitlePrimary14.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                ),
                                SizedBox(
                                  width: minHeight,
                                ),
                                ElevatedButton(
                                  onPressed:
                                      ref.read(progressValueProvider) == 0
                                          ? () {
                                              timerReset();
                                              widget.callback.resendOtp();
                                            }
                                          : null,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        ref.watch(progressValueProvider) == 0
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : AppColor.lightGray,
                                  ),
                                  child: Wrap(
                                    children: [Text(S.of(context).resend)],
                                  ),
                                ),
                                SizedBox(
                                  width: minHeight,
                                ),
                                Stack(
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
                                                  .colorScheme
                                                  .primary)),
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                item.name,
                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              )),
                              Expanded(
                                child: Text(
                                  textAlign: TextAlign.end,
                                  item.value,
                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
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
                Visibility(
                  visible: widget.cardPinNeed,
                  child: Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    padding: EdgeInsets.all(minHeight / 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Enter 4 Digit Card PIN',
                          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                        ),
                        TextField(
                          showCursor: true,
                          textInputAction: TextInputAction.done,
                          textAlign: TextAlign.center,
                          maxLength: 4,
                          autofocus: true,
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
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold),
                          autofillHints: const [AutofillHints.oneTimeCode],
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Enter 4 digit PIN',
                            hintStyle: textBody.copyWith(
                                letterSpacing: 0,
                                color: AppColor.gray,
                                fontWeight: FontWeight.normal),
                            
                          ),
                          onChanged: (String value) {
                            cardPin = value;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: minHeight * 2,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MiniButton(
                        onPressed: () async {
                          Navigator.of(context).pop();
                        },
                        text: S.of(context).cancel,
                        isDefault: false,
                      ),
                    ),
                    Expanded(
                      child: MiniButton(
                        onPressed: () {
                          //Check erchant OTP Required & If yes then need to set OTP From Merchant
                          if (widget.isMerchantOtpNeed &&
                              (merchantOTP.isEmpty || merchantOTP.length < 6)) {
                            AppHelper.showSnackbar(
                                context, 'Merchant OTP Required');
                            return;
                          }

                          //Check Card PIN Required & If yes then need to set Card PIN
                          if (widget.cardPinNeed &&
                              (cardPin.isEmpty || cardPin.length < 4)) {
                            AppHelper.showSnackbar(
                                context, 'Card PIN Required');
                            return;
                          }

                          //Everything Okay and confirm button will processed
                          Navigator.of(context).pop();
                          widget.callback
                              .onQRPaymentEmiOTPSubmit(merchantOTP, cardPin);
                        },
                        text: S.of(context).confirm_payment,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//QR EMI OTP Screen Callback
mixin QrPaymentOtpDialogScreenCallback {
  void onQRPaymentEmiOTPSubmit(String merchantOTP, String cardPIN);
  void resendOtp();
}
