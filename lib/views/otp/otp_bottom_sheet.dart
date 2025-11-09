import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class OTPBottomSheet extends StatefulWidget {
  OTPCallback callback;

  OTPBottomSheet({super.key, required this.callback});

  @override
  State<OTPBottomSheet> createState() => _OTPBottomSheetState();
}

class _OTPBottomSheetState extends State<OTPBottomSheet> {
  int _hours = 0;
  bool _isRunning = false;
  int _minutes = 10;
  int _seconds = 0;
  Timer? _timer;
  String verificationCode = "";
  bool showFieldBlank = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          if (_minutes > 0) {
            _minutes--;
            _seconds = 59;
          } else {
            if (_hours > 0) {
              _hours--;
              _minutes = 59;
              _seconds = 59;
            } else {
              _cancelTimer();
            }
          }
        }
      });
    });
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _cancelTimer() {
    _isRunning = false;
    _timer?.cancel();
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    print('Bottomshwwt Dispose');
    if (_timer != null) {
      _timer!.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).otp, style: textSemiLarge),
              SizedBox(
                height: minHeight,
              ),
              Text(S.of(context).otp_sent_to, style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
              SizedBox(
                height: minHeight * 3,
              ),
              Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: TextFormField(
                      showCursor: true,
                      textInputAction: TextInputAction.done,
                      textAlign: TextAlign.center,
                      maxLength: 6,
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

                      decoration: InputDecoration(
                        hintText: 'Enter 6 digit OTP',
                        hintStyle:  textBody.copyWith(
                            letterSpacing: 0,
                            color: AppColor.gray,
                            fontWeight: FontWeight.normal),
                        // focusedBorder: UnderlineInputBorder(
                        //   borderSide: BorderSide(
                        //       color: Theme.of(context)
                        //                 .extension<CustomThemes>()
                        //                 ?.primaryAltarColor ??
                        //             Theme.of(context).colorScheme.primary), // Change the color as needed
                        // ),
                        // enabledBorder: const UnderlineInputBorder(
                        //   borderSide: BorderSide(
                        //       color: Colors.grey), // Change the color as needed
                        // ),
                      ),
                      onChanged: (String value) {
                        if (value.length == 6) {
                          verificationCode = value;
                        } else {
                          verificationCode = '';
                        }
                        log('Verification COde is $verificationCode');
                      },
                    ),
                  ),

                  /* OtpTextField(
                        numberOfFields: 6,
                        margin: const EdgeInsets.all(2),
                        fieldWidth: 50,
                        borderColor: Theme.of(context).colorScheme.primary,
                        focusedBorderColor: Theme.of(context).colorScheme.primary,
                        //set to true to show as box or false to show as dash
                        showFieldAsBox: true,
                        filled: true,
                        //runs when a code is typed in
                        onCodeChanged: (String code) {
                          //handle validation or checks here
                          if (code.isEmpty) {
                            verificationCode = "";
                          }
                        },
                        handleControllers: (List<TextEditingController?> controllers){

                        },
                        //runs when every textfield is filled
                        onSubmit: (String verificationCode) {
                          // showDialog(
                          //     context: context,
                          //     builder: (context) {
                          //       return AlertDialog(
                          //         title: Text("Verification Code"),
                          //         content: Text('Code entered is $verificationCode'),
                          //       );
                          //     });
                          this.verificationCode = verificationCode;
                        }, // end onSubmit
                      ), */
                ),
              ),
              if (showFieldBlank)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: minHeight,
                    ),
                    Text(S.of(context).otp_empty,
                        style: textBody.copyWith(color: Colors.red)),
                  ],
                ),
              SizedBox(
                height: minHeight * 2,
              ),
              Wrap(
                children: [
                  Text(
                    S.of(context).codeExpire,
                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                  ),
                  Text(
                    '${_minutes.toString().padLeft(2, '0')}:${_seconds.toString().padLeft(2, '0')}',
                    // ${_hours.toString().padLeft(2, '0')}:
                    style: textMedium.copyWith(
                        color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(
                height: minHeight * 2,
              ),
              Row(
                children: [
                  Expanded(
                    child: MiniButton(
                      onPressed: () async {
                        _cancelTimer();
                      },
                      text: S.of(context).cancel,
                      isDefault: false,
                    ),
                  ),
                  Expanded(
                    child: MiniButton(
                      onPressed: verificationCode.length < 6
                          ? null
                          : () {
                              widget.callback.onSubmitOTP(verificationCode);
                            },
                      text: S.of(context).submit,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}

abstract class OTPCallback {
  void onSubmitOTP(String value);
}
