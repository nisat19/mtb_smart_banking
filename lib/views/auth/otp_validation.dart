// ignore_for_file: use_build_context_synchronously
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_text_field.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class OTPValidation extends StatefulWidget {
  const OTPValidation({super.key});

  @override
  State<OTPValidation> createState() => _OTPValidationState();
}

class _OTPValidationState extends State<OTPValidation> {
  late OverlayEntry loader;

  int _hours = 0;
  bool _isRunning = false;
  int _minutes = 0;
  int _seconds = 30;
  Timer? _timer;

  @override
  void dispose() {
    if (_timer != null) {
      _timer!.cancel();
    }
    super.dispose();
  }

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    // if (_isRunning) {
    //   _pauseTimer();
    // } else {
    _startTimer();
    // }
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
              extendedAppbar(context, S.of(context).title, false),
              Expanded(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S.of(context).authenticationDetail,
                                  style: textMedium),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: minHeight * 2,
                                ),
                                Text(S.of(context).otp, style: textSemiLarge),
                                Text(S.of(context).otp_sent_to,
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                SizedBox(
                                  height: minHeight * 3,
                                ),
                                OtpTextField(
                                  numberOfFields: 6,
                                  borderColor:
                                      Theme.of(context).colorScheme.primary,
                                  focusedBorderColor:
                                      Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
            Theme.of(context).colorScheme.primary,
                                  //set to true to show as box or false to show as dash
                                  showFieldAsBox: true,
                                  //runs when a code is typed in
                                  onCodeChanged: (String code) {
                                    //handle validation or checks here
                                  },
                                  //runs when every textfield is filled
                                  onSubmit: (String verificationCode) {
                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title:
                                                const Text("Verification Code"),
                                            content: Text(
                                                'Code entered is $verificationCode'),
                                          );
                                        });
                                  }, // end onSubmit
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
                                      '${_minutes.toString().padLeft(2, '0')}:${_seconds.toString().padLeft(2, '0')}', // ${_hours.toString().padLeft(2, '0')}:
                                      style: textMedium.copyWith(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: minHeight * 2,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomButton(
                                        onPressed: () async {
                                          _cancelTimer();
                                        },
                                        text: S.of(context).cancel,
                                        isDefault: false,
                                      ),
                                    ),
                                    Expanded(
                                      child: CustomButton(
                                        onPressed: () async {
                                          if (_isRunning) {
                                            _pauseTimer();
                                          }
                                          Navigator.of(context)
                                              .pushReplacementNamed(
                                                  '/SignInAgent');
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
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
