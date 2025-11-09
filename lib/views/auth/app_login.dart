// ignore_for_file: use_build_context_synchronously
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_security_checker/flutter_security_checker.dart';
import 'package:mtb_smart_banking/main.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/auth/model/banner_model.dart';
import 'package:mtb_smart_banking/views/auth/model/biometric_login_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/auth/view_model/biometric_auth_notifier.dart';
import 'package:mtb_smart_banking/views/microsite/microsite_content.dart';
import 'package:mtb_smart_banking/views/microsite/microsite_dialog.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/my_qr/my_qr_generator.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

/*
 * Update by Arifur Rahaman > Biometric Login, PIN Login, Avatar
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

class AppLogin extends ConsumerStatefulWidget {
  const AppLogin({super.key});

  @override
  ConsumerState<AppLogin> createState() => _AppLoginState();
}

class _AppLoginState extends ConsumerState<AppLogin> {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  bool scrollTop = false;
  final userController = TextEditingController();
  final passController = TextEditingController();
  String appSignature = "";
  String deviceId = "";
  String deviceUniqueId = "";
  late Tuple2<String, String> appVersion;
  late SharedPreferences prefs;
  bool rememberState = true;
  var _passwordVisible = true;
  String userOtpRefCode = "";
  Props? props;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    getBasicInfo();
    initializeData();
    onCheckAnnomally();
  }

  Future<void> getBasicInfo() async {
    deviceId = await AppHelper.getDeviceIdentifier();

    prefs = await SharedPreferences.getInstance();

    userController.text = rememberState
        ? await prefs.getString(REMEMBER_USERNAME)?.decrypted() ?? ""
        : "";

    // String? storedUser = await AppHelper.getStoredUserId();
    // if (storedUser != null &&
    //     storedUser.isNotEmpty &&
    //     userController.text.isEmpty) {
    //   setState(() {
    //     userController.text = storedUser;
    //   });
    // }

    setState(() {
      rememberState = userController.text.isNotEmpty;
    });

    appVersion = await AppHelper.getAppVersionBuildNumber();

    if (Platform.isAndroid) {
      //get User Name from Pref
      String? storedUser = await AppHelper.getLoggedInUserName();
      if (storedUser != null && storedUser.isNotEmpty) {
        setState(() {
          userController.text = storedUser;
        });
      }

      //Get Device Id For Secure Biometric Login
      String? deviceIdFromOld = await AppHelper.getDeviceIdForBiometric();
      if (deviceIdFromOld != null && deviceIdFromOld.isNotEmpty) {
        deviceUniqueId = deviceIdFromOld;
      }
    }
  }

  void onCheckAnnomally() async {
    if (Platform.isAndroid) {
      // Check whether the device is rooted or jailBroken.
      // In Android Emulator or iOS Simulator it always returns true.
      final bool isRooted = await FlutterSecurityChecker.isRooted;

      // Check whether the device on which the app is installed is a physical device.
      // final bool isRealDevice = await FlutterSecurityChecker.isRealDevice;

      // Check that the app is installed through the correct content service (such as Google Play or Apple Store).
      // It is not an app installed through content service or always returns false in debugging mode.
      // final bool hasCorrectlyInstalled =
      //     await FlutterSecurityChecker.hasCorrectlyInstalled;

      // bool rootStatus = !isRooted && isRealDevice; // && hasCorrectlyInstalled;

      if (isRooted) {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => Padding(
                padding: MediaQuery.of(context).viewInsets,
                child: WillPopScope(
                  onWillPop: () {
                    return Future(() => false);
                  },
                  child: Scaffold(
                    backgroundColor: Colors.transparent,
                    body: Center(
                        child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          children: [
                            Text(
                              S.of(context).rooted_device_detected,
                              style: textSemiMediumBold.copyWith(
                                  color: Colors.red),
                              textAlign: TextAlign.center,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 16.0),
                              child: Align(
                                alignment: Alignment.center,
                                child: Image.asset(
                                  'assets/png/mtb_plc_logo.png',
                                  height: 48,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 16.0),
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    S.of(context).green_banking_msg,
                                    textAlign: TextAlign.center,
                                    style: textSmall.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  )),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            MiniButton(
                              text: S.of(context).close,
                              onPressed: () {
                                exit(0);
                              },
                            )
                          ],
                        ),
                      ),
                    )),
                  ),
                )));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    //Biometric Auth Provider
    final isBiometricEnabled = ref.watch(biometricAuthProvider);
    final bannerModelState = ref.watch(bannerModelStateProvider);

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
          body: SizedBox.expand(
            child: Stack(
              children: [
                // Watermark image at the bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: 1,
                    child: Image.asset(
                      'assets/png/login/login_bottom_shape.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                //main Content
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).padding.top,
                              ),
                              bannerItem(bannerModelState),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: appHeight / 2,
                                  ),
                                  Align(
                                      alignment: Alignment.center,
                                      child: SvgPicture.asset(Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.appLogo ??
                                          'assets/svg/mtb_logo.svg'))
                                ],
                              ),
                              //Input Form Field
                              Form(
                                key: _formKey,
                                onChanged: () => setState(() => _enableSubmit =
                                    userController.text.isNotEmpty &&
                                        passController.text.isNotEmpty),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    SizedBox(
                                      height: appHeight / 2,
                                    ),
                                    SizedBox(
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          GradientText(
                                            S.of(context).login_to,
                                            gradient: LinearGradient(
                                                colors: [
                                                  Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.neoBasePrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                  Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.neoBaseSecondary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter),
                                            style: textBodyBold.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                fontSize: 20),
                                          ),
                                          SizedBox(
                                            width: minHeight,
                                          ),
                                          Expanded(
                                            child: Divider(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              thickness: 1,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: minHeight,
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: minHeight / 2),
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion()
                                          .copyWith(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(12))),
                                      child: Column(
                                        children: [
                                          FormFieldStyle(
                                            controller: userController,
                                            label: S.of(context).user_id,
                                            hint: S.of(context).user_id,
                                            validator: (input) => input!.isEmpty
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                            // prefixIcon: Icon(
                                            //   FontAwesomeIcons.solidUser,
                                            //   size: 20,
                                            //   color: Theme.of(context)
                                            //           .extension<
                                            //               CustomThemes>()
                                            //           ?.textAccent ??
                                            //       Theme.of(context)
                                            //           .colorScheme
                                            //           .primary,
                                            // ),
                                          ),
                                          CustomDivider(
                                            dividerColor: Colors.grey,
                                            horizontalPadding: 0,
                                            verticalPadding: minHeight / 2,
                                          ),
                                          FormFieldStyle(
                                            controller: passController,
                                            label: S.of(context).password,
                                            hint: S.of(context).password,
                                            obcureText: _passwordVisible,
                                            validator: (input) {
                                              if (input!.isEmpty) {
                                                return S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty;
                                              } else if (input.length < 8) {
                                                return S
                                                    .of(context)
                                                    .password_rule_validation;
                                              } else {
                                                return null;
                                              }
                                            },
                                            // prefixIcon: Icon(
                                            //   FontAwesomeIcons.lock,
                                            //   size: 20,
                                            //   color: Theme.of(context)
                                            //           .extension<
                                            //               CustomThemes>()
                                            //           ?.textAccent ??
                                            //       Theme.of(context)
                                            //           .colorScheme
                                            //           .primary,
                                            // ),
                                            suffixIcon: TextButton(
                                              child: Text(
                                                _passwordVisible
                                                    ? "SHOW"
                                                    : "HIDE",
                                                style: textSmall.copyWith(
                                                  color: _passwordVisible
                                                      ? Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.dashboardIcon ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary
                                                      : Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textAccent ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .secondary,
                                                ),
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
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: CheckboxListTile(
                                title: Text(
                                  "Remember me",
                                  style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                                value: rememberState,
                                onChanged: (bool? value) {
                                  setState(() {
                                    rememberState = value!;
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                visualDensity: VisualDensity.compact,
                              ),
                            ),
                            Expanded(
                                child: Align(
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  selectForgetResetUserId(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Forgot ID or Password?',
                                    style: textSmallBold.copyWith(
                                        decoration: TextDecoration.underline,
                                        decorationColor: Colors.grey,
                                        decorationThickness: 2),
                                  ),
                                ),
                              ),
                            ))
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: MiniButton(
                                radius: 5,
                                onPressed: _enableSubmit
                                    ? () async {
                                        if (_formKey.currentState != null &&
                                            _formKey.currentState!.validate()) {
                                          submitForm(false);
                                        }
                                      }
                                    : null,
                                text: "Log In",
                                fontSize: 16,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  const Spacer(),
                                  InkWell(
                                    onTap: () async {
                                      if ((prefs.getString(SixDigitLoginPIN) ??
                                              "")
                                          .isNotEmpty) {
                                        if (prefs.getBool(
                                                SixDigitLoginPINEnabled) ??
                                            false) {
                                          Navigator.of(context)
                                              .pushNamed("/PinLoginView")
                                              .then((pin) {
                                            if (pin != null &&
                                                (pin as String).length == 6) {
                                              sixDigitPINLogin(pin);
                                            } else {
                                              showBiometricWarning(
                                                  context,
                                                  "Six Digit Login PIN",
                                                  "Invalid Login PIN");
                                            }
                                          });
                                        } else {
                                          showBiometricWarning(
                                              context,
                                              "Six Digit Login PIN",
                                              "Six Digit Login PIN is not enabled for this device,Please login and enable from profile");
                                        }
                                      } else {
                                        showBiometricWarning(
                                            context,
                                            "Six Digit Login PIN",
                                            "Six Digit Login PIN is not registered for this device,Please login and register from profile");
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(4.0),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1,
                                            color: Colors.grey.shade300),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: SizedBox(
                                        width: 40,
                                        height: 40,
                                        child: Icon(
                                          Icons.key,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      if (isBiometricEnabled) {
                                        bool authenticate = await ref
                                            .read(
                                                biometricAuthProvider.notifier)
                                            .authenticate();
                                        if (authenticate) {
                                          biometricLogin();
                                        } else {
                                          showBiometricWarning(
                                              context,
                                              "Biometric Failed",
                                              "Biometric Authorization Failed");
                                        }
                                      } else {
                                        showBiometricWarning(
                                            context,
                                            "Biometric Failed",
                                            "Your biometric login for this device is not enabled,Please login and enable from profile");
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(4.0),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1,
                                            color: Colors.grey.shade300),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: SvgPicture.asset(
                                        "assets/svg/${Platform.isAndroid ? 'ic_fingerprint' : 'ic_faceprint'}.svg",
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary,
                                        width: 40,
                                        height: 40,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: minHeight * 2,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  // Navigator.of(context).pushNamed(
                                  //     '/RegistrationMobileVerificationStepOne');
                                  showRegistrationMethodDialog(context);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  height: 48,
                                  margin: const EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.backgroundSecondaryColor ??
                                        Theme.of(context).colorScheme.primary,
                                    border: Border.all(
                                        width: 1,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.buttonDisable ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(12)),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Register to MTB Neo",
                                      style: textBodyBold.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  AppHelper.launchURL(
                                      "https://mtbekyc.mutualtrustbank.com/");
                                  // Navigator.of(context)
                                  //     .pushNamed('/PinLoginView');
                                  // Navigator.of(context).pushNamed('/MyQRCodeGenerator');
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  height: 48,
                                  margin: const EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.backgroundSecondaryColor ??
                                        Theme.of(context).colorScheme.primary,
                                    border: Border.all(
                                        width: 1,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.buttonDisable ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(12)),
                                  ),
                                  child: Center(
                                    child: Text("Open MTB Account",
                                        style: textBodyBold.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: minHeight * 3,
                        ),
                        Row(
                          children: [
                            loginButton(context, () {
                              Navigator.of(context)
                                  .pushNamed("/ExploreGuestView");
                            }, 'assets/svg/login/explore.svg',
                                'Explore MTB Neo'),
                            if (props != null &&
                                (props!.speakToAvatar ?? false))
                              loginButton(context, () async {
                                var audio = await Permission.microphone.status;
                                if (!audio.isGranted) {
                                  await Permission.microphone.request();
                                }

                                if (!audio.isGranted) {
                                  return;
                                } else {
                                  Navigator.of(context).pushNamed(
                                      "/MicrositeContent",
                                      arguments: Tuple3(
                                          MicroContentRespData(
                                              url: props!.avatarLink ??
                                                  "https://avatar.mutualtrustbank.com/",
                                              isTapToTalk: false),
                                          "Speak with Avatar",
                                          "Speak with Avatar"));
                                }
                              },
                                  props!.speakToMeIcon ??
                                      'assets/png/login/speak_to_me.png',
                                  'Speak to Me')
                          ],
                        ),
                        SizedBox(height: minHeight),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }

  Future<void> checkCameraPermission() async {
    var status = await Permission.camera.status;

    if (!status.isGranted) {
      await Permission.camera.request();
    }
  }

  //Select Forget User ID or Reset User ID
  Future<void> selectForgetResetUserId(context) async {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(bottomSheetCornerRadiusSize),
            topRight: Radius.circular(bottomSheetCornerRadiusSize),
          ),
        ),
        builder: (BuildContext bc) {
          return ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize)),
            child: Padding(
              padding: Platform.isAndroid
                  ? const EdgeInsets.only(bottom: 44)
                  : const EdgeInsets.only(bottom: 44),
              child: Container(
                // clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16))),
                child: Wrap(
                  children: <Widget>[
                    const BottomSheetTitle(
                      titleString: 'Select Service',
                    ),
                    ListTile(
                        leading: SvgPicture.asset(
                          "assets/svg/login/ic_user_id.svg",
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(
                          'Forgot User ID',
                          style: textTitleGray14.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()!
                                      .textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.of(context)
                              .pushNamed("/ForgetUserIdVerifyScreen");
                        }),
                    CustomDivider(
                      dividerColor: Colors.grey.shade300,
                      horizontalPadding: 16.0,
                    ),
                    ListTile(
                      leading: SvgPicture.asset(
                          "assets/svg/login/ic_password.svg",
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                      title: Text(
                        "Forgot Password",
                        style: textTitleGray14.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()!
                                    .textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context)
                            .pushNamed("/ForgetPasswordValidationScreen");
                      },
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  Expanded loginButton(
      BuildContext context, VoidCallback onTap, String icon, String text) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          height: 48,
          margin: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Theme.of(context)
                      .extension<CustomThemes>()
                      ?.dashboardIconBackgroundPrimary ??
                  Theme.of(context).colorScheme.primary,
              Theme.of(context)
                      .extension<CustomThemes>()
                      ?.dashboardIconBackgroundSecondary ??
                  Theme.of(context).colorScheme.primary
            ]),
            border: Border.all(
                width: 1,
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.buttonDisable ??
                    Theme.of(context).colorScheme.primary),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon.contains('http')
                  ? Image.network(icon, height: 28, width: 28)
                  : icon.contains(".svg")
                      ? SvgPicture.asset(icon, height: 28, width: 28)
                      : Image.asset(icon, height: 28, width: 28),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  text,
                  style: textBodyBold.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showBiometricWarning(
      BuildContext context, String title, String message) {
    showCupertinoDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) {
          return AlertDialog(
            backgroundColor:
                Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                    Colors.white,
            title: Text(
              title,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
            content: Text(
              message,
              style: textSmall.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
            actions: [
              TextButton(
                child: Text(
                  'OK',
                  style: textSmall.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              )
            ],
          );
        });
  }

  Widget bottomWidget(IconData? iconData,
      {String assetName = "", VoidCallback? callback}) {
    return InkWell(
      onTap: callback,
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.02),
          border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5)),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: iconData != null && assetName.isEmpty
            ? Icon(
                iconData,
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.primaryAltarColor ??
                    Theme.of(context).colorScheme.primary,
                size: 25,
              )
            : SvgPicture.asset(
                assetName,
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.primaryAltarColor ??
                    Theme.of(context).colorScheme.primary,
                height: 25,
              ),
      ),
    );
  }

  void goToSelfMode() {}

  @override
  void dispose() {
    // TODO: implement dispose
    userController.dispose();
    passController.dispose();
    super.dispose();
  }

  Future<void> submitForm(bool isResend) async {
    FocusScope.of(context).unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();

    if (connectionStatus) {
      AppHelper.showLoader(context, loader);
      if (Platform.isAndroid) {
        appSignature = await AppHelper.appsSignatureCode();
      }

      prefs.setString(
          REMEMBER_USERNAME, rememberState ? userController.text.trim() : "");

      ref.read(encryptedTokenStateProvider.notifier).state =
          prefs.getString(ENCRYPTED_TOKEN) != null &&
                  prefs.getString(ENCRYPTED_TOKEN)!.isNotEmpty
              ? await "0,${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                  .encrypted()
              : "";

      final dataSet = Tuple2(
          AppLoginData(
            handle: await userController.text.toLowerCase().trim().encrypted(),
            password: await passController.text.trim().encrypted(),
            appsVersion: await appVersion.item1.replaceAll('.', '').encrypted(),
            fcmId: await getFcmToken(),
            appActivationCode: await deviceId.encrypted(),
            oTPReferenceCode: null,
          ),
          prefs.getString(ENCRYPTED_TOKEN) ?? "");
      AppLoginRes response =
          await ref.read(applicationLoginProvider(dataSet).future);

      AppHelper.hideLoader(loader);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid! && response.data != null) {
          if (response.data!.oTPReferenceCode != null) {
            userOtpRefCode = response.data!.oTPReferenceCode!;
            if (!isResend && context.mounted) {
              ref.read(progressProvider.notifier).state = 0.0;
              ref.read(progressValueProvider.notifier).state = 120;
              List<NameValuePairModel> listItems = [];
              Navigator.of(context).pushNamed("/ActivationKey",
                  arguments: Tuple4(userOtpRefCode, listItems,
                      S.of(context).activate_account, dataSet));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  content: Text(S.of(context).otp_sent_to,
                      style: textBody.copyWith(color: Colors.white))));
            }
          } else {
            //User Status Log Check
            String userReadOnlyStatus =
                await response.data!.userReadOnly?.decrypted() ?? "0";
            String userEmailStatus =
                await response.data!.emailId?.decrypted() ?? "";

            prefs.setString(USER_READ_ONLY, userReadOnlyStatus);
            prefs.setString(USER_HAS_EMAIL, userEmailStatus);

            ref.read(sessionStateProvider.notifier).state =
                response.data!.sessionId!;
            ref.read(encryptedTokenStateProvider.notifier).state =
                await "${await response.data!.userId!.decrypted()},${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                    .encrypted();
            setUserPorfileData(response.data!);
          }
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.hideLoader(loader);

        AppHelper.showSnackbar(context, S.of(context).no_internet);
      }
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.showSnackbar(
          // ignore: use_build_context_synchronously
          context,
          S.of(context).no_internet);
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

  void setUserPorfileData(AppLoginResData data) {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    data.profileThumbnail = stringToBase64.decode(data.profileThumbnail!);
    data.profileImage = stringToBase64.decode(data.profileImage!);
    ref.read(userProfileResultState.notifier).update(data);
    ref.read(profilePhotoStateProvider.notifier).state = data.profileThumbnail!;
    Navigator.of(context).pushNamed('/DashboardView');
  }

  //Biometric Login by Arifur Rahaman on 1 oct, 2024
  Future<void> biometricLogin() async {
    FocusScope.of(context).unfocus();
    try {
      bool connectionStatus =
          await ConnectionStatusSingleton.getInstance().checkConnection();
      if (connectionStatus) {
        AppHelper.showLoader(context, loader);

        deviceUniqueId = deviceUniqueId.isEmpty
            ? await AppHelper.getDeviceIdentifier()
            : deviceUniqueId;
        ref
            .read(encryptedTokenStateProvider.notifier)
            .state = prefs.getString(ENCRYPTED_TOKEN) != null &&
                prefs.getString(ENCRYPTED_TOKEN)!.isNotEmpty
            ? await "0,${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                .encrypted()
            : "";
        AppLoginRes response = await ref.read(applicationBiometricLoginProvider(
                BiometricLoginRequestData(
                    bioDeviceId: await deviceUniqueId.encrypted(),
                    appsVersion:
                        await appVersion.item1.replaceAll('.', '').encrypted(),
                    fcmId: await getFcmToken()
                    // appActivationCode: await deviceId.encrypted(),
                    ))
            .future);

        AppHelper.hideLoader(loader);

        if (response.globalResponse!.isValid!) {
          //User Status Log Check
          String userReadOnlyStatus =
              await response.data!.userReadOnly?.decrypted() ?? "0";
          String userEmailStatus =
              await response.data!.emailId?.decrypted() ?? "";

          prefs.setString(USER_READ_ONLY, userReadOnlyStatus);
          prefs.setString(USER_HAS_EMAIL, userEmailStatus);

          ref.read(encryptedTokenStateProvider.notifier).state =
              await "${await response.data!.userId!.decrypted()},${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                  .encrypted();
          ref.read(sessionStateProvider.notifier).state =
              response.data!.sessionId!;
          setUserPorfileData(response.data!);
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.showSnackbar(context, S.of(context).no_internet);
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  //Six Digit PIN Login by Arifur Rahaman on 17 Mar, 2025
  Future<void> sixDigitPINLogin(String pin) async {
    FocusScope.of(context).unfocus();
    try {
      bool connectionStatus =
          await ConnectionStatusSingleton.getInstance().checkConnection();
      if (connectionStatus) {
        AppHelper.showLoader(context, loader);

        deviceUniqueId = deviceUniqueId.isEmpty
            ? await AppHelper.getDeviceIdentifier()
            : deviceUniqueId;
        ref
            .read(encryptedTokenStateProvider.notifier)
            .state = prefs.getString(ENCRYPTED_TOKEN) != null &&
                prefs.getString(ENCRYPTED_TOKEN)!.isNotEmpty
            ? await "0,${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                .encrypted()
            : "";
        AppLoginRes response = await ref.read(applicationSixDigitLoginProvider(
                SixDigitLoginData(
                    password: await pin.encrypted(),
                    appsVersion:
                        await appVersion.item1.replaceAll('.', '').encrypted(),
                    fcmId: await getFcmToken(),
                    pinDeviceId:
                        await prefs.getString(SixDigitLoginPIN)!.encrypted()
                    // appActivationCode: await deviceId.encrypted(),
                    ))
            .future);

        AppHelper.hideLoader(loader);

        if (response.globalResponse!.isValid!) {
          //User Status Log Check
          String userReadOnlyStatus =
              await response.data!.userReadOnly?.decrypted() ?? "0";
          String userEmailStatus =
              await response.data!.emailId?.decrypted() ?? "";

          prefs.setString(USER_READ_ONLY, userReadOnlyStatus);
          prefs.setString(USER_HAS_EMAIL, userEmailStatus);

          ref.read(encryptedTokenStateProvider.notifier).state =
              await "${await response.data!.userId!.decrypted()},${await prefs.getString(ENCRYPTED_TOKEN)!.decrypted()}"
                  .encrypted();
          ref.read(sessionStateProvider.notifier).state =
              response.data!.sessionId!;
          setUserPorfileData(response.data!);
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.showSnackbar(context, S.of(context).no_internet);
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  Future<void> initializeData() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);
      BannerModelResp response = await ref.read(bannerProvider.future);
      AppHelper.hideLoader(loader);

      if (response.globalResponse!.isValid! && response.data != null) {
        if (response.data!.banner != null &&
            response.data!.banner!.isNotEmpty) {
          ref.read(bannerModelStateProvider.notifier).state =
              response.data!.banner!;
        }
        if (response.data!.props != null &&
            response.data!.props!.speakToAvatar != null) {
          setState(() {
            props = response.data!.props;
          });
        }

        if (response.data!.promo != null &&
            (response.data!.promo!.image ?? "").isNotEmpty) {
          String storedData = (prefs.getString(SHOW_PROMO) ?? "");
          if (storedData.isEmpty ||
              storedData != response.data!.promo!.version) {
            prefs.setString(SHOW_PROMO, (response.data!.promo!.version ?? ""));
            showPromoDialog(context, response.data!.promo!.image!);
          }
        } else if (response.data!.splash != null &&
            (response.data!.splash!.link ?? "").isNotEmpty) {
          String splashData = (prefs.getString(SPLASH_PROMO) ?? "");
          if (splashData.isEmpty ||
              splashData != response.data!.splash!.version) {
            prefs.setString(
                SPLASH_PROMO, (response.data!.splash!.version ?? ""));
            showSplashDialog(context, response.data!.splash!);
          }
        }
      }
    }
  }

  Widget bannerItem(List<BannerModelRespBanner>? bannerModelState) {
    if (bannerModelState == null || bannerModelState.isEmpty) {
      return Container();
    }

    List<Widget> data = [];
    for (int i = 0; i < bannerModelState.length; i++) {
      data.add(bannerChild(bannerModelState[i]));
    }

    return Padding(
      padding: EdgeInsets.only(top: minHeight),
      child: Column(
        children: data,
      ),
    );
  }

  Widget bannerChild(BannerModelRespBanner data) {
    if (data.columns == null || data.columns!.isEmpty) {
      return Container();
    }

    List<Widget> widgets = [];
    for (int i = 0; i < data.columns!.length; i++) {
      widgets.add(Expanded(
          flex: data.columns![i].colspan!,
          child: bannerChildView(data.columns![i])));
    }
    return Container(
      padding: EdgeInsets.only(
          left: double.parse(data.padding?.left ?? "0"),
          right: double.parse(data.padding?.right ?? "0"),
          top: double.parse(data.padding?.top ?? "0"),
          bottom: double.parse(data.padding?.bottom ?? "0")),
      decoration: BoxDecoration(
        color: HexColor.fromHex(data.background ?? "#FFFFFF"),
        borderRadius:
            BorderRadius.all(Radius.circular(double.parse(data.radius ?? "0"))),
        border: Border.all(
          color: HexColor.fromHex(data.border ?? "#FFFFFF"),
          width: double.parse(data.borderSize ?? "0"),
        ),
      ),
      child: Row(
        children: widgets,
      ),
    );
  }

  Widget bannerChildView(BannerModelRespColumns data) {
    if (data.childs == null || data.childs!.isEmpty) {
      return Container();
    }
    List<Widget> widgets = [];
    for (int i = 0; i < data.childs!.length; i++) {
      widgets.add(bannerChildViewDetail(data.childs![i]));
    }
    return Container(
      padding: EdgeInsets.only(
          left: double.parse(data.padding?.left ?? "0"),
          right: double.parse(data.padding?.right ?? "0"),
          top: double.parse(data.padding?.top ?? "0"),
          bottom: double.parse(data.padding?.bottom ?? "0")),
      decoration: BoxDecoration(
        color: HexColor.fromHex(data.background ?? "#FFFFFF"),
        borderRadius:
            BorderRadius.all(Radius.circular(double.parse(data.radius ?? "0"))),
        border: Border.all(
          color: HexColor.fromHex(data.border ?? "#FFFFFF"),
          width: double.parse(data.borderSize ?? "0"),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: widgets,
      ),
    );
  }

  Widget bannerChildViewDetail(BannerModelRespChilds column) {
    switch (column.type) {
      case "Image":
        List<String> size = column.size!.split('x');
        double height = size.isNotEmpty ? double.parse(size[0]) : 100;
        double width = size.length > 1 ? double.parse(size[1]) : 100;
        return Padding(
          padding: EdgeInsets.only(
              left: double.parse(column.padding?.left ?? "0"),
              right: double.parse(column.padding?.right ?? "0"),
              top: double.parse(column.padding?.top ?? "0"),
              bottom: double.parse(column.padding?.bottom ?? "0")),
          child: Align(
            alignment: column.position == "Left"
                ? Alignment.centerLeft
                : column.position == "Right"
                    ? Alignment.centerRight
                    : Alignment.center,
            child: InkWell(
              onTap: column.link != null && column.link!.isNotEmpty
                  ? () {
                      Navigator.of(context).pushNamed("/MicrositeContent",
                          arguments: Tuple3(
                              MicroContentRespData(url: column.link!),
                              "Browse",
                              "Browse"));
                    }
                  : null,
              child: Container(
                decoration: BoxDecoration(
                  color: HexColor.fromHex(column.background ?? "#FFFFFF"),
                  border: Border.all(
                    color: HexColor.fromHex(column.border ?? "#FFFFFF"),
                  ),
                ),
                child: Image.network(
                  column.content!,
                  width: height,
                  height: width,
                ),
              ),
            ),
          ),
        );
      case "Text":
        return Padding(
          padding: EdgeInsets.only(
              left: double.parse(column.padding?.left ?? "0"),
              right: double.parse(column.padding?.right ?? "0"),
              top: double.parse(column.padding?.top ?? "0"),
              bottom: double.parse(column.padding?.bottom ?? "0")),
          child: Align(
            alignment: column.position == "Left"
                ? Alignment.centerLeft
                : column.position == "Right"
                    ? Alignment.centerRight
                    : Alignment.center,
            child: InkWell(
              onTap: ((column.link != null && column.link!.isNotEmpty
                  ? () {
                      Navigator.of(context).pushNamed("/MicrositeContent",
                          arguments: Tuple3(
                              MicroContentRespData(url: column.link!),
                              column.content!,
                              column.content!));
                    }
                  : null)),
              child: Container(
                decoration: BoxDecoration(
                  color: HexColor.fromHex(column.background ?? "#FFFFFF"),
                  border: Border.all(
                    color: HexColor.fromHex(column.border ?? "#FFFFFF"),
                  ),
                ),
                child: Text(column.content!,
                    style: textBody.copyWith(
                      fontSize: double.parse(column.size!),
                      fontWeight: column.style! == "Bold"
                          ? FontWeight.bold
                          : column.style! == "Italic"
                              ? FontWeight.w100
                              : FontWeight.normal,
                      color: HexColor.fromHex(column.foreground ?? "#000000"),
                    )),
              ),
            ),
          ),
        );
      default:
        return Container();
    }
  }

  void showPromoDialog(BuildContext context, String s) {
    showDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Center(
                child: Stack(
              children: [
                Card(
                  margin: const EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: FadeInImage.assetNetwork(
                        placeholder: 'assets/gif/spinner.gif',
                        placeholderFit: BoxFit.scaleDown,
                        image: s,
                        fit: BoxFit.cover,
                        imageErrorBuilder: (context, error, stackTrace) => Icon(
                              Icons.image_not_supported,
                              size: 40,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary,
                            )),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.red.shade300,
                          borderRadius: BorderRadius.circular(20)),
                      child: Icon(
                        Icons.close,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary,
                        size: 25,
                      ),
                    ),
                  ),
                )
              ],
            ))));
  }

  void showSplashDialog(BuildContext context, Splash data) {
    showDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) => Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(
                  child: SizedBox(
                width: MediaQuery.of(context).size.width *
                    (data.width != null ? double.parse(data.width!) : 0.8),
                height: MediaQuery.of(context).size.height *
                    (data.height != null ? double.parse(data.height!) : 0.6),
                child: Card(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor ??
                      Colors.white,
                  margin: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: MicrositeDialog(
                            args: Tuple3(data.link ?? "", "Splash", "Splash")),
                      ),
                      InkWell(
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Close',
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                      )
                    ],
                  ),
                ),
              )),
            ));
  }

  showRegistrationMethodDialog(BuildContext context) => showDialog(
      context: context,
      builder: (BuildContext mContext) =>
          AlertDialog(title: Text("Choose Registration Method"), actions: [
            TextButton(
              style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                      Theme.of(context).colorScheme.primary),
                  shape: WidgetStateProperty.all(RoundedRectangleBorder(
                      side: BorderSide(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context)
                                .colorScheme
                                .primary, // your color here
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(5)))),
              onPressed: () async {
                Navigator.of(context).popAndPushNamed('/RegisterWithAcc');
              },
              child: Text(
                "With A/C Number",
                style: textBody.copyWith(color: Colors.white),
              ),
            ),
            TextButton(
                style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                        Theme.of(context).colorScheme.primary),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder(
                        side: BorderSide(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context)
                                  .colorScheme
                                  .primary, // your color here
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(5)))),
                onPressed: () async {
                  Navigator.of(context).popAndPushNamed('/RegisterWithCard');
                },
                child: Text("With Card",
                    style: textBody.copyWith(color: Colors.white)))
          ]));
}
