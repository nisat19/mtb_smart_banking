import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class BinimoyAddBeneficiary extends ConsumerStatefulWidget {
  const BinimoyAddBeneficiary({super.key});

  @override
  ConsumerState<BinimoyAddBeneficiary> createState() =>
      _BinimoyAddBeneficiaryState();
}

class _BinimoyAddBeneficiaryState extends ConsumerState<BinimoyAddBeneficiary>
    with OTPInputWidgetCallback {
  final nickNameController = TextEditingController();
  final vidController = TextEditingController();
  final aliasController = TextEditingController();
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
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
            extendedAppbar(
                context, S.of(context).add_binimoy_beneficiary, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: nickNameController,
                                  label: S.of(context).set_nickname,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  hint: "",
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: vidController,
                                  label: S.of(context).binimoy_vid_number,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  hint: "example@binimoy",
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: aliasController,
                                  label: S.of(context).alias_name,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  hint: "example@binimoy",
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: emailController,
                                  label: S
                                      .of(context)
                                      .beneficiary_email_optional_field,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  hint: "",
                                  maxLines: 0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                            text: S.of(context).cancel,
                            isDefault: false,
                            onPressed: () {
                              Navigator.of(context).pop();
                            }),
                      ),
                      Expanded(
                        child: CustomButton(
                            text: S.of(context).submit,
                            onPressed: () {
                              if (_formKey.currentState != null &&
                                  _formKey.currentState!.validate()) {
                                submitForm();
                              }
                            }),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  submitForm({isResent = false}) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
              purpose:
                  await OTPPurposeTypeIdConstants.idtpAddOtpPurpose.encrypted(),
              oTPType: await '1'.encrypted(),
              oTPId: await OTPPurposeTypeIdConstants.idtpOtpId
                  .toString()
                  .encrypted(),
              isOTPForCardMobile: false,
              isResent: isResent,
              appsReferenceCode: await AppHelper.appsReferenceCode(),
              oTPReferenceCode: userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
              preTxn: null))
          .future);
      AppHelper.hideLoader(loader);

      if (!isResent && response!.globalResponse!.isValid!) {
        userOtpRefCode = response.data?.oTPReferenceCode ?? '';
        if (context.mounted) {
          ref.read(progressProvider.notifier).state = 0.0;
          ref.read(progressValueProvider.notifier).state = 120;
          AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode);
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.handleExecutionFailed(context, response!.globalResponse);
      }
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {}

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(isResent: true);
  }
}
