// ignore_for_file: use_build_context_synchronously
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});

  @override
  ConsumerState<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  bool scrollTop = false;
  String appSignature = "";

  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var _passwordVisible = true;
  var _newPasswordVisible = true;
  var _confirmPasswordVisible = true;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    double appHeight = AppBar().preferredSize.height;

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
          extendBodyBehindAppBar: true,
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          body: Column(
            children: [
              extendedAppbar(context, S.of(context).title, false),
              Expanded(
                child: Form(
                  key: _formKey,
                  onChanged: () => setState(() => _enableSubmit =
                      _formKey.currentState != null &&
                          _formKey.currentState!.validate()),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: appHeight,
                                    ),
                                    Text(S.of(context).change_password,
                                        style: textSemiLarge),
                                    SizedBox(
                                      height: minHeight * 2,
                                    ),
                                    FormFieldStyle(
                                      controller: oldPasswordController,
                                      label: S.of(context).old_password,
                                      hint: "___ ___ ____",
                                      validator: (input) => input!.isEmpty
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      obcureText: _passwordVisible,
                                      hasBottomBorder: true,
                                      contentPadding: 0,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          // Based on passwordVisible state choose the icon
                                          _passwordVisible
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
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
                                    SizedBox(
                                      height: minHeight / 2,
                                    ),
                                    Wrap(
                                      children: [
                                        FormFieldStyle(
                                          controller: newPasswordController,
                                          label: S.of(context).new_password,
                                          hint: "___ ___ ____",
                                          validator: (input) {
                                            if (input!.isEmpty) {
                                              return S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty;
                                            } else if (input ==
                                                oldPasswordController.text) {
                                              return S
                                                  .of(context)
                                                  .pass_should_not_same;
                                            } else {
                                              return null;
                                            }
                                          },
                                          obcureText: _newPasswordVisible,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              // Based on passwordVisible state choose the icon
                                              _newPasswordVisible
                                                  ? Icons.visibility
                                                  : Icons.visibility_off,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                            ),
                                            onPressed: () {
                                              // Update the state i.e. toogle the state of passwordVisible variable
                                              setState(() {
                                                _newPasswordVisible =
                                                    !_newPasswordVisible;
                                              });
                                            },
                                          ),
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                      ],
                                    ),
                                    // if (ref.read(productTypeState) ==
                                    //     ProductType.CARD)
                                    SizedBox(
                                      height: minHeight / 2,
                                    ),
                                    FormFieldStyle(
                                      controller: confirmPasswordController,
                                      label: S.of(context).confirm_new_password,
                                      hint: "___ ___ ____",
                                      validator: (input) {
                                        if (input!.isEmpty) {
                                          return S
                                              .of(context)
                                              .fieldShouldNotBeEmpty;
                                        } else if (input !=
                                            newPasswordController.text) {
                                          return S
                                              .of(context)
                                              .confirm_pass_not_match;
                                        } else {
                                          return null;
                                        }
                                      },
                                      obcureText: _confirmPasswordVisible,
                                      hasBottomBorder: true,
                                      contentPadding: 0,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          // Based on passwordVisible state choose the icon
                                          _confirmPasswordVisible
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                        onPressed: () {
                                          // Update the state i.e. toogle the state of passwordVisible variable
                                          setState(() {
                                            _confirmPasswordVisible =
                                                !_confirmPasswordVisible;
                                          });
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                      height: minHeight,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              onPressed: () async {
                                Navigator.of(context).pop();
                              },
                              text: S.of(context).cancel,
                              isDefault: false,
                            ),
                          ),
                          Expanded(
                            child: CustomButton(
                              onPressed: _enableSubmit
                                  ? () async {
                                      showCupertinoDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          builder: (context) {
                                            return AlertDialog(
                                              backgroundColor: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.backgroundColor ??
                                                  Colors.white,
                                              title: Text(S
                                                  .of(context)
                                                  .change_password),
                                              content: Text(S
                                                  .of(context)
                                                  .change_password_detail),
                                              actions: [
                                                TextButton(
                                                  child: Text(
                                                    S.of(context).no,
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Colors.black),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                ),
                                                TextButton(
                                                  child: Text(S.of(context).yes,
                                                      style: textBody.copyWith(
                                                          color: Theme.of(
                                                                      context)
                                                                  .extension<
                                                                      CustomThemes>()
                                                                  ?.textPrimary ??
                                                              Colors.black)),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                    submitForm(false);
                                                  },
                                                )
                                              ],
                                            );
                                          });
                                    }
                                  : null,
                              text: S.of(context).update,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> submitForm(bool isResend) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      CommonGlobalResponse response = await ref.read(changePasswordProvider(
              Tuple2(newPasswordController.text, oldPasswordController.text))
          .future);

      AppHelper.hideLoader(loader);
      if (response.globalResponse != null &&
          response.globalResponse!.isValid!) {
        Navigator.of(context).pushNamedAndRemoveUntil(
            '/SignInAgent', (Route<dynamic> route) => false);
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    } else {
      AppHelper.showSnackbar(context, S.of(context).no_internet);
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }
}
