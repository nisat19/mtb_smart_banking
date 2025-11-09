import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_enable_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_register_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/auth/view_model/biometric_auth_notifier.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/viewmodels/profile_setting_viewmodel.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_provider.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

//Updated by Arifur Rahaman on 12 Nov 2024

class ProfileSetting extends ConsumerStatefulWidget {
  const ProfileSetting({super.key});

  @override
  ConsumerState<ProfileSetting> createState() => _ProfileSettingState();
}

class _ProfileSettingState extends ConsumerState<ProfileSetting>
    with WidgetsBindingObserver
    implements OTPInputWidgetCallback {
  late OverlayEntry loader;
  final appVersionBuildNumber =
      StateProvider<Tuple2<String, String>>((ref) => const Tuple2('', ''));
  late SharedPreferences prefs;
  var userSixDigitLoginPin = "";

  List<String> palletList = [
    'assets/svg/pallet/dark.svg',
    'assets/svg/pallet/neo.svg',
    'assets/svg/pallet/bloom.svg',
    'assets/svg/pallet/azure.svg',
    'assets/svg/pallet/devine.svg',
  ];

  List<String> palletListName = ['Dark', 'Oasis', 'Bloom', 'Azure', 'Divine'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      getAppVersion();
    });

    initializeData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Force provider to refresh or check state when returning
      String imgData = ref.read(profilePhotoStateProvider);
      ref.invalidate(profilePhotoStateProvider);
      ref.read(profilePhotoStateProvider.notifier).state = imgData;
      // Or try this
      //ref.refresh(profilePhotoStateProvider);
    }
  }

  Future<void> initializeData() async {
    try {
      prefs = await SharedPreferences.getInstance();
    } catch (e) {
      print("Shared Pref: $e");
    }
  }

  Future<void> getAppVersion() async {
    ref.read(appVersionBuildNumber.notifier).state =
        await AppHelper.getAppVersionBuildNumber();
  }

  @override
  Widget build(BuildContext context) {
    final appVersion = ref.watch(appVersionBuildNumber);
    final userProfileProvider = ref.watch(userProfileResultState);
    final biometricStatus = ref.watch(biometricAuthProvider);
    final profilePhotoProvider = ref.watch(profilePhotoStateProvider);
    final selectedTheme = ref.watch(selectedThemeIndex);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(10.0),
                    bottomLeft: Radius.circular(10.0)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Theme.of(context)
                            .extension<CustomThemes>()
                            ?.headerPrimary ??
                        Theme.of(context).colorScheme.primary,
                    Theme.of(context)
                            .extension<CustomThemes>()
                            ?.headerSecondary ??
                        Theme.of(context).colorScheme.primary,
                  ],
                )),
            height: 220,
            width: MediaQuery.of(context).size.width,
            child: Stack(
              children: [
                ClipRRect(
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(10.0),
                        bottomLeft: Radius.circular(10.0)),
                    child: Image.asset(
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.headerBgAsset ??
                          "assets/png/mtb_theme_logo_primary.png",
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.fill,
                    )),
                Align(
                  alignment: Alignment.center,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed("/DashboardSearch");
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  FontAwesomeIcons.search,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.headerText ??
                                      Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            InkWell(
                              onTap: () async {
                                await logout(context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  FontAwesomeIcons.arrowRightToBracket,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.headerText ??
                                      Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).pushNamed(
                                      "/ProfilePhoto",
                                      arguments:
                                          userProfileProvider.profileImage);
                                  //     .then((dynamic base64ProfileImage) {
                                  // setState(() {});
                                  // showDialog(
                                  //     context: context,
                                  //     builder: (context) => Padding(
                                  //           padding: MediaQuery.of(context).viewInsets,
                                  //           child: Center(
                                  //             child: Wrap(
                                  //               children: [
                                  //                 Padding(
                                  //                   padding:
                                  //                       MediaQuery.of(context).viewInsets,
                                  //                   child: Container(
                                  //                     color: Colors.white,
                                  //                     child: Column(
                                  //                       children: [
                                  //                         SizedBox(
                                  //                           height: minHeight,
                                  //                         ),
                                  //                         Text(
                                  //                           S
                                  //                               .of(context)
                                  //                               .photo_upload_success,
                                  //                           style: textSemiLarge,
                                  //                         ),
                                  //                         SizedBox(
                                  //                           height: minHeight,
                                  //                         ),
                                  //                         MiniButton(
                                  //                             onPressed: () {
                                  //                               Navigator.of(context)
                                  //                                   .pop();
                                  //                             },
                                  //                             text: S.of(context).ok),
                                  //                       ],
                                  //                     ),
                                  //                   ),
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //           ),
                                  //         ));
                                  // });
                                },
                                child: Stack(
                                  alignment: AlignmentDirectional.bottomEnd,
                                  children: [
                                    AppHelper.of(context).getProfilePicture(
                                        profilePhotoProvider, 5,
                                        borderColor: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.headerText ??
                                            Colors.white),
                                    Icon(
                                      FontAwesomeIcons.camera,
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.headerText ??
                                          Colors.white,
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Text(
                                      userProfileProvider.custName ?? "",
                                      style: textLarge.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.headerText ??
                                            Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(
                  height: minHeight,
                ),
                widgetTitleBold(context, "Settings"),
                settingItem(
                    context,
                    FontAwesomeIcons.fingerprint,
                    "Biometric ID",
                    "- Singly device is enabled for biometric.",
                    biometricStatus || userProfileProvider.userBiometric == '1',
                    () async {
                  bool authenticate = await ref
                      .read(biometricAuthProvider.notifier)
                      .authenticate();
                  if (authenticate) {
                    updateBiometricLoginStatus(ref.read(biometricAuthProvider));
                  }
                }),
                settingItem(
                    context,
                    FontAwesomeIcons.key,
                    "6 Digit Login PIN",
                    "- PIN is valid for this device",
                    (prefs.getString(SixDigitLoginPIN) ?? "").isEmpty
                        ? true
                        : prefs.getBool(SixDigitLoginPINEnabled) ?? false,
                    customTitle:
                        (prefs.getString(SixDigitLoginPIN) ?? "").isEmpty
                            ? "Register"
                            : prefs.getBool(SixDigitLoginPINEnabled) ?? false
                                ? "Enabled"
                                : "Disabled", () {
                  if ((prefs.getString(SixDigitLoginPIN) ?? "").isEmpty) {
                    Navigator.of(context)
                        .pushNamed("/PinLoginView")
                        .then((sixDigitPin) {
                      userSixDigitLoginPin = sixDigitPin as String;
                      generateOtpForSixDigitPin();
                    });
                  } else {
                    Navigator.of(context)
                        .pushNamed("/PinLoginView")
                        .then((sixDigitPin) {
                      registerSixDigitLoginPinStatusChange(
                          prefs.getBool(SixDigitLoginPINEnabled) ?? false,
                          sixDigitPin as String);
                    });
                  }
                }, showLine: true),
                settingItem(
                    context,
                    FontAwesomeIcons.basketShopping,
                    "Net Banking Profile",
                    "- Enable / disable status for net banking only",
                    userProfileProvider.ecommerceProfile != null &&
                        userProfileProvider.ecommerceProfile!.ecommerceEnable!
                                .toUpperCase() ==
                            "YES", () {
                  Navigator.of(context)
                      .pushNamed("/EnableUserAccountsEcommerceStatusScreen",
                          arguments:
                              userProfileProvider.ecommerceProfile != null &&
                                  userProfileProvider
                                          .ecommerceProfile!.ecommerceEnable!
                                          .toUpperCase() ==
                                      "YES")
                      .then((_) {
                    setState(() {});
                  });
                }),
                settingItem(
                    context,
                    FontAwesomeIcons.userCheck,
                    "User Profile Status",
                    "- Currently in ${userProfileProvider.userReadOnly == '0' ? 'Transaction' : 'Read-Only'} Mode",
                    userProfileProvider.userReadOnly == '0',
                    customTitle: userProfileProvider.userReadOnly == '0'
                        ? 'Transaction'
                        : 'Read-Only', () {
                  Navigator.of(context)
                      .pushNamed("/SwitchProfileMode",
                          arguments: !(userProfileProvider.userReadOnly == '0'))
                      .then((_) {
                    setState(() {});
                  });
                }),
                settingItem(
                    context,
                    FontAwesomeIcons.at,
                    "Email Verification Status",
                    "- Email address ${userProfileProvider.emailId!.isNotEmpty ? 'verified' : 'not verified'}",
                    userProfileProvider.emailId!.isNotEmpty,
                    customTitle: userProfileProvider.emailId!.isNotEmpty
                        ? "Verified"
                        : "Not verified",
                    userProfileProvider.emailId!.isNotEmpty
                        ? null
                        : () {
                            Navigator.of(context)
                                .pushNamed("/UpdateProfileEmail");
                          }),
                settingItem(context, FontAwesomeIcons.key, "Change Password",
                    null, null, () {
                  Navigator.of(context).pushNamed("/ChangePasswordScreen");
                }, showLine: false),
                SizedBox(
                  height: minHeight,
                ),
                widgetTitleBold(context, "Theme"),
                Wrap(
                  children: getThemeItems(selectedTheme),
                ),
                SizedBox(
                  height: minHeight,
                ),
                Text(
                  "Version: ${appVersion.item1}",
                  style: textBodyBold,
                ),
                Text(
                  "©Copyright, Mutual Trust Bank PLC",
                  style: textSmall.copyWith(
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
        ],
      ),
    );
  }

  Future<void> logout(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          title: Text(
            'Are you sure?',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          content: Text(
            'Would you like to logout?',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                S.of(context).no,
                style: textBody.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            TextButton(
              child: Text(
                S.of(context).yes,
                style: textBody.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
              onPressed: () async {
                AppHelper.showLoader(context, loader);
                await ref.read(signOutProvider.future);
                AppHelper.hideLoader(loader);
                AppHelper.of(context).sesstionExpired(ref);
              },
            )
          ]),
    );
  }
/*
 * Created on Mon Sep 30 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Update User Biometric Login Status
 * Bug fixed by: Nadia Akbar Tumpa
 */

  Future<void> updateBiometricLoginStatus(bool isBiometricEnable) async {
    FocusScope.of(context).unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      String? deviceId =
          await ref.read(biometricAuthProvider.notifier).getDeviceId();
      if (deviceId == null) {
        AppHelper.showSnackbar(context, S.of(context).download_invoice);
      }

      AppHelper.showLoader(context, loader);

      final response = await ref.read(
          biometricStatusProvide(Tuple2(deviceId!, !isBiometricEnable)).future);

      AppHelper.hideLoader(loader);
      String msg = await response.globalResponse!.executionMessage!.decrypted();
      print("Msg: $msg");
      AppHelper.showSnackbar(context, msg);

      if (response.globalResponse!.isValid!) {
        ref
            .read(biometricAuthProvider.notifier)
            .setBiometricBiometricStatus(!isBiometricEnable);

        AppLoginResData data = ref.read(userProfileResultState);
        data.userBiometric = msg.contains("deactivated") ? "0" : "1";
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }

      setState(() {});
    }
  }

  List<Widget> getThemeItems(int selectedTheme) {
    List<Widget> themeItems = [];
    for (int index = 0; index < palletList.length; index++) {
      themeItems.add(GestureDetector(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedTheme == index
                            ? Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primary ??
                                Colors.white
                            : Colors.transparent,
                        width: 2,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      palletList[index],
                      width: 50,
                      height: 50,
                    ),
                  ),
                  if (selectedTheme == index)
                    const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 32,
                    ),
                ],
              ),
              Text(
                palletListName[index],
                style: textSmall.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
        ),
        onTap: () {
          prefs.setInt("THEME_INDEX", index);
          ref.read(selectedThemeIndex.notifier).state = index;
          ref.read(themeProvider.notifier).setTheme(getThemeType(index));
          // themeNotifer.setTheme(getThemeType(index));
        },
      ));
    }
    return themeItems;
  }

  //Six Digit Login Pin region Begun here
  //Generate OTP for Activate Six Digit Login PIN
  var userOtpRefCode = "";
  var appSignature = '';
  Future<void> generateOtpForSixDigitPin() async {
    if (Platform.isAndroid) {
      appSignature = await AppHelper.appsSignatureCode();
    }
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
      purpose: await OTPPurposeTypeIdConstants.sixDigitLoginPinOtpPurpose
          .encrypted(),
      oTPType: await AppHelper.getEncypted("1"),
      oTPId: await OTPPurposeTypeIdConstants.sixDigitLoginPinOtpID
          .toString()
          .encrypted(),
      isOTPForCardMobile: false,
      isResent: false,
      appsReferenceCode: await appSignature.encrypted(),
      oTPReferenceCode: await "".encrypted(),
    );
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data!.oTPReferenceCode ?? "";

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: "Six Digit Login PIN",
              value: "Activate Six Digit Login PIN"),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    registerSixDigitLoginPin(value);
  }

  @override
  void resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    SendOTPRes? response = await ref
        .read(transferOTPProvider(ref.read(otpDataStateProvider)).future);
    AppHelper.hideLoader(loader);

    if (context.mounted) {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  //Final Call for Register Six Digit Login Pin
  Future<void> registerSixDigitLoginPin(String userOtp) async {
    FocusScope.of(context).unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      final response = await ref.read(registerSixDigitLoginPinProvider(
              SixDigitLoginPinRegisterRequestData(
                  deviceUniqueId: await userSixDigitLoginPin.encrypted(),
                  oTPServiceVerification: OTPServiceVerification(
                      oTPGenerationReferenceCode: userOtpRefCode,
                      purpose: await OTPPurposeTypeIdConstants
                          .sixDigitLoginPinOtpPurpose
                          .encrypted(),
                      userOTPValue: await userOtp.encrypted())))
          .future);

      AppHelper.hideLoader(loader);
      String msg = await response.globalResponse!.executionMessage!.decrypted();
      print("Msg: $msg");
      AppHelper.showSnackbar(context, msg);

      if (response.globalResponse!.isValid! && response.data != null) {
        prefs.setString(SixDigitLoginPIN, response.data!.loginDeviceId ?? "");
        prefs.setBool(SixDigitLoginPINEnabled, true);
      }

      if (response.globalResponse!.isValid!) {
        setState(() {});
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

  //Six Digit Login PIN Status change
  Future<void> registerSixDigitLoginPinStatusChange(
      bool isEnable, String pin) async {
    FocusScope.of(context).unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      final response = await ref.read(registerSixDigitPinChangeProvider(
              SixDigitLoginPinEnableRequestData(
                  deviceUniqueId: await pin.encrypted(), enable: !isEnable))
          .future);

      AppHelper.hideLoader(loader);
      AppHelper.handleExecutionFailed(context, response.globalResponse);
      if (response.globalResponse!.isValid!) {
        setState(() {
          prefs.setBool(SixDigitLoginPINEnabled, !isEnable);
        });
      }
    }
  }
}
