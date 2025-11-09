/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/dotted_separator.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/user_profile/model/check_user_email_model.dart';
import 'package:mtb_smart_banking/views/user_profile/screens/success_msg_dialog.dart';
import 'package:mtb_smart_banking/views/user_profile/viewmodels/user_profile_viewmodel.dart';

final emailCorrectState = StateProvider<bool>((ref) => true);

class UpdateProfileEmail extends ConsumerStatefulWidget {
  const UpdateProfileEmail({super.key});

  @override
  ConsumerState<UpdateProfileEmail> createState() => _UpdateProfileEmailState();
}

class _UpdateProfileEmailState extends ConsumerState<UpdateProfileEmail>
    with WidgetsBindingObserver
    implements OTPInputWidgetCallback {
  late OverlayEntry loader;
  final _formKey = GlobalKey<FormState>();
  final passController = TextEditingController();
  var _passwordVisible = true;
  FetchUserEmailData? emailData;
  final enableSubmit = StateProvider<bool>((ref) => false);
  String userOtpRefCode = '';

  @override
  void initState() {
    super.initState();
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loader = AppHelper.overlayLoader(context);
    });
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
    final enableSubmitState = ref.watch(enableSubmit);
    final userEmailProvider = ref.watch(getUserEmailProvider);
    final emailCorrectProvider = ref.watch(emailCorrectState);

    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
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
              extendedAppbar(context, S.of(context).update_email, false),
              Expanded(
                child: Form(
                  key: _formKey,
                  onChanged: () {
                    ref.read(enableSubmit.notifier).state =
                        passController.text.isNotEmpty;
                  },
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  userEmailProvider.when(data: (data) {
                                    if (data.globalResponse!.isValid!) {
                                      emailData = data.data;
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            S.of(context).update_email_desc,
                                            style: textSemiLarge.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          Text(
                                            S.of(context).email,
                                            style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Text(
                                            data.data!.email!,
                                            style: textBody.copyWith(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 8.0),
                                            child: DottedSeparator(
                                                color: Colors.grey),
                                          ),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          Text(
                                            'My email address is',
                                            style: textBody.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Row(
                                            children: [
                                              Flexible(
                                                fit: FlexFit.loose,
                                                child: RadioListTile<int>(
                                                  dense: true,
                                                  contentPadding:
                                                      EdgeInsets.zero,
                                                  title: const Text('Correct'),
                                                  value: 0,
                                                  groupValue:
                                                      emailCorrectProvider
                                                          ? 0
                                                          : 1,
                                                  onChanged: (int? value) {
                                                    ref
                                                        .read(emailCorrectState
                                                            .notifier)
                                                        .state = value! == 0;
                                                    ref
                                                            .read(enableSubmit
                                                                .notifier)
                                                            .state =
                                                        passController
                                                            .text.isNotEmpty;
                                                  },
                                                ),
                                              ),
                                              Flexible(
                                                fit: FlexFit.loose,
                                                child: RadioListTile<int>(
                                                  dense: true,
                                                  contentPadding:
                                                      EdgeInsets.zero,
                                                  title:
                                                      const Text('Incorrect'),
                                                  value: 1,
                                                  groupValue:
                                                      emailCorrectProvider
                                                          ? 0
                                                          : 1,
                                                  onChanged: (int? value) {
                                                    passController.text = "";
                                                    ref
                                                        .read(emailCorrectState
                                                            .notifier)
                                                        .state = value! == 0;
                                                    ref
                                                        .read(enableSubmit
                                                            .notifier)
                                                        .state = true;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (emailCorrectProvider)
                                            Column(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 8.0,
                                                      horizontal: 16.0),
                                                  child: FormFieldStyle(
                                                    controller: passController,
                                                    label:
                                                        S.of(context).password,
                                                    hint: "Enter password",
                                                    obcureText:
                                                        _passwordVisible,
                                                    hasBottomBorder: true,
                                                    contentPadding: 0,
                                                    validator: (input) => input!
                                                            .isEmpty
                                                        ? S
                                                            .of(context)
                                                            .fieldShouldNotBeEmpty
                                                        : null,
                                                    suffixIcon: IconButton(
                                                      icon: Icon(
                                                        // Based on passwordVisible state choose the icon
                                                        _passwordVisible
                                                            ? Icons.visibility
                                                            : Icons
                                                                .visibility_off,
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.primaryAltarColor ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                      ),
                                                      onPressed: () {
                                                        // Update the state i.e. toogle the state of passwordVisible variable
                                                        setState(() {
                                                          _passwordVisible =
                                                              !_passwordVisible;
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          SizedBox(height: minHeight),
                                        ],
                                      );
                                    } else {
                                      return Text(data
                                          .globalResponse!.executionMessage!);
                                    }
                                  }, error:
                                      (Object error, StackTrace stackTrace) {
                                    return Text(S.of(context).failed_load_info);
                                  }, loading: () {
                                    return Center(
                                        child: Lottie.asset(
                                            "assets/json/ic_mtb_loader.json",
                                            height: 150.0));
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      CustomButton(
                        onPressed: enableSubmitState
                            ? () async {
                                submitForm(false);
                              }
                            : null,
                        text: S.of(context).update,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> submitForm(bool isResend) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (emailData == null) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).failed_process,
            isError: true);
      }
      return;
    }

    EmailVerificationCodeRes response = await ref.read(
        emailVerificationCodeProvider(EmailVerificationCodeReqData(
                email: await emailData!.email!.encrypted(),
                requestReferenceNo: emailData!.requestReferenceNo!,
                isResent: isResend,
                oTPReferenceCode: userOtpRefCode.isNotEmpty
                    ? userOtpRefCode
                    : await ''.encrypted()))
            .future);
    if (response.globalResponse != null &&
        response.globalResponse!.isValid! &&
        response.data!.oTPReferenceCode != null) {
      AppHelper.hideLoader(loader);
      if (!isResend && context.mounted) {
        userOtpRefCode = response.data!.oTPReferenceCode!;
        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode,
            otpSentToMessage: S.of(context).otp_sent_to_email);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            content: Text(S.of(context).otp_sent_to,
                style: textBody.copyWith(color: Colors.white))));
      }
    } else {
      AppHelper.hideLoader(loader);

      AppHelper.handleExecutionFailed(context, response.globalResponse!);
    }
  }

  @override
  void onCancelOTP() {
    Navigator.of(context).pop();
  }

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    AddUserEmailRes response = await ref.read(updateUserEmailProvider(
            AddUserEmailReqData(
                email: emailData!.email,
                password: await passController.text.encrypted(),
                requestReferenceNo: emailData!.requestReferenceNo,
                correctEmail: ref.read(emailCorrectState),
                oTPServiceVerification: OTPServiceVerification(
                    oTPGenerationReferenceCode: userOtpRefCode,
                    purpose: await "EMAIL_ADD".encrypted(),
                    userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid!) {
      String msg = await response.globalResponse!.executionMessage!.decrypted();
      showDialog(
          context: context,
          builder: (context) => Padding(
                padding: MediaQuery.of(context).viewInsets,
                child: SuccessMsgDialog(msg: msg),
              ));
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  String formatEmail(String email) {
    List<String> ary = email.split('@');
    if (ary.length > 1) {
      return "${ary[0].substring(0, 1)}*****${ary[0].substring(ary[0].length - 1)}@${ary[1]}";
    }
    return email;
  }
}
