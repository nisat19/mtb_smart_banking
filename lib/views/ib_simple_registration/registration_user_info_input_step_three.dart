import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_name_complete_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class RegistrationUserInfoInputStepThree extends ConsumerStatefulWidget {
  final SelfRegistrationInfo registrationInfo;
  const RegistrationUserInfoInputStepThree(
      {super.key, required this.registrationInfo});

  @override
  ConsumerState<RegistrationUserInfoInputStepThree> createState() =>
      _RegistrationUserInfoInputStepThree();
}

class _RegistrationUserInfoInputStepThree
    extends ConsumerState<RegistrationUserInfoInputStepThree> {
  final passwordFieldVisibility = StateProvider((ref) => false);
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool passwordVisible = false;
  bool confirmPasswordVisible = false;
  bool userIdVerified = false;
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;

  @override
  Widget build(BuildContext context) {
    final isPasswordFieldVisibile = ref.watch(passwordFieldVisibility);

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
            extendedAppbar(context, S.of(context).user_id_assword, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(8.0),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key: _formKey,
                          onChanged: () => setState(() => _enableSubmit =
                              _formKey.currentState != null &&
                                  _formKey.currentState!.validate()),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title
                              Center(
                                child: Text(
                                  "Please enter your preferred User ID & Password",
                                  style: textMedium.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                              SizedBox(
                                height: minHeight * 2,
                              ),

                              FormFieldStyle(
                                hasBottomBorder: true,
                                controller: userNameController,
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.primaryAltarColor ??
                                      Theme.of(context).colorScheme.primary,
                                ),
                                suffixIcon: Icon(
                                  isPasswordFieldVisibile ? Icons.check : null,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.primaryAltarColor ??
                                      Theme.of(context).colorScheme.primary,
                                ),
                                //suffixIcon: Icon(Icons.check, color: Colors.green),
                                hint: 'User ID',
                                label: 'User ID',
                                validator: (input) => input!.isEmpty
                                    ? S.of(context).fieldShouldNotBeEmpty
                                    : null,
                              ),
                              SizedBox(
                                height: minHeight,
                              ),

                              // Password Text Field
                              Visibility(
                                visible: isPasswordFieldVisibile,
                                child: FormFieldStyle(
                                  controller: passwordController,
                                  obcureText: !passwordVisible,
                                  label: 'Password',
                                  hint: 'Password',
                                  hasBottomBorder: true,
                                  prefixIcon: Icon(
                                    Icons.vpn_key,
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.primaryAltarColor ??
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                        passwordVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    onPressed: () {
                                      setState(() {
                                        passwordVisible = !passwordVisible;
                                      });
                                    },
                                  ),
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              Visibility(
                                visible: isPasswordFieldVisibile,
                                child: SizedBox(
                                  height: minHeight,
                                ),
                              ),

                              // Confirm Password Text Field
                              Visibility(
                                visible: isPasswordFieldVisibile,
                                child: FormFieldStyle(
                                  controller: confirmPasswordController,
                                  obcureText: !confirmPasswordVisible,
                                  hint: 'Confirm Password',
                                  hasBottomBorder: true,
                                  prefixIcon: Icon(
                                    Icons.vpn_key,
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.primaryAltarColor ??
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                        confirmPasswordVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    onPressed: () {
                                      setState(() {
                                        confirmPasswordVisible =
                                            !confirmPasswordVisible;
                                      });
                                    },
                                  ),
                                  label: 'Confirm Password',
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Text(
                                "Note",
                                style: textMedium.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                              // Notes Section
                              Text(
                                "• User ID must not contain space\n"
                                "• User ID is subject to availability\n"
                                "• Password must contain at least 8 characters including number, upper, lower & special character (?.!,@,\$,%,^,&,*,-)",
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  CustomButton(
                    onPressed: _enableSubmit
                        ? () async {
                            if (isPasswordFieldVisibile == false) {
                              if (userNameController.text.trim() == '') {
                                showCustomSnackBar(context, 'User ID required',
                                    isError: true);
                                return;
                              }
                              if (userNameController.text
                                  .trim()
                                  .contains(' ')) {
                                showCustomSnackBar(
                                    context, 'User ID contains space',
                                    isError: true);
                                return;
                              }
                              verifyUserName(context);
                            } else {
                              if (passwordController.text.trim().isEmpty) {
                                showCustomSnackBar(
                                    context, S.of(context).invalid_password,
                                    isError: true);
                                return;
                              }
                              if (confirmPasswordController.text
                                  .trim()
                                  .isEmpty) {
                                showCustomSnackBar(context,
                                    S.of(context).confirm_invalid_password,
                                    isError: true);
                                return;
                              }
                              if (passwordController.text.trim() !=
                                  confirmPasswordController.text.trim()) {
                                showCustomSnackBar(
                                    context, 'Password mismatched',
                                    isError: true);
                                return;
                              }
                              selfRegistrationByMobile(context);
                            }
                          }
                        : null,
                    text: isPasswordFieldVisibile
                        ? S.of(context).submit
                        : S.of(context).verify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Verify User Details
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
        userName: userNameController.text,
        selfRegistrationReferenceNo:
            widget.registrationInfo.selfRegistrationReferenceNo);
    final verifyResponse =
        await ref.read(validateUsernameProvider(data).future);

    if (verifyResponse.globalResponse!.isValid!) {
      ref.read(passwordFieldVisibility.notifier).state = true;

      setState(() {
        _enableSubmit = false;
      });
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }

  Future<void> selfRegistrationByMobile(BuildContext context) async {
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

    UserProvidedData userdata = UserProvidedData(
        userName: await userNameController.text.encrypted(),
        userPassword: await passwordController.text.encrypted(),
        userPasswordReType: await confirmPasswordController.text.encrypted(),
        userMobileNo: await widget.registrationInfo.mobileNumber!.encrypted(),
        accountNumber: await widget.registrationInfo.accountNumber!.encrypted(),
        registrationBy:
            await widget.registrationInfo.registrationBy!.encrypted(),
        selfRegistrationReferenceNo: await widget
            .registrationInfo.selfRegistrationReferenceNo
            .encrypted(),
        operatingSystem: await widget.registrationInfo.os.encrypted(),
        browser: await widget.registrationInfo.browser.encrypted());

    final verifyResponse =
        await ref.read(registrationByMobileProvider(userdata).future);

    if (verifyResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Your registration is successful',
          message:
              'Currently, your Internet Banking account is in read-only mode.\n\nTo enable transaction mode, use Card PIN for verification. You can also enable transaction mode by calling Contact Center at 16219.',
          buttonType: ButtonType.login);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);

      //Navigator.of(context).pushNamed('/SimpleRegistrationSuccessfulPage');
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, verifyResponse.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }
}
