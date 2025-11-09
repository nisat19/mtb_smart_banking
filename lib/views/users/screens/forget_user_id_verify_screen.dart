/*
 * Created on Thu Jan 02 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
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
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/password/widgets/PasswordChangeTextFieldWidget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/users/provider/user_view_model.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class ForgetUserIdVerifyScreen extends ConsumerStatefulWidget {
  const ForgetUserIdVerifyScreen({super.key});

  @override
  ConsumerState<ForgetUserIdVerifyScreen> createState() =>
      _ForgetUserIdVerifyScreenState();
}

class _ForgetUserIdVerifyScreenState
    extends ConsumerState<ForgetUserIdVerifyScreen>
    implements OTPInputWidgetCallback {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final mobileNumberController = TextEditingController();

  String otpAppRefCode = '';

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
            extendedAppbar(context, 'Recover User ID', true),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                       Text(
                        'Enter MTB Neo Registered Mobile Number',
                        style: textMedium.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 32,
                      ),
                      PasswordChangeTextFieldWidget(
                        label: 'Enter Mobile No',
                        hint: 'Mobile No',
                        controller: mobileNumberController,
                        validationMsg: 'Mobile No is required',
                        keyboardType: TextInputType.number,
                        secureText: false,
                        fieldType: FieldType.userId,
                        validator: (input) {
                          if (input!.isEmpty || input.length != 11) {
                            return 'Valid mobile no is required';
                          } else {
                            return null;
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      MiniButton(
                        onPressed: () {
                          AppHelper.unfocus();
                          if (_formKey.currentState != null &&
                              _formKey.currentState!.validate()) {
                            verifyMobileNo(context);
                          }
                        },
                        text: S.of(context).verify,
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                        radius: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Verify User Details
  Future<void> verifyMobileNo(BuildContext context) async {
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

    final verifyResponse = await ref.read(verifyUserMobileNoForRecoverProvider(
            Tuple2(mobileNumberController.text.trim(), otpAppRefCode))
        .future);

    if (verifyResponse.globalResponse!.isValid!) {
      otpAppRefCode = verifyResponse.data!.oTPReferenceCode!;
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Mobile No', value: mobileNumberController.text.trim()),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, otpAppRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, verifyResponse.globalResponse);
    }

    AppHelper.hideLoader(loader);
  }

  //Recover User ID
  Future<void> recoverUserId(BuildContext context, String userOtp) async {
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

    final verifyResponse = await ref.read(recoverUserIdProvider(
            Tuple3(mobileNumberController.text.trim(), otpAppRefCode, userOtp))
        .future);

    if (verifyResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'User ID Recovery Successful',
          message:
              'Your User ID has been successfully recovered. Please note down your User ID for future reference \nUser ID: ${verifyResponse.data!.userId}',
          buttonType: ButtonType.login,
          backRoute: 'AppLogin');
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, verifyResponse.globalResponse);
    }

    AppHelper.hideLoader(loader);
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    recoverUserId(context, value);
  }

  @override
  void resendOtp(ResendCallback callback) {
    verifyMobileNo(context);
  }
}
