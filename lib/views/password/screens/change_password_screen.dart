/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/password/models/password_change_req_dom.dart';
import 'package:mtb_smart_banking/views/password/viewmodels/forget_password_viewmodel.dart';
import 'package:mtb_smart_banking/views/password/widgets/PasswordChangeTextFieldWidget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late String passwordRegex;

  final oldPasswordController = TextEditingController();

  final passwordController = TextEditingController();

  final newPasswordController = TextEditingController();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      getPasswordChangeConfiguration(context);
    });
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {});
    // Clean up the controller when the widget is disposed.
    oldPasswordController.dispose();
    newPasswordController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                extendedAppbar(context, S.of(context).change_password, false),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Padding(
                                    padding: const EdgeInsets.all(18),
                                    child: Form(
                                      key: _formKey,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          PasswordChangeTextFieldWidget(
                                            label: 'Enter Old Password',
                                            hint: 'Old Password',
                                            controller: oldPasswordController,
                                            validationMsg: 'Password required',
                                            keyboardType: TextInputType.text,
                                            secureText: true,
                                            fieldType: FieldType.password,
                                            validator: (input) {
                                              if (input!.isEmpty ||
                                                  input.length < 8) {
                                                return 'Invalid password';
                                              } else {
                                                return null;
                                              }
                                            },
                                          ),
                                          SizedBox(
                                            height: minHeight,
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
                                                return 'Invalid password';
                                              }
                                              RegExp regex =
                                                  RegExp(passwordRegex);

                                              if (!regex.hasMatch(input)) {
                                                return 'Invalid Password, Follow New Password Rules';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(
                                            height: minHeight,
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
                                                return 'Invalid password';
                                              }

                                              RegExp regex =
                                                  RegExp(passwordRegex);

                                              if (!regex.hasMatch(input)) {
                                                return 'Invalid Password, Follow New Password Rules';
                                              }

                                              return null;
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
                                    Theme.of(context).colorScheme.primary),
                                          )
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
                      CustomButton(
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
                              submitPasswordChangeRequest(context, ref);
                            }
                          }
                        },
                        text: S.of(context).submit,
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ],
            )),
      ),
    );
  }

  //Get Module Configuration
  Future<void> getPasswordChangeConfiguration(BuildContext context) async {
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

    final configurationResponse = await ref
        .read(moduleConfigurationResProvider("PASSWORD_VALIDATION").future);

    if (configurationResponse.globalResponse!.isValid! &&
        configurationResponse.data != null) {
      passwordRegex =
          await configurationResponse.data!.configValue!.decrypted();
    }

    AppHelper.hideLoader(loader);
  }

  //   @override
  Future<void> submitPasswordChangeRequest(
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

    PasswordChangeReqData reqData = PasswordChangeReqData(
        currentPassword: oldPasswordController.text,
        newPassword: passwordController.text,
        confirmNewPassword: newPasswordController.text);

    final resetResponse =
        await ref.read(changePasswordResProvider(reqData).future);

    if (resetResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Password Change is Successful',
          message:
              'For your security, please do not share your password with anyone.\nMTB will not ask for the password',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, resetResponse.globalResponse);
      }
    }

    AppHelper.hideLoader(loader);
  }
}
