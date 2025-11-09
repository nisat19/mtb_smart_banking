import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/main.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterValidateOtp extends ConsumerStatefulWidget {
  // otpRefCode, transferData, otpSentToMessage, reqData
  SelfRegVerifyMobileRequestData args;
  RegisterValidateOtp({super.key, required this.args});

  @override
  ConsumerState<RegisterValidateOtp> createState() =>
      _RegisterValidateOtpState();
}

class _RegisterValidateOtpState extends ConsumerState<RegisterValidateOtp>
    with OTPInputWidgetCallback {
  late OverlayEntry loader;
  late SharedPreferences prefs;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      getBasicInfo();
    });
    super.initState();
  }

  Future<void> getBasicInfo() async {
    prefs = await SharedPreferences.getInstance();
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
            extendedAppbar(context, S.of(context).one_time_password, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: OTPInputWidget(
                  callback: this,
                  transferData: [],
                  title: S.current.one_time_password,
                  otpReferenceCode: widget.args.otpRefNum ?? "",
                  notice: S.of(context).do_not_have_the_activation,
                  needPop: false,
                  submitText: S.of(context).activate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      CommonGlobalResponse response = await ref
          .read(validateSMSEmailOTPProvider(SelfRegVerifyMobileRequestData(
        selfRegistrationReferenceNo: widget.args.selfRegistrationReferenceNo,
        otpRefNum: widget.args.otpRefNum,
        otpValue: value,
      )).future);
      AppHelper.hideLoader(loader);
      if (response.globalResponse!.isValid!) {
        Navigator.of(context).popAndPushNamed('/RegisterSetUserInfo',
            arguments: widget.args.selfRegistrationReferenceNo);
      } else {
        if (mounted) {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      }
    }
  }

  //Get Firebase Token
  Future<String> getFcmToken() async {
    try {
      String? token = await messaging.getToken();
      return token ?? '';
    } catch (e) {
      print("Firebase Error: $e");
      return '';
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm();
  }

  Future<void> submitForm() async {
    FocusScope.of(context).unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();

    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      SendOtpBySmsEmailResp response = await ref.read(sendOtpBySmsEmailProvider(
              SelfRegVerifyMobileRequestData(
                  selfRegistrationReferenceNo:
                      widget.args.selfRegistrationReferenceNo,
                  otpRefNum: widget.args.otpRefNum))
          .future);

      AppHelper.hideLoader(loader);
      if (response.globalResponse!.isValid! && response.data != null) {
        showCustomSnackBar(context, response.globalResponse!.message ?? "");
        widget.args.otpRefNum = response.data!.otpRefNum ?? "";
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

  void setUserPorfileData(AppLoginResData data) {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    data.profileThumbnail = stringToBase64.decode(data.profileThumbnail!);
    data.profileImage = stringToBase64.decode(data.profileImage!);
    ref.read(userProfileResultState.notifier).update(data);
    ref.read(profilePhotoStateProvider.notifier).state = data.profileThumbnail!;
    Navigator.of(context).pushNamed('/DashboardView');
  }
}
