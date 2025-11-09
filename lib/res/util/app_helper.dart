import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/ChequeBookConfirmationDialog.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_recharge_confirmation.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/operator_connection_type_selection.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/operator_selection.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp/otp_bottom_sheet.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tuple/tuple.dart';
import '../widget/common_widget.dart';

/*
 * Created on Sun Jan 11 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

class AppHelper {
  late BuildContext context;
  late DateTime currentBackPressTime;
  static const platform = MethodChannel('smartbanking.mtb.com/data');
  static late bool isAndroid15;

  //Check is Android Version 15
  static Future<void> handleAndroid15UI() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    int androidVersion = androidInfo.version.sdkInt;
    isAndroid15 = androidVersion >= 34;
  }

  // ignore: no_leading_underscores_for_local_identifiers
  AppHelper.of(BuildContext _context) {
    context = _context;
  }

  static Future<GlobalRequest> getGlobalRequestModel(
      Ref ref, String data) async {
    if (GlobalConfiguration().getValue("IS_NATIVE")) {
      try {
        final String result =
            await platform.invokeMethod('getGlobalRequest', {'data': data});
        return GlobalRequest.fromJson(json.decode(result));
      } catch (e) {
        CommonGlobalRequest commonGlobalRequest =
            await AppHelper.getCommonGlobalRequest(ref);
        return commonGlobalRequest.globalRequest;
      }
    } else {
      CommonGlobalRequest commonGlobalRequest =
          await AppHelper.getCommonGlobalRequest(ref);
      return commonGlobalRequest.globalRequest;
    }
  }

  static Future<String> getSecureAndroidID(String data) async {
    final String result =
        await platform.invokeMethod('getSecureAndroidID', {'data': data});
    return result;
  }

  static Future<String?> getStoredUserId() async {
    final String result =
        await platform.invokeMethod('getStoredUserId', {'data': ''});
    return result;
  }

  static Future<String> getUserName(String data) async {
    final String result =
        await platform.invokeMethod('getUserName', {'data': data});
    return result;
  }

  static Future<String> getLocalIpAddress(String data) async {
    final String result =
        await platform.invokeMethod('getLocalIpAddress', {'data': data});
    return result;
  }

  static Future<String> getUserImage(String data) async {
    final String result =
        await platform.invokeMethod('getUserImageLarge', {'data': data});
    return result;
  }

  static Future<bool> getUserReadOnly(String data) async {
    final bool result =
        await platform.invokeMethod('getUserReadOnly', {'data': data});
    return result;
  }

  static Future<bool> getHasUserEmail(String data) async {
    final bool result =
        await platform.invokeMethod('getHasUserEmail', {'data': data});
    return result;
  }

  static Future<String> getUniqueDeviceID(String data) async {
    final String result =
        await platform.invokeMethod('getUniqueDeviceID', {'data': data});
    return result;
  }

  static Future<bool> isBiometricEnabled(String data) async {
    final bool result =
        await platform.invokeMethod('isBiometricEnabled', {'data': data});
    return result;
  }

  static Future<String> setNativeBiometric(String data) async {
    final String result =
        await platform.invokeMethod('setBiometricSetting', {'data': data});
    return result;
  }

  static Future<bool> showBiometricPrompt(String data) async {
    final bool result =
        await platform.invokeMethod('showBiometricPrompt', {'data': data});
    return result;
  }

  static Future<String> getEncypted(String data) async {
    final String result =
        await platform.invokeMethod('getEncrypted', {'data': data});
    return result;
  }

  static Future<String> getDecrypted(String data) async {
    final String result =
        await platform.invokeMethod('getDecrypted', {'data': data});
    return result;
  }

//This Logic Added by Arifur Rahaman on 26th Jan 2024
  static Future<String?> getLoggedInUserName() async {
    try {
      final String? username =
          await platform.invokeMethod('getLoggedInUserName', {'data': ''});

      return username;
    } catch (e) {
      return null;
    }
  }

  //This Logic Added by Arifur Rahaman on 26th Jan 2024
  static Future<String?> getDeviceIdForBiometric() async {
    try {
      final String? deviceId =
          await platform.invokeMethod('getDeviceIdBiometric', {'data': ''});

      return deviceId;
    } catch (e) {
      return null;
    }
  }

  static Future<String> getActivationKey() async {
    final String result = await platform.invokeMethod('getDeviceActivationKey');
    return result;
  }

  static Future<String> appsReferenceCode() async {
    String result = '';
    if (Platform.isAndroid) {
      String signature = await AppHelper.appsSignatureCode();

      result = signature;
    }

    return result;
  }

  static Future<String> appsSignatureCode() async {
    final String result =
        await platform.invokeMethod('appSignature', {'data': ''});
    return result;
  }

  static launchURL(String url) async {
    // final Uri url = Uri.parse(_url);
    await AppHelper.platform.invokeMethod('launchUrl', {'data': url});
  }

  Future<String> getResizedImage(String data) async {
    // final String result =
    //     await platform.invokeMethod('resizeImage', {'data': data});
    return data;
  }

  static Future<void> shareImage(Uint8List pngBytes) async {
    try {
      // Send the Uint8List to Swift
      await platform.invokeMethod('shareImage', {
        'imageData': pngBytes,
      });
    } catch (e) {
      print("Error sharing image: ${e.toString()}");
    }
  }

  Widget getNetworkImage(String url) {
    return FadeInImage.assetNetwork(
      placeholder: 'assets/gif/spinner.gif',
      placeholderFit: BoxFit.scaleDown,
      image: url,
      fit: BoxFit.fill,
      imageErrorBuilder: (context, url, error) => SvgPicture.asset(
        "assets/svg/profile_pic.svg",
        width: 40,
        height: 40,
        fit: BoxFit.cover,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }

  Widget getNetworkImageWithSize(String url,
      {double height = 40, double width = 40}) {
    try {
      Codec<String, String> stringToBase64 = utf8.fuse(base64);
      url = stringToBase64.decode(url);
    } catch (_) {}
    return FadeInImage.assetNetwork(
      placeholder: 'assets/gif/spinner.gif',
      placeholderFit: BoxFit.scaleDown,
      image: url,
      fit: BoxFit.fitWidth,
      width: width,
      height: height,
      imageErrorBuilder: (context, url, error) => SvgPicture.asset(
        "assets/svg/profile_pic.svg",
        width: 40,
        height: 40,
        fit: BoxFit.cover,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }

  Widget getProfilePicture(String? profilePicState, double size,
      {Color borderColor = Colors.white}) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
          shape: BoxShape.circle, border: Border.all(color: borderColor)),
      child: ClipOval(
        child: profilePicState != null
            ? profilePicState.contains("http")
                ? FadeInImage.assetNetwork(
                    placeholder: 'assets/gif/spinner.gif',
                    placeholderFit: BoxFit.scaleDown,
                    image: profilePicState,
                    width: minHeight * size,
                    height: minHeight * size,
                    fit: BoxFit.cover,
                    imageErrorBuilder: (context, error, stackTrace) =>
                        SvgPicture.asset(
                          "assets/svg/profile_pic.svg",
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          color: Theme.of(context).colorScheme.secondary,
                        ))
                : Image.memory(base64Decode(profilePicState),
                    width: minHeight * size,
                    height: minHeight * size,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        SvgPicture.asset(
                          "assets/svg/profile_pic.svg",
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          color: Theme.of(context).colorScheme.secondary,
                        ))
            : SvgPicture.asset(
                "assets/svg/profile_pic.svg",
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                color: Theme.of(context).colorScheme.secondary,
              ),
      ),
    );
  }

  static Widget getDefaultPlaceHolder(BuildContext context, String message) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FaIcon(
          FontAwesomeIcons.cameraRetro,
          color:
              Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
                  Colors.white,
        ),
        Text(
          message,
          style: textBody.copyWith(color: Colors.grey),
        ),
      ],
    );
  }

  static OverlayEntry overlayLoader(context) {
    OverlayEntry loader = OverlayEntry(builder: (context) {
      final size = MediaQuery.of(context).size;
      return Container(
        color: Colors.grey.withOpacity(0.4),
        height: size.height,
        width: size.width,
        child: Center(
            child:
                Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0)),
      );
    });
    return loader;
  }

  static OverlayEntry overlayLoaderCircularIndicator(context) {
    OverlayEntry loader = OverlayEntry(builder: (context) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Processing ...',
                      style: textMedium.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    )
                  ],
                ),
              ]),
            ),
          ),
        ),
      );
    });
    return loader;
  }

  Widget emptyView({bool hasCenter = true, double height = 200}) {
    // return Center(
    //     child: SvgPicture.asset(
    //   "assets/svg/ic_no_data_found.svg",
    // ));
    return hasCenter
        ? Center(
            child: Image.asset(
            "assets/png/item_not_available.png",
            height: height,
          ))
        : Image.asset(
            "assets/png/item_not_available.png",
            height: height,
          );
  }

  static showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(message,
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary))));
  }

  static showLoader(BuildContext context, OverlayEntry loader) {
    Overlay.of(context).insert(loader);
  }

  static hideLoader(OverlayEntry loader) {
    Timer(const Duration(milliseconds: 500), () {
      try {
        loader.remove();
        // ignore: empty_catches
      } catch (e) {}
    });
  }

  static getData(Map<String, dynamic> data) {
    return data['data'] ?? [];
  }

  static double getProportionateScreenWidth(double inputWidth) {
    double screenWidth = SizeConfig.screenWidth;
    // 375 is the layout width that designer use
    return (inputWidth / 375.0) * screenWidth;
  }

  static double getProportionateScreenHeight(double inputHeight) {
    double screenHeight = SizeConfig.screenHeight;
    // 812 is the layout height that designer use
    return (inputHeight / 812.0) * screenHeight;
  }

  showOTPBottomModal(OTPCallback callback) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        isDismissible: false,
        enableDrag: false,
        isScrollControlled: true,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: OTPBottomSheet(
                callback: callback,
              ),
            ));
  }

  showContactBottomModal(ContactSelectionCallbacks callback,
      List<Contact> contactListForiOS, List<Contact> contactListForAndroid) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        isDismissible: true,
        // enableDrag: false,
        isScrollControlled: true,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: ContactList(
                contactSelectionCallbacks: callback,
                storedContactListiOS: contactListForiOS,
                storedContactListAndroid: contactListForAndroid,
              ),
            ));
  }

  // Function to show the Operator Selection bottom sheet
  void showOperatorSelectionBottomSheet(OperatorSelectionCallbacks callback) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.0),
        ),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.5,
          child: OperatorSelection(
            operatorSelectionCallbacks: callback,
          ),
        );
      },
    );
  }

  // Function to show the Operator Type Selection bottom sheet
  void showOperatorTypeSelectionBottomSheet(
      OperatorTypeSelectionCallbacks callback, String mobileOperator) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.0),
        ),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.4,
          child: OperatorConnectionTypeSelection(
            operatorTypeSelectionCallbacks: callback,
            operatorType: mobileOperator,
          ),
        );
      },
    );
  }

  showOTPInputDialog(OTPInputWidgetCallback callback,
      List<NameValuePairModel> transferData, String otpRefCode,
      {String? otpSentToMessage}) {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: OTPInputWidget(
                callback: callback,
                transferData: transferData,
                otpSentToMessage: otpSentToMessage,
                otpReferenceCode: otpRefCode,
              ),
            ));
  }

  showMobileRechargeDialog(
      MobileRechargeWidgetCallback callback,
      String mobileNo,
      String contactName,
      String rechargeAmount,
      String connectionType,
      String operatorName,
      String availableBalance) {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: MobileRechargeConfirmation(
                callback,
                mobileNo: mobileNo,
                contactName: contactName,
                rechargeAmount: rechargeAmount,
                connectionType: connectionType,
                operatorName: operatorName,
                availableBalance: availableBalance,
              ),
            ));
  }

  /*

  ChequebookConfirmationCallback callback;
  final String accountNumber;
  final String branchName;
  final int leaves;
  final String date;


  */

  showChequeConfirmationDialog(ChequebookConfirmationCallback callback,
      String accountNumber, String branchName, int leaves, String date) {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: ChequebookConfirmationdialog(
                callback: callback,
                accountNumber: accountNumber,
                branchName: branchName,
                leaves: leaves,
                date: date,
              ),
            ));
  }

  // Widget showSessionExpired() {
  //   return Center(
  //     child: Column(
  //       children: [
  //         Text(
  //           S.of(context).session_expired,
  //           style: textMedium,
  //         ),
  //         SizedBox(
  //           height: minHeight,
  //         ),
  //         MiniButton(
  //           text: S.of(context).back_to_login,
  //           onPressed: () async {
  //             sesstionExpired();
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Future<void> sesstionExpired(WidgetRef ref) async {
    if (GlobalConfiguration().get("IS_NATIVE")) {
      try {
        await AppHelper.platform.invokeMethod('sessionExpired', {'data': ''});
      } catch (_) {}
    } else {
      Navigator.of(context)
          .pushNamedAndRemoveUntil('AppLogin', (Route<dynamic> route) => false);
    }
  }

  static Future<Uint8List?> compressFile(Uint8List list) async {
    try {
      var path = await FlutterImageCompress.compressWithList(list,
          minHeight: 1920, minWidth: 1080, quality: 25, rotate: 0);
      return path;
    } catch (_) {
      return list;
    }
  }

  static Future<dynamic> showAlertMessage(BuildContext context) {
    return showCupertinoDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) {
          return AlertDialog(
            backgroundColor:
                Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                    Colors.white,
            title: const Text("Agent mode"),
            content: const Text("Do you want to proceed with Agent mode!"),
            actions: [
              TextButton(
                child: Text(S.of(context).yes),
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushNamed('/SignInAgent');
                },
              ),
              TextButton(
                child: Text(S.of(context).no),
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushNamed('/SignIn');
                },
              )
            ],
          );
        });
  }

  static String getMaskedNumber(String cardNumber) {
    var lastStr = cardNumber.substring(cardNumber.length - 4);
    return "${cardNumber.substring(0, 6)}******$lastStr";
  }

  static String getCurrencyFormatedText(double data, String currency) {
    final formatter = NumberFormat.currency(
      locale: 'hi_IN',
      decimalDigits: 2,
      symbol: '',
    );
    return "${currency.isNotEmpty ? currency : ''} ${formatter.format(data)}";
  }

  static Widget getOrgIcon(BuildContext context, String accountTypeCode,
      {double iconHeight = 30, bool filterColor = false}) {
    String icon = "assets/png/cards/card_empty.png";
    if (accountTypeCode.toUpperCase() == "MASTER") {
      icon = "assets/svg/ic_mastercard.svg";
    } else if (accountTypeCode.toUpperCase() == "UNIONPAY") {
      icon = "assets/svg/ic_union_pay.svg";
    } else if (accountTypeCode.toUpperCase() == "TAKAPAY") {
      icon = "assets/png/cards/ic_taka_pay.png";
    } else if (accountTypeCode.toUpperCase() == "VISA") {
      icon = "assets/png/cards/ic_visa_card.png";
    }

    return icon.contains('.svg')
        ? SvgPicture.asset(
            icon,
            colorFilter: filterColor
                ? ColorFilter.mode(
                    Theme.of(context).colorScheme.primary, BlendMode.srcIn)
                : null,
            height: iconHeight,
          )
        : Image.asset(
            icon,
            height: iconHeight,
          );
  }

  // static List<List<Color>> colors = [
  //   [AppColor.gradient1Start, AppColor.gradient1End],
  //   [AppColor.gradient2Start, AppColor.gradient2End],
  //   [AppColor.gradient3Start, AppColor.gradient3End],
  //   [AppColor.gradient4Start, AppColor.gradient4End],
  //   [AppColor.gradient5Start, AppColor.gradient5End],
  //   [AppColor.gradient6Start, AppColor.gradient6End],
  //   [AppColor.gradient7Start, AppColor.gradient7End],
  //   [AppColor.gradient8Start, AppColor.gradient8End],
  //   [AppColor.gradient9Start, AppColor.gradient9End],
  //   [AppColor.gradient10Start, AppColor.gradient10End],
  //   [AppColor.gradient11Start, AppColor.gradient11End],
  //   [AppColor.gradient12Start, AppColor.gradient12End],
  //   [AppColor.gradient13Start, AppColor.gradient13End],
  //   [AppColor.gradient14Start, AppColor.gradient14End],
  //   [AppColor.gradient15Start, AppColor.gradient15End],
  //   [AppColor.gradient1Start, AppColor.gradient1End],
  //   [AppColor.gradient2Start, AppColor.gradient2End],
  //   [AppColor.gradient3Start, AppColor.gradient3End],
  //   [AppColor.gradient4Start, AppColor.gradient4End],
  //   [AppColor.gradient5Start, AppColor.gradient5End],
  //   [AppColor.gradient6Start, AppColor.gradient6End],
  //   [AppColor.gradient7Start, AppColor.gradient7End],
  //   [AppColor.gradient8Start, AppColor.gradient8End],
  //   [AppColor.gradient9Start, AppColor.gradient9End],
  //   [AppColor.gradient10Start, AppColor.gradient10End],
  //   [AppColor.gradient11Start, AppColor.gradient11End],
  //   [AppColor.gradient12Start, AppColor.gradient12End],
  //   [AppColor.gradient13Start, AppColor.gradient13End],
  //   [AppColor.gradient14Start, AppColor.gradient14End],
  //   [AppColor.gradient15Start, AppColor.gradient15End],
  //   [AppColor.gradient1Start, AppColor.gradient1End],
  //   [AppColor.gradient2Start, AppColor.gradient2End],
  //   [AppColor.gradient3Start, AppColor.gradient3End],
  //   [AppColor.gradient4Start, AppColor.gradient4End],
  //   [AppColor.gradient5Start, AppColor.gradient5End],
  //   [AppColor.gradient6Start, AppColor.gradient6End],
  //   [AppColor.gradient7Start, AppColor.gradient7End],
  //   [AppColor.gradient8Start, AppColor.gradient8End],
  //   [AppColor.gradient9Start, AppColor.gradient9End],
  //   [AppColor.gradient10Start, AppColor.gradient10End],
  //   [AppColor.gradient11Start, AppColor.gradient11End],
  //   [AppColor.gradient12Start, AppColor.gradient12End],
  //   [AppColor.gradient13Start, AppColor.gradient13End],
  //   [AppColor.gradient14Start, AppColor.gradient14End],
  //   [AppColor.gradient15Start, AppColor.gradient15End],
  //   [AppColor.gradient1Start, AppColor.gradient1End],
  //   [AppColor.gradient2Start, AppColor.gradient2End],
  //   [AppColor.gradient3Start, AppColor.gradient3End],
  //   [AppColor.gradient4Start, AppColor.gradient4End],
  //   [AppColor.gradient5Start, AppColor.gradient5End],
  //   [AppColor.gradient6Start, AppColor.gradient6End],
  //   [AppColor.gradient7Start, AppColor.gradient7End],
  //   [AppColor.gradient8Start, AppColor.gradient8End],
  //   [AppColor.gradient9Start, AppColor.gradient9End],
  //   [AppColor.gradient10Start, AppColor.gradient10End],
  //   [AppColor.gradient11Start, AppColor.gradient11End],
  //   [AppColor.gradient12Start, AppColor.gradient12End],
  //   [AppColor.gradient13Start, AppColor.gradient13End],
  //   [AppColor.gradient14Start, AppColor.gradient14End],
  //   [AppColor.gradient15Start, AppColor.gradient15End]
  // ];

  //Hide Keyboard
  static void hideKeyboard(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  static Future<CommonGlobalRequest> getCommonGlobalRequest(Ref ref,
      {bool isEncrypted = true}) async {
    if (GlobalConfiguration().getValue("IS_NATIVE")) {
      final String result =
          await platform.invokeMethod('getGlobalRequest', {'data': ''});
      return CommonGlobalRequest(
          globalRequest: GlobalRequest.fromJson(json.decode(result)));
    } else {
      DateTime now = DateTime.now();
      String refCode =
          '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}${now.millisecond}';

      Tuple2<String, String> appInfo =
          await AppHelper.getAppVersionBuildNumber();
      String appsVersion = await appInfo.item1.replaceAll('.', '').encrypted();

      return CommonGlobalRequest(
          globalRequest: GlobalRequest(
              channelId: Platform.isAndroid ? 102 : 103,
              encryptedToken:
                  await ref.read(encryptedTokenStateProvider).encrypted(),
              sID: await ref.read(sessionStateProvider).encrypted(),
              requestReferenceCode:
                  isEncrypted ? await refCode.encrypted() : refCode,
              clientIPAddress: await printIps(isEncrypted),
              version: 3,
              appVersion: appsVersion));
    }
  }

  static Future<String> printIps(bool isEncrypted) async {
    String ipAdd = "";
    for (var interface in await NetworkInterface.list()) {
      for (var addr in interface.addresses) {
        ipAdd = addr.address;
        // '${addr.address} ${addr.host} ${addr.isLoopback} ${addr.rawAddress} ${addr.type.name};
      }
    }
    return isEncrypted ? await ipAdd.encrypted() : ipAdd;
  }

  static String formateCurrency(String? value) {
    if (value == null || value.isEmpty) {
      return '0.00';
    } else {
      try {
        return double.parse(value).formatWithCommasAndTwoDecimals();
      } catch (_) {
        return '0.00';
      }
    }
  }

  //Return One of there Backfround right pattern
  static String patternImagePath() {
    // Random random = Random();
    // var imagePositoin = random.nextInt(3) + 1;

    // switch (imagePositoin) {
    //   case 1:
    //     return 'assets/png/ic_bg_pattern.png';
    //   case 2:
    //     return 'assets/png/ic_bg_pattern_2.png';
    //   case 3:
    //     return 'assets/png/ic_bg_pattern_3.png';
    //   default:
    //     return 'assets/png/ic_bg_pattern.png';
    // }

    return 'assets/png/ic_account_bg.png';
  }

  static Future<String> getDeviceIdentifier() async {
    String deviceIdentifier = '';
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      final WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;
      deviceIdentifier = webInfo.vendor! +
          webInfo.userAgent! +
          webInfo.hardwareConcurrency.toString();
    } else {
      if (Platform.isAndroid) {
        deviceIdentifier = await AppHelper.getSecureAndroidID('');
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        deviceIdentifier = iosInfo.identifierForVendor!;
      } else if (Platform.isLinux) {
        final LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
        deviceIdentifier = linuxInfo.machineId!;
      }
    }

    return deviceIdentifier;
  }

  static Future<void> handleExecutionFailed(
      BuildContext context, GlobalResponse? globalResponse,
      {String defaultRoute = '/SignInAgent'}) async {
    if (globalResponse != null) {
      if (!globalResponse.isValid! && globalResponse.executionMessage != null) {
        String msg = globalResponse.executionMessage!;
        try {
          msg = await globalResponse.executionMessage!.decrypted();
        } catch (_) {
          if (globalResponse.executionMessage != null) {
            msg = globalResponse.executionMessage!;
          }
        }
        if (msg.toUpperCase() == "INVALID SESSION") {
          Navigator.of(context).pushNamedAndRemoveUntil(
              defaultRoute, (Route<dynamic> route) => false);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              behavior: SnackBarBehavior.floating,
              content:
                  Text(msg, style: textBody.copyWith(color: Colors.white))));
        }
      } else {
        String msg = S.of(context).failed_load_info;
        try {
          msg = await globalResponse.executionMessage!.decrypted();
        } catch (_) {
          if (globalResponse.executionMessage != null) {
            msg = globalResponse.executionMessage!;
          }
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            content: Text(msg, style: textBody.copyWith(color: Colors.white))));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          content: Text(S.of(context).failed_load_info,
              style: textBody.copyWith(color: Colors.white))));
    }
  }

  Widget personalInfoList(RespUploadInfo personalInfo) {
    List<String> trackingNo = (personalInfo.trackingNo ?? "").split(':');
    String trackingnoValue =
        trackingNo.length > 1 ? trackingNo[1] : trackingNo[0];

    return Column(
      children: [
        personalDetail(
            S.of(context).name, personalInfo.personDetailsModel!.name!),
        personalDetail(
            S.of(context).gender, personalInfo.personDetailsModel!.gender!),
        personalDetail(
            S.of(context).nid, personalInfo.personDetailsModel!.nID!),
        personalDetail(S.of(context).tracking_no, trackingnoValue),
      ],
    );
  }

  static Widget personalDetail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Expanded(
            child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  value.toUpperCase(),
                  style: textBodyBold.copyWith(color: Colors.black),
                )),
          ),
        ],
      ),
    );
  }

  // Static method to unfocus the currently focused text field
  static void unfocus() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  //Get App Version and Build Number
  static Future<Tuple2<String, String>> getAppVersionBuildNumber() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;

    return Tuple2(version, buildNumber);
  }

  //Get Uint8List from string base64 image data
  static Uint8List imageFromBase64String(String base64String) {
    return base64Decode(base64String);
  }

  SliverGridDelegate gridViewDelegate() {
    Size scrSize = MediaQuery.of(context).size;
    if (scrSize.width <= 500) {
      double maxCrossExt = scrSize.width / (scrSize.width <= 500 ? 2.5 : 4.5);
      return SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: maxCrossExt,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
      );
    }

    //
    double childAspectRatio = scrSize.width / (scrSize.height);
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 5, // Fixed number of columns
      childAspectRatio: childAspectRatio, // Dynamic aspect ratio
      crossAxisSpacing: 8.0,
      mainAxisSpacing: 8.0,
    );
  }

  //This method take data object and decrypt whole data object designed by Arifur Rahaman on 11 Dec, 2024
  static Future<dynamic> decryptDataObject(dynamic data) async {
    if (data is Map<String, dynamic>) {
      for (final entry in data.entries) {
        final key = entry.key;
        final value = entry.value;

        if (value is String) {
          // Await decryption for string values
          data[key] = await value.decrypted();
        } else if (value is List) {
          // Process lists recursively
          data[key] = await Future.wait(value.map((item) async {
            if (item is Map<String, dynamic>) {
              return await decryptDataObject(item); // Recursive decryption
            } else if (item is String) {
              return await item.decrypted(); // Decrypt strings in the list
            }
            return item; // Return item as is it
          }));
        } else if (value is Map<String, dynamic>) {
          // Process nested maps recursively
          data[key] = await decryptDataObject(value);
        } else {
          data[key] = value;
        }
        // Leave other types (bool, int, etc.) unchanged
      }
    } else if (data is List) {
      // If the data is a list, iterate through each item
      for (var i = 0; i < data.length; i++) {
        if (data[i] is String) {
          // Decrypt the string value
          data[i] = await data[i].decrypted();
        } else if (data[i] is List) {
          // If the value is a list, map over the list and decrypt each item
          data[i] = await Future.wait(
              data[i].map((item) => decryptDataObject(item)).toList());
        } else {
          // Recursively handle other types (including nested maps)
          data[i] = data[i];
        }
      }
    }
    return data;
  }

  //validate Invalid JSON design by Arifur Rahaman on 12 Dec 2024
  static String fixInvalidJson(String invalidJson) {
    // Add double quotes around unquoted keys and string values
    final validJson = invalidJson
        .replaceAllMapped(
          RegExp(r'([{\[,]\s*)([A-Za-z_][A-Za-z0-9_]*)(\s*:)'),
          (match) => '${match[1]}"${match[2]}"${match[3]}',
        )
        .replaceAllMapped(
          RegExp(r':\s*([A-Za-z_][A-Za-z0-9_]*)\b'),
          (match) => ': "${match[1]}"',
        );
    return validJson;
  }

  //Parse Flutter JSON and get Code Data by Arifur Rahaman
  static Future<Tuple2<String, String>> getFlutterResponse(
      String flutterData) async {
    // Parse JSON string to a Map
    Map<String, dynamic> jsonMap = jsonDecode(flutterData);

    // Extract values
    String code = jsonMap["Code"];
    String data = jsonMap["Data"];

    // Print the extracted values
    print("Code: $code");
    print("ImageData: $data");

    return Tuple2(code, data);
  }

  static String generateUniqueId() {
    String uniqueRef = 'MTB-AC-REQ-PH-${DateTime.now().millisecondsSinceEpoch}';
    return uniqueRef;
  }
}

