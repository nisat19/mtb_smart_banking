// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'dart:io';

import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/constant.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_request.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_response.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/response/stepper_one.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SignIn extends ConsumerStatefulWidget {
  const SignIn({super.key});

  @override
  ConsumerState<SignIn> createState() => _SignInState();
}

class _SignInState extends ConsumerState<SignIn>
    implements OTPInputWidgetCallback {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  bool scrollTop = false;
  String appSignature = "";

  final mobController = TextEditingController();
  final nidController = TextEditingController();
  final emailController = TextEditingController();
  String userOtpRefCode = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initDataSet();
    });
    super.initState();
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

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
          extendBodyBehindAppBar: false,
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          // bottomNavigationBar: BottomAppBar(
          //     elevation: 0,
          //     color: Colors.transparent,
          //     child: ),
          body: Column(
            children: [
              extendedAppbar(context, S.of(context).title, false),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage('assets/shape.jpg'),
                        fit: BoxFit.fill,
                      )),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 16.0),
                        child: SizedBox(
                          width: SizeConfig.screenWidth,
                          child: Column(
                            children: [
                              // S.of(context).accOpenSystem
                              Text(ref.read(productState).title!,
                                  style:
                                      textLarge.copyWith(color: Colors.white)),
                              if (ref.read(subProductIdState) > 0)
                                Column(
                                  children: [
                                    Text(S.of(context).accOpenSystemDetail,
                                        style: textMedium.copyWith(
                                            color: Colors.white)),
                                    Text(
                                        ref
                                            .read(subProductState)
                                            .name!, // S.of(context).mtb_simple_account
                                        style: textMedium.copyWith(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Form(
                        key: _formKey,
                        onChanged: () => setState(() => _enableSubmit =
                            _formKey.currentState != null &&
                                _formKey.currentState!.validate()),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                              S
                                                  .of(context)
                                                  .borrower_contact_info,
                                              style: textSemiLarge),
                                          SizedBox(
                                            height: minHeight * 2,
                                          ),
                                          FormFieldStyle(
                                            controller: mobController,
                                            inputFormatters: [
                                              maskFormate,
                                              LengthLimitingTextInputFormatter(
                                                  19),
                                            ],
                                            label: S.of(context).mobileNumber,
                                            hint: "+880 ___ ___ __ __",
                                            textInputType: TextInputType.number,
                                            hasBottomBorder: true,
                                            contentPadding: 0,
                                            validator: (input) => input!.isEmpty
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : input.length < 19
                                                    ? S
                                                        .of(context)
                                                        .invalidNumber
                                                    : null,
                                          ),
                                          SizedBox(
                                            height: minHeight / 2,
                                          ),
                                          Wrap(
                                            children: [
                                              FormFieldStyle(
                                                controller: nidController,
                                                label: S.of(context).nation_id,
                                                hasBottomBorder: true,
                                                contentPadding: 0,
                                                hint: "___ ___ ____",
                                                validator: (input) {
                                                  if (input!.isEmpty) {
                                                    return S
                                                        .of(context)
                                                        .fieldShouldNotBeEmpty;
                                                  } else if (input.length <
                                                      10) {
                                                    return S
                                                        .of(context)
                                                        .invalidNID;
                                                  } else if (input.length >
                                                      17) {
                                                    return S
                                                        .of(context)
                                                        .invalidNID;
                                                  } else if (input.isNotEmpty &&
                                                      !input.contains(RegExp(
                                                          r'^[0-9]+$'))) {
                                                    return S
                                                        .of(context)
                                                        .invalidNID;
                                                  } else {
                                                    return null;
                                                  }
                                                },
                                                textInputType:
                                                    TextInputType.number,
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
                                            controller: emailController,
                                            label: S.of(context).email,
                                            hint: "example@mail.com",
                                            hasBottomBorder: true,
                                            contentPadding: 0,
                                            validator: (input) =>
                                                input!.isNotEmpty &&
                                                        !input.isValidEmail()
                                                    ? S.of(context).invalidEmail
                                                    : null,
                                            textInputType:
                                                TextInputType.emailAddress,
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
                                            submitForm(false);
                                          }
                                        : null,
                                    text: S.of(context).verify,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    mobController.dispose();
    nidController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> submitForm(bool isResend) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      ref.read(encryptedTokenStateProvider.notifier).state =
          await '0,${ref.read(deviceIDStateProvider)},${ref.read(agentInfoDataState).agentID}'
              .encrypted();

      OTPResponse response = await ref.read(otpProvider(OTPData(
              nid: nidController.text,
              mobile: mobController.text.split(" ")[1].replaceAll("-", ""),
              purpose: "Day Light Loan",
              otpID: "129",
              email: emailController.text,
              onboardType: ref.read(productState).type,
              productId: ref.read(productState).id,
              subProductId: '${ref.read(subProductIdState)}',
              appSignature: appSignature))
          .future);

      AppHelper.hideLoader(loader);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid! &&
            response.data!.oTPReferenceCode != null) {
          String oTPReferenceCode =
              await AppHelper.getDecrypted(response.data!.oTPReferenceCode!);
          userOtpRefCode = oTPReferenceCode;
          ref.read(maxAllocatedScore.notifier).state = response.data!.score!;

          // AppHelper.of(context).showOTPBottomModal(this);
          if (!isResend && context.mounted) {
            ref.read(progressProvider.notifier).state = 0.0;
            ref.read(progressValueProvider.notifier).state = 120;
            AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                behavior: SnackBarBehavior.floating,
                content: Text(S.of(context).otp_sent_to,
                    style: textBody.copyWith(color: Colors.white))));
          }
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            content: Text('Unable to process data. Please try again',
                style: textBody.copyWith(
                    color: Colors.white))));
      }
    } else {
      AppHelper.showSnackbar(context, S.of(context).no_internet);
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    StepperOneResponse response = await ref.read(verifyOTPProvider(
            VerifyCustomerOTPData(
                mobile:
                    mobController.text.trim().split(" ")[1].replaceAll("-", ""),
                nid: nidController.text.trim(),
                email: emailController.text.trim(),
                onboardType: ref.read(productState).type,
                productId: ref.read(productState).id,
                subProductId: '${ref.read(subProductIdState)}',
                oTPServiceVerification: OTPServiceVerification(
                    oTPGenerationReferenceCode: userOtpRefCode,
                    purpose: "Day Light Loan",
                    userOTPValue: value)))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid! &&
        response.data != null &&
        response.data!.sid != null) {
      ref.read(sessionStateProvider.notifier).state =
          await response.data!.sid!.encrypted();
      // log('1 >>> ${response.data!.trackerID ?? 0},${ref.read(deviceIDStateProvider)},${ref.read(agentInfoDataState).agentID}');
      ref.read(encryptedTokenStateProvider.notifier).state =
          await '${response.data!.trackerID ?? 0},${ref.read(deviceIDStateProvider)},${ref.read(agentInfoDataState).agentID}'
              .encrypted();

      PersonDetailsModel model = ref.read(personalInfoDataState);
      model.document = response.data!.document;
      ref.read(personalInfoDataState.notifier).state = model;

      if (response.data!.nid != null) {
        ref.read(nidValueState.notifier).state = response.data!.nid!;
      }
      if (response.data!.dob != null) {
        ref.read(dobValueState.notifier).state = response.data!.dob!;
      }

      if (response.data!.document != null) {
        ref.read(hideNidEditButton.notifier).state =
            response.data!.document!.isNotEmpty;
      }

      if (ref.read(productTypeState) == ProductType.LOAN) {
        Navigator.of(context).popAndPushNamed('/LoanAgreement');
      } else {
        Navigator.of(context).popAndPushNamed('/NIDCapture');
      }
    } else if (response.globalResponse!.isValid! &&
        response.info != null &&
        response.info!.personDetailsModel != null) {
      ref.read(finalMsgStateProvider.notifier).state = response.info!;
      ref.read(sessionStateProvider.notifier).state =
          await response.info!.sid!.encrypted();
      log('1 >>> ${response.info!.trackerId ?? 0},${ref.read(deviceIDStateProvider)},${ref.read(agentInfoDataState).agentID}');
      ref.read(encryptedTokenStateProvider.notifier).state =
          await '${response.info!.trackerId ?? 0},${ref.read(deviceIDStateProvider)},${ref.read(agentInfoDataState).agentID}'
              .encrypted();

      Navigator.of(context).pushNamed('/CompleteKYC');
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void onCancelOTP() {
    Navigator.of(context).pop();
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  void initDataSet() {
    ref.read(nidValueState.notifier).state = "";
    ref.read(dobValueState.notifier).state = "";
  }
}
