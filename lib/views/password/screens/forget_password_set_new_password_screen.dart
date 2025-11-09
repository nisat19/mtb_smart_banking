/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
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
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_Verification_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_final_request.dart';
import 'package:mtb_smart_banking/views/password/viewmodels/forget_password_viewmodel.dart';
import 'package:mtb_smart_banking/views/password/widgets/PasswordChangeTextFieldWidget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ForgetPasswordSetNewPasswordScreen extends ConsumerWidget {
  ForgetPasswordSetNewPasswordScreen({super.key, required this.otpData});

  final PasswordResetVerificationResData otpData;

  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final newPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                extendedAppbar(context, S.of(context).password_reset, false),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Card(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.backgroundColor ??
                                Colors.white,
                            elevation: 1,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.0)),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Set New Password',
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      height: 32,
                                    ),
                                    PasswordChangeTextFieldWidget(
                                      label: 'Enter New Password',
                                      hint: 'New Password',
                                      controller: passwordController,
                                      validationMsg: 'Password required',
                                      keyboardType: TextInputType.text,
                                      secureText: true,
                                      fieldType: FieldType.password,
                                      validator: (input) {
                                        if (input!.isEmpty ||
                                            input.length < 8) {
                                          return 'Password required';
                                        } else {
                                          return null;
                                        }
                                      },
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    PasswordChangeTextFieldWidget(
                                      label: 'Confirm New Password',
                                      hint: 'Confirm New Password',
                                      controller: newPasswordController,
                                      validationMsg: 'Password required',
                                      keyboardType: TextInputType.text,
                                      secureText: true,
                                      fieldType: FieldType.password,
                                      validator: (input) {
                                        if (input!.isEmpty ||
                                            input.length < 8) {
                                          return 'Password required';
                                        } else {
                                          return null;
                                        }
                                      },
                                    ),
                                    const SizedBox(
                                      height: 32,
                                    ),
                                    Text(
                                      S.of(context).password_rule,
                                      style: textBody.copyWith(
                                          fontSize: 12,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          MiniButton(
                            onPressed: () {
                              AppHelper.unfocus();
                              if (_formKey.currentState != null &&
                                  _formKey.currentState!.validate()) {
                                if (passwordController.text !=
                                    newPasswordController.text) {
                                  showCustomSnackBar(context,
                                      'New password & confirm password must be same',
                                      isError: true);
                                } else {
                                  submitPasswordResetRequest(context, ref);
                                }
                              }
                            },
                            text: S.of(context).submit,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary,
                            radius: 16,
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

  //Verify User Details
  Future<void> submitPasswordResetRequest(
      BuildContext context, WidgetRef ref) async {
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

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    PasswordResetFinalRequestData reqData = PasswordResetFinalRequestData(
        appVersion: packageInfo.version,
        resetReferenceCode: otpData.resetReferenceCode,
        oTPReferenceCode: otpData.oTPReferenceCode,
        newPassword: passwordController.text,
        confirmPassword: newPasswordController.text);

    final resetResponse = await ref.read(resetPasswordProvider(reqData).future);

    if (resetResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Password Reset is Successful',
          message:
              'For your security, please do not share your password with anyone.\nMTB will not ask for the password',
          backRoute: 'AppLogin',
          buttonType: ButtonType.login);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, resetResponse.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }
}
