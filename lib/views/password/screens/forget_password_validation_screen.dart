/*
 * Created on Wed Oct 09 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/password/viewmodels/forget_password_viewmodel.dart';
import 'package:mtb_smart_banking/views/password/widgets/PasswordChangeTextFieldWidget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class ForgetPasswordValidationScreen extends ConsumerWidget {
  ForgetPasswordValidationScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final userIdController = TextEditingController();
  final accCardController = TextEditingController();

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
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                     Text(
                                      'Enter User ID & Account/Card No',
                                      style: textMedium.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                    ),
                                    const SizedBox(
                                      height: 32,
                                    ),
                                    PasswordChangeTextFieldWidget(
                                      label: 'Enter User ID',
                                      hint: 'User Id',
                                      controller: userIdController,
                                      
                                      validationMsg: 'User ID required',
                                      keyboardType: TextInputType.text,
                                      secureText: false,
                                      fieldType: FieldType.userId,
                                      validator: (input) {
                                        if (input!.isEmpty) {
                                          return 'User ID required';
                                        } else {
                                          return null;
                                        }
                                      },
                                    ),
                                    SizedBox(
                                      height: minHeight * 2,
                                    ),
                                    PasswordChangeTextFieldWidget(
                                      label: 'Enter Acc/Card No',
                                      hint: 'Account/Card Number',
                                      controller: accCardController,
                                      validationMsg:
                                          'Incorrect Account/Card No',
                                      keyboardType: TextInputType.number,
                                      maxLength: 18,
                                      secureText: false,
                                      fieldType: FieldType.accCardNo,
                                      validator: (input) {
                                        if (input!.isEmpty ||
                                            input.length < 8) {
                                          return 'Incorrect Account/Card No';
                                        } else {
                                          return null;
                                        }
                                      },
                                    ),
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
                                verifyUserInfo(context, ref);
                              }
                            },
                            text: S.of(context).verify,
                            color:  Theme.of(context)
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
            )),
      ),
    );
  }

  //Verify User Details
  Future<void> verifyUserInfo(BuildContext context, WidgetRef ref) async {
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

    final verifyResponse = await ref.read(forgetPasswordVerifyProvider(
            Tuple2(accCardController.text.trim(), userIdController.text))
        .future);

    if (verifyResponse.globalResponse!.isValid! &&
        verifyResponse.data != null) {
      Navigator.of(context).pushNamed('/ForgetPasswordVerifyMobileEmailScreen',
          arguments: verifyResponse.data);
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }
}
