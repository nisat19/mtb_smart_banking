import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/virtual_card/common_virtual_card.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/view_model/virtual_card_view_model.dart';

class VirtualCardPinChange extends ConsumerStatefulWidget {
  VirtualCardListRespData data;
  VirtualCardPinChange({super.key, required this.data});

  @override
  ConsumerState<VirtualCardPinChange> createState() =>
      _VirtualCardPinChangeState();
}

class _VirtualCardPinChangeState extends ConsumerState<VirtualCardPinChange>
    with OTPInputWidgetCallback {
  final newPinController = TextEditingController();
  final confirmPinController = TextEditingController();
  var _newPINVisible = true;
  var _confirmPINVisible = true;
  late OverlayEntry loader;
  final _formKey = GlobalKey<FormState>();
  var userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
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
            extendedAppbar(context, S.of(context).my_virtual_card, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8.0),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                singleVirtualCardItem(context, widget.data),
                                SizedBox(
                                  height: minHeight * 2,
                                ),
                                FormFieldStyle(
                                  controller: newPinController,
                                  label: S.of(context).new_pin,
                                  hint: "_ _ _ _",
                                  maxLength: 4,
                                  hasBottomBorder: true,
                                  textInputType: TextInputType.number,
                                  contentPadding: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  obcureText: _newPINVisible,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      // Based on passwordVisible state choose the icon
                                      _newPINVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                       color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                                    ),
                                    onPressed: () {
                                      // Update the state i.e. toogle the state of passwordVisible variable
                                      setState(() {
                                        _newPINVisible = !_newPINVisible;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(
                                  height: minHeight / 2,
                                ),
                                FormFieldStyle(
                                  controller: confirmPinController,
                                  label: S.of(context).confirm_pin,
                                  hint: "_ _ _ _",
                                  maxLength: 4,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  textInputType: TextInputType.number,
                                  validator: (input) {
                                    if (input!.isEmpty) {
                                      return S
                                          .of(context)
                                          .fieldShouldNotBeEmpty;
                                    } else if (input != newPinController.text) {
                                      return S
                                          .of(context)
                                          .confirm_pin_should_not_same;
                                    } else {
                                      return null;
                                    }
                                  },
                                  obcureText: _confirmPINVisible,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      // Based on passwordVisible state choose the icon
                                      _confirmPINVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary
                                    ),
                                    onPressed: () {
                                      // Update the state i.e. toogle the state of passwordVisible variable
                                      setState(() {
                                        _confirmPINVisible =
                                            !_confirmPINVisible;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(
                                  height: minHeight * 2,
                                ),
                                Text(
                                  S.of(context).virtual_pin_content,
                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                ),
                                SizedBox(
                                  height: minHeight,
                                ),
                              ],
                            ),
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
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        isDefault: false,
                      )),
                      Expanded(
                          child: CustomButton(
                        text: S.of(context).submit,
                        onPressed: () {
                          if (_formKey.currentState != null &&
                              _formKey.currentState!.validate())
                            submitForm(false);
                        },
                      )),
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

  Future<void> submitForm(bool isResend) async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: OTPPurposeTypeIdConstants.virtualCardPurpose,
            oTPType: await AppHelper.getEncypted("1"),
            oTPId: OTPPurposeTypeIdConstants.virtualCardOtpId.toString(),
            isOTPForCardMobile: false,
            isResent: isResend,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty
                ? userOtpRefCode
                : await ''.encrypted()))
        .future);
    AppHelper.hideLoader(loader);

    if (!isResend && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      ref.read(progressProvider.notifier).state = 0.0;
      ref.read(progressValueProvider.notifier).state = 120;
      AppHelper.of(context)
          .showOTPInputDialog(this, [], response.data!.oTPReferenceCode!);
    } else {
      if (response != null && response.globalResponse != null) {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      } else {
        showCustomSnackBar(context, S.of(context).failed_process);
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    CommonGlobalResponse response = await ref.read(pinSetVirtualCardProvider(
            VirtualCardPinReqData(
                details: VirtualCardPinReqDetails(
                    cardNum: await widget.data.cardNum!.encrypted(),
                    clientId: await widget.data.clientId!.encrypted(),
                    pin: await newPinController.text.trim().encrypted(),
                    rePin: await confirmPinController.text.trim().encrypted(),
                    customerCode: await widget.data.clientId!.encrypted()),
                otpInfo: OtpInfo(
                    oTPGenerationReferenceCode: refCode,
                    purpose: await OTPPurposeTypeIdConstants.virtualCardPurpose
                        .encrypted(),
                    userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: S.of(context).congratulation,
          message: S.of(context).virtual_card_pin_success,
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) {}
}
