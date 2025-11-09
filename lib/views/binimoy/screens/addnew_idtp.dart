import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class AddnewIdtp extends ConsumerStatefulWidget {
  const AddnewIdtp({super.key});

  @override
  ConsumerState<AddnewIdtp> createState() => _AddnewIdtpState();
}

class _AddnewIdtpState extends ConsumerState<AddnewIdtp>
    with
        AccountSelectionCallback,
        BinimoyRegistrationCallBack,
        OTPInputWidgetCallback {
  final binimoyVIDController = TextEditingController();
  final binimoyMobileController = TextEditingController();
  final aliasController = TextEditingController();
  String sourceAccCardNo = '';
  String idptRegValue = '';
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
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Wrap(
                children: [
                  Text(
                    S.of(context).please_enter_your_idtp_id,
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FormFieldStyle(
                      controller: binimoyVIDController,
                      textInputType: TextInputType.multiline,
                      label: S.of(context).binimoy_vid,
                      hasBottomBorder: true,
                      contentPadding: 0,
                      hint: "",
                      maxLines: 0,
                      validator: (input) => input!.isEmpty
                          ? S.of(context).fieldShouldNotBeEmpty
                          : null,
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FormFieldStyle(
                      controller: binimoyMobileController,
                      textInputType: TextInputType.multiline,
                      label: S.of(context).binimoy_mobile,
                      hasBottomBorder: true,
                      contentPadding: 0,
                      hint: "",
                      maxLines: 0,
                      validator: (input) => input!.isEmpty
                          ? S.of(context).fieldShouldNotBeEmpty
                          : null,
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  SourceAccountSelectionWidget(
                    accountSelectionCallback: this,
                    sourceOrDestination: SourceOrDestination.source,
                    title: S.of(context).select_default_account,
                    showBalance: false,
                    index: 0,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FormFieldStyle(
                      controller: aliasController,
                      textInputType: TextInputType.multiline,
                      label: S.of(context).set_alias_for_this_account,
                      hasBottomBorder: true,
                      contentPadding: 0,
                      hint: "",
                      maxLines: 0,
                      validator: (input) => input!.isEmpty
                          ? S.of(context).fieldShouldNotBeEmpty
                          : null,
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  MiniButton(
                    text: S.of(context).add_id,
                    onPressed: () {
                      if (_formKey.currentState != null &&
                          _formKey.currentState!.validate()) {
                        submitForm();
                      }
                    },
                  ),
                  SizedBox(
                    height: minHeight * 3,
                  ),
                  Text(
                    S
                        .of(context)
                        .if_your_dont_have_your_idtp_id_you_can_register_here,
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  MiniButton(
                    text: S.of(context).new_registation,
                    onPressed: () {
                      Navigator.of(context)
                          .popAndPushNamed("/BinimoyRegistration");
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    sourceAccCardNo = selectedAccdNumber;
  }

  Future<void> submitForm() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      if (sourceAccCardNo.isEmpty) {
        showCustomSnackBar(context, S.of(context).select_account, //DPS FDR
            isWarning: true);
        return;
      }
      determinePosition().then((value) {
        getBinimoyWebSDKResource(
            context,
            loader,
            ref,
            binimoyVIDController.text,
            binimoyMobileController.text,
            value.latitude.toStringAsFixed(6),
            value.longitude.toStringAsFixed(6),
            "",
            "",
            "1",
            this,
            needPop: false);
      }).catchError((error) {
        showDialog(
            context: context,
            builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Text(
                                error,
                                style: textSemiMediumBold.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Row(
                              children: [
                                const Spacer(),
                                Expanded(
                                  flex: 3,
                                  child: MiniButton(
                                    text: S.of(context).close,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                                const Spacer(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
      });
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void setRegistrationValue(String value, String senderVid, bool isSuccess) {
    idptRegValue = value;
    if (isSuccess) {
      registerDevice(value);
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }

  Future<void> registerDevice(String value, {isResent = false}) async {
    AppHelper.showLoader(context, loader);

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
            oTPReferenceCode: userOtpRefCode.isNotEmpty
                ? userOtpRefCode
                : await ''.encrypted(),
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
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String value, String refCode) {
    submitOtp(value, refCode);
  }

  @override
  void resendOtp(ResendCallback callback) {
    registerDevice(idptRegValue, isResent: true);
  }

  Future<void> submitOtp(String value, String refCode) async {
    AppHelper.hideKeyboard(context);
    AppHelper.showLoader(context, loader);

    String accountNumber = '';
    if (binimoyVIDController.text.trim().contains("@binimoy")) {
      accountNumber = binimoyVIDController.text.trim();
    } else {
      accountNumber = "${binimoyVIDController.text.trim()}@binimoy";
    }

    AddExitingBinimoyReq model = AddExitingBinimoyReq(
      data: AddExitingBinimoyReqData(
          accountNo: await sourceAccCardNo.encrypted(),
          mobileNo: await binimoyMobileController.text.encrypted(),
          virtualId: await accountNumber.encrypted(),
          deviceSignature: idptRegValue,
          alias: await aliasController.text.encrypted(),
          oTPServiceVerification: OTPServiceVerification(
              oTPGenerationReferenceCode: refCode,
              purpose:
                  await OTPPurposeTypeIdConstants.idtpAddOtpPurpose.encrypted(),
              userOTPValue: await value.encrypted())),
    );

    AddExitingIDTPRespModel response =
        await ref.read(binimoyBinimoyExistingProvider(model).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid!) {
      Navigator.of(context).popAndPushNamed("/BinimoyMenu",
          arguments: Tuple3(accountNumber, binimoyMobileController.text, "1"));
    } else {
      Navigator.of(context).pop();
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }
}
