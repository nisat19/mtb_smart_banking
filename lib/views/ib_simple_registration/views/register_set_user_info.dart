import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_name_complete_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class RegisterSetUserInfo extends ConsumerStatefulWidget {
  String selfRegistrationReferenceNo;
  RegisterSetUserInfo({super.key, required this.selfRegistrationReferenceNo});

  @override
  ConsumerState<RegisterSetUserInfo> createState() =>
      _RegisterSetUserInfoState();
}

class _RegisterSetUserInfoState extends ConsumerState<RegisterSetUserInfo> {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  var _passwordVisible = true;
  var _confirmPasswordVisible = true;
  var _validateUser = false;

  final userController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final userData = ref.watch(selfRegVerifyDataState);

    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(context, "Set Customer Information", false),
          Expanded(
              child: Form(
            key: _formKey,
            onChanged: () => setState(() => _enableSubmit =
                userController.text.isNotEmpty &&
                    passController.text.isNotEmpty &&
                    confirmPassController.text.isNotEmpty &&
                    _validateUser),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.current.user_account_information,
                          style: textMedium.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        customerInfo(
                            context, S.current.name, userData.cbsCustomerName ?? ""),
                        customerInfo(
                            context,  S.current.email, userData.userEmail ?? ""),
                        customerInfo(
                            context,  S.current.mobileNumber, userData.userPhone ?? ""),
                        SizedBox(
                          height: minHeight,
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(vertical: minHeight / 2),
                          decoration: CustomStyle.of(context)
                              .getCBoxdecortion()
                              .copyWith(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(12))),
                          child: Column(
                            children: [
                              FormFieldStyle(
                                  controller: userController,
                                  label: S.of(context).user_id,
                                  hint: S.of(context).user_id,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  suffixIcon: _validateUser
                                      ? Icon(
                                          FontAwesomeIcons.check,
                                          size: 18,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.dashboardIcon ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                        )
                                      : TextButton(
                                          onPressed: () {
                                            verifyUserName(context);
                                          },
                                          child: Text('CHECK',
                                              style: textSmall.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.dashboardIcon ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .secondary)),
                                        )),
                              SizedBox(
                                height: minHeight / 2,
                              ),
                              FormFieldStyle(
                                controller: passController,
                                label: S.of(context).password,
                                hint: S.of(context).password,
                                obcureText: _passwordVisible,
                                validator: (input) {
                                  if (input!.isEmpty) {
                                    return S.of(context).fieldShouldNotBeEmpty;
                                  } else if (input.length < 8) {
                                    return S
                                        .of(context)
                                        .password_rule_validation;
                                  } else {
                                    return null;
                                  }
                                },
                                suffixIcon: TextButton(
                                  child: Text(
                                    _passwordVisible ? "SHOW" : "HIDE",
                                    style: textSmall.copyWith(
                                      color: _passwordVisible
                                          ? Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.dashboardIcon ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                          : Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textAccent ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                    ),
                                  ),
                                  onPressed: () {
                                    // Update the state i.e. toogle the state of passwordVisible variable
                                    setState(() {
                                      _passwordVisible = !_passwordVisible;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(
                                height: minHeight / 2,
                              ),
                              FormFieldStyle(
                                controller: confirmPassController,
                                label: S.of(context).confirm_new_password,
                                hint: "___ ___ ____",
                                validator: (input) {
                                  if (input!.isEmpty) {
                                    return S.of(context).fieldShouldNotBeEmpty;
                                  } else if (input.length < 8) {
                                    return S
                                        .of(context)
                                        .password_rule_validation;
                                  } else if (input != passController.text) {
                                    return S.of(context).confirm_pass_not_match;
                                  } else {
                                    return null;
                                  }
                                },
                                obcureText: _confirmPasswordVisible,
                                suffixIcon: TextButton(
                                  child: Text(
                                    _confirmPasswordVisible ? "SHOW" : "HIDE",
                                    style: textSmall.copyWith(
                                      color: _confirmPasswordVisible
                                          ? Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.dashboardIcon ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                          : Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textAccent ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                    ),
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                CustomButton(
                  text: S.of(context).submit,
                  onPressed: _enableSubmit
                      ? () async {
                          if (_formKey.currentState != null &&
                              _formKey.currentState!.validate()) {
                            submitForm();
                          }
                        }
                      : null,
                )
              ],
            ),
          ))
        ],
      ),
    );
  }

  Widget customerInfo(BuildContext context, String title, String value) {
    return value.isNotEmpty
        ? Row(
            children: [
              Expanded(
                flex: 1,
                child: Text(
                  title,
                  style: textSmall.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  value,
                  style: textSmall.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          )
        : Container();
  }

  Future<void> submitForm() async {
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

    RegistrationByAccountV2Data data = RegistrationByAccountV2Data(
        userName: await userController.text.encrypted(),
        selfRegistrationReferenceNo:
            await widget.selfRegistrationReferenceNo.encrypted(),
        userPassword: await passController.text.encrypted(),
        userPasswordReType: await confirmPassController.text.encrypted(),
        registrationBy: await 'Account'.encrypted());
    final verifyResponse =
        await ref.read(registrationByAccountV2Provider(data).future);

    AppHelper.hideLoader(loader);
    if (verifyResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Congratulations!\nRegistration Successful',
          message: verifyResponse.globalResponse!.executionMessage ?? '',
          buttonType: ButtonType.login);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }
  }

  Future<void> verifyUserName(BuildContext context) async {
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

    UserData data = UserData(
        userName: userController.text,
        selfRegistrationReferenceNo: widget.selfRegistrationReferenceNo);
    final verifyResponse =
        await ref.read(validateUsernameProvider(data).future);

    AppHelper.hideLoader(loader);
    if (verifyResponse.globalResponse!.isValid!) {
      setState(() {
        _validateUser = true;
      });
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }
  }
}