//Card Item Shape
RoundedRectangleBorder cardItemShape({double borderRadius = 8.0}) =>
    RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius));

class AddImageWidget extends StatelessWidget {
  const AddImageWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(
            color: Theme.of(context).colorScheme.secondary,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo,
              size: 24,
              color: Theme.of(context).colorScheme.secondary,
            ),
            Text('Add',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(fontSize: 8)),
          ],
        ),
      ),
    );
  }
}

//Card Expiry Formater
class CardExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    /*// Remove any existing slashes
    var text = newValue.text.replaceAll('/', '');

    // Insert a slash after the month
    if (text.length >= 2) {
      text = '${text.substring(0, 2)}/${text.substring(2)}';
    }

    // Ensure that the cursor stays at the right place
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );*/

    var text = newValue.text;
    if (text.length >= 2 && int.parse(text.substring(0, 2)) > 12) {
      text = '';
    } else {
      // If the user is deleting, and the cursor is right after the slash, remove the slash.
      if (oldValue.text.endsWith('/') &&
          newValue.text.length < oldValue.text.length) {
        text = text.replaceAll('/', '');
      } else {
        // Remove any existing slashes
        text = text.replaceAll('/', '');

        // Insert a slash after the month if it's not a deletion
        if (text.length >= 2) {
          text = '${text.substring(0, 2)}/${text.substring(2)}';
        }
      }
    }

    // Ensure that the cursor stays at the right place
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
