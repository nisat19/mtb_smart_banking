import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/main.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

class ActivationKey extends ConsumerStatefulWidget {
  // otpRefCode, transferData, otpSentToMessage, reqData
  Tuple4<String, List<NameValuePairModel>, String?,
      Tuple2<AppLoginData, String>> args;
  ActivationKey({super.key, required this.args});

  @override
  ConsumerState<ActivationKey> createState() => _ActivationKeyState();
}

class _ActivationKeyState extends ConsumerState<ActivationKey>
    with OTPInputWidgetCallback {
  late OverlayEntry loader;
  late SharedPreferences prefs;
  String userOtpRefCode = "";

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
    userOtpRefCode = await widget.args.item1.encrypted();
    print("OTP Ref Code: $userOtpRefCode");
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
            extendedAppbar(context, S.of(context).login_detail, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: OTPInputWidget(
                  callback: this,
                  transferData: widget.args.item2,
                  title: widget.args.item3,
                  otpReferenceCode: userOtpRefCode,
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

      AppLoginRes response = await ref.read(appDeviceAddProvider(
              AppDeviceAddReqData(
                  handle: widget.args.item4.item1.handle,
                  password: widget.args.item4.item1.password,
                  appsVersion: widget.args.item4.item1.appsVersion,
                  appActivationCode: value,
                  fcmId: await getFcmToken(),
                  oTPReferenceCode: userOtpRefCode))
          .future);
      AppHelper.hideLoader(loader);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid! && response.data != null) {
          //User Status Log Check
          String userReadOnlyStatus =
              await response.data!.userReadOnly?.decrypted() ?? "0";
          String userEmailStatus =
              await response.data!.emailId?.decrypted() ?? "";

          prefs.setString(USER_READ_ONLY, userReadOnlyStatus);
          prefs.setString(USER_HAS_EMAIL, userEmailStatus);
          // prefs.setString(
          //     REMEMBER_USERNAME, widget.args.item4.item1.handle ?? "");

          ref.read(sessionStateProvider.notifier).state =
              response.data!.sessionId!;

          prefs.setString(
              ENCRYPTED_TOKEN,
              await '${await response.data!.appsActivationId!.decrypted()},${await response.data!.appsActivationCode!.decrypted()}'
                  .encrypted());

          ref.read(encryptedTokenStateProvider.notifier).state =
              await '${await response.data!.userId!.decrypted()},${await response.data!.appsActivationId!.decrypted()},${await response.data!.appsActivationCode!.decrypted()}'
                  .encrypted();

          setUserPorfileData(response.data!);
        } else {
          if (mounted) {
            AppHelper.handleExecutionFailed(context, response.globalResponse);
          }
        }
      } else {
        AppHelper.hideLoader(loader);
        AppHelper.handleExecutionFailed(context, response.globalResponse);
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
      Tuple2<AppLoginData, String> reqData = widget.args.item4;
      reqData.item1.oTPReferenceCode = userOtpRefCode;

      AppLoginRes response =
          await ref.read(applicationLoginProvider(reqData).future);

      AppHelper.hideLoader(loader);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid! && response.data != null) {
          ref.read(progressProvider.notifier).state = 0.0;
          ref.read(progressValueProvider.notifier).state = 120;
          userOtpRefCode = response.data!.oTPReferenceCode ?? "";
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        } else {
          AppHelper.showSnackbar(context, S.of(context).failed_load_info);
        }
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
