import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/card_offfer.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/theme/style/theme_style.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:tuple/tuple.dart';

/*
 * Created on Tue Jan 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

class CommonWidget {
  late BuildContext context;

  CommonWidget.of(BuildContext context) {
    context = context;
  }

  List<DropdownMenuItem<int>> branchDropdownMenu(List<BranchData> data) {
    return mergeSelector(List.generate(data.length, (i) {
      return DropdownMenuItem(
        value: int.parse(data[i].branchCode ?? "0"),
        child: Text(
          data[i].branchName!,
          style: textBody.copyWith(
            color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }));
  }

  List<DropdownMenuItem<int>> codeBasedDropdownMenu(List<ResponseData> data) {
    List<DropdownMenuItem<int>> items = [];
    for (var e in data) {
      if (e.code != 0) {
        items.add(DropdownMenuItem(
          value: e.code,
          child: Text(
            e.name,
            style: textBody.copyWith(
              color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                  Theme.of(context).colorScheme.primary,
            ),
          ),
        ));
      }
    }
    return mergeSelector(items);
  }
}

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showToast(
    BuildContext context, String message) {
  return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Theme.of(context).colorScheme.primary,
    behavior: SnackBarBehavior.floating,
    content: Text(message, style: textBody.copyWith(color: Colors.white)),
  ));
}

AppBar getAppbar(
    BuildContext context, int progress, bool hasFlexiSpace, WidgetRef ref) {
  int total = 10;
  return AppBar(
    title: Text(S.of(context).title),
    actions: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: CircularPercentIndicator(
          radius: AppBar().preferredSize.height / 2.5,
          lineWidth: 4.0,
          percent: progress / total,
          center: Text("$progress/$total",
              style: textBody.copyWith(color: Colors.white, fontSize: 12)),
          progressColor: Colors.orange.shade600,
        ),
      ),
      InkWell(
        onTap: () {
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(S.of(context).incomplete_kyc_title),
                  content: Text(S.of(context).incomplete_kyc_msg),
                  actions: [
                    TextButton(
                      child: Text(S.of(context).no),
                      onPressed: () async {
                        Navigator.of(context).pop();
                      },
                    ),
                    TextButton(
                      child: Text(S.of(context).yes),
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            '/Products', (Route<dynamic> route) => false);
                      },
                    )
                  ],
                );
              });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Icon(FontAwesomeIcons.arrowRightToBracket,
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.primaryAltarColor ??
                  Theme.of(context).colorScheme.primary),
        ),
      )
    ],
  );
}

Widget extendedAppbar(BuildContext context, String title, bool hasFlexiSpace,
    {Color textColor = Colors.white,
    double titleSpace = 16,
    bool centerTitle = false,
    bool automaticallyLeading = true,
    List<Widget>? actions}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final appBarHeight = (screenWidth * 110) / 402;
  return Stack(
    alignment: Alignment.center,
    children: [
      Container(
          height: appBarHeight, // Status bar + AppBar height
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).extension<CustomThemes>()?.headerPrimary ??
                    Theme.of(context).colorScheme.primary,
                Theme.of(context).extension<CustomThemes>()?.headerSecondary ??
                    Theme.of(context).colorScheme.primary
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          )),
      Positioned.fill(
        child: Image.asset(
          Theme.of(context).extension<CustomThemes>()?.headerBgSecondaryAsset ??
              "assets/png/header_m_line.png",
          fit: BoxFit.fitHeight,
        ),
      ),
      AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).extension<CustomThemes>()?.headerText ??
              Colors.white, //change your color here
        ),
        actionsIconTheme: IconThemeData(
          color: Theme.of(context).extension<CustomThemes>()?.headerText ??
              Colors.white,
        ),
        automaticallyImplyLeading: automaticallyLeading,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        elevation: 0,
        // titleSpacing: titleSpace,
        titleTextStyle: TextStyle(
            color: Theme.of(context).extension<CustomThemes>()?.headerText ??
                Colors.white,
            fontSize: 18),
        title: Text(title),
        centerTitle: centerTitle,
        actions: actions,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              Theme.of(context).extension<CustomThemes>()?.themeMode ??
                  Brightness.light,
          statusBarBrightness:
              Theme.of(context).extension<CustomThemes>()?.themeMode ??
                  Brightness.light,
        ),
      ),
    ],
  );
}

AppBar defaultAppbar(BuildContext context, String title, bool hasFlexiSpace,
    {Color textColor = Colors.white,
    double titleSpace = 16,
    bool centerTitle = false,
    bool automaticallyLeading = true,
    List<Widget>? actions}) {
  return AppBar(
    iconTheme: const IconThemeData(
      color: Colors.white, //change your color here
    ),
    automaticallyImplyLeading: automaticallyLeading,
    backgroundColor: Theme.of(context).extension<CustomThemes>()?.primary ??
        Theme.of(context).colorScheme.primary,
    elevation: 0,
    // titleSpacing: titleSpace,
    // titleTextStyle: TextStyle(color: textColor, fontSize: 18),
    title: Text(title),
    centerTitle: centerTitle,
    actions: actions,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor:
          Theme.of(context).extension<CustomThemes>()?.headerSecondary ??
              Theme.of(context).colorScheme.primary,
      statusBarIconBrightness:
          Theme.of(context).extension<CustomThemes>()?.themeMode ??
              Brightness.light,
    ),
  );
}

Widget getPageTitle(
    BuildContext context, String title, int step, Function()? skipAction) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(S.of(context).nominee_details, style: textSemiLarge),
          if (skipAction != null)
            InkWell(
                onTap: skipAction,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Text(S.of(context).skip,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.primaryAltarColor ??
                              Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold)),
                ))
        ],
      ),
      getTitleDivider(context, step),
      SizedBox(
        height: minHeight,
      ),
    ],
  );
}

class CustomShape extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double height = size.height;
    double width = size.width;
    path.lineTo(0, height - 100);
    path.quadraticBezierTo(width / 2, height, width, height - 100);
    path.lineTo(width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}

Widget builderLoader(double height, double width) {
  return Container(
    height: height,
    width: width,
    color: Colors.grey.withOpacity(0.4),
    child: Center(
      child: Center(
          child: Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0)),
    ),
  );
}

void showCustomSnackBar(BuildContext context, String message,
    {bool isError = false, bool isWarning = false}) {
  if (message.isNotEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        dismissDirection: DismissDirection.horizontal,
        // margin: const EdgeInsets.all(8),
        duration: const Duration(seconds: 5),
        backgroundColor: isError
            ? Theme.of(context).extension<CustomThemes>()?.failed ??
                Colors.redAccent
            : isWarning
                ? Theme.of(context).extension<CustomThemes>()?.failed ??
                    Colors.orange
                : Theme.of(context).extension<CustomThemes>()?.success ??
                    Colors.green,
        behavior: SnackBarBehavior.floating,
        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: Text(message, style: textBody.copyWith(color: Colors.white))));
  }
}

List<Widget> indicators(imagesLength, currentIndex) {
  return List<Widget>.generate(imagesLength, (index) {
    return Container(
      margin: const EdgeInsets.all(3),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
          color: currentIndex == index ? Colors.black : Colors.black26,
          shape: BoxShape.circle),
    );
  });
}

Widget syncRequired({required int isSync, required int isUpdated}) {
  if (isSync == 0 || isUpdated == 1) {
    return SvgPicture.asset(
      'assets/svg/synced_required.svg',
      height: 15,
    );
  } else {
    return const Text('');
  }
}

// Future<File?> pickImage(ImageSource source) async {
//   try {
//     XFile? image = await ImagePicker().pickImage(source: source);

//     if (image == null) return null;

//     return File(image.path);

//     // final imageTemporary = File(image.path);
//     // Uint8List imagebytes = await imageTemporary.readAsBytes(); //convert to bytes
//     // String base64string = base64.encode(imagebytes);

//     // String directory = await createFolderInAppDocDir('Images');
//     // String fileName = 'Image_${DateTime.now()}';
//     // final File localImage = await imageTemporary.copy('$directory$fileName');
//     // return base64string;
//   } on PlatformException catch (e) {
//     print('Failed to pick image: $e');
//   }
//   return null;
//   // return '';
// }

showAlertDialog(BuildContext context, int index, FileSourceCallBack callback) =>
    showDialog(
        context: context,
        builder: (BuildContext mContext) =>
            AlertDialog(title: Text(S.of(context).select_option), actions: [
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
                  Navigator.of(context).pop();

                  File? file = await pickImage(ImageSource.gallery);
                  // await setImageFile(file, context);
                  if (file != null) {
                    File? croppedImage = await _cropImage(file, context);
                    if (croppedImage != null) {
                      Uint8List? listData = await AppHelper.compressFile(
                          croppedImage.readAsBytesSync());
                      callback.setImageFile(
                          listData != null ? base64Encode(listData) : "",
                          index,
                          context);
                    } else {
                      callback.setImageFile("", index, context);
                    }
                  } else {
                    callback.setImageFile("", index, context);
                  }
                },
                child: Text(
                  S.of(context).use_gallery,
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
                    Navigator.of(context).pop();

                    File? file = await pickImage(ImageSource.camera);
                    if (file != null) {
                      File? croppedImage = await _cropImage(file, context);
                      if (croppedImage != null) {
                        Uint8List? listData = await AppHelper.compressFile(
                            croppedImage.readAsBytesSync());
                        callback.setImageFile(
                            listData != null ? base64Encode(listData) : "",
                            index,
                            context);
                      } else {
                        callback.setImageFile("", index, context);
                      }
                    } else {
                      callback.setImageFile("", index, context);
                    }
                  },
                  child: Text(S.of(context).use_camera,
                      style: textBody.copyWith(color: Colors.white)))
            ]));

Future<File?> pickImage(ImageSource source) async {
  try {
    XFile? image = await ImagePicker().pickImage(source: source);
    if (image == null) return null;

    return File(image.path);
  } on PlatformException catch (_) {}
  return null;
}

//Crop Selected Image

Future<File?> _cropImage(File imageFile, BuildContext context) async {
  final croppedFile = await ImageCropper().cropImage(
    sourcePath: imageFile.path,
    uiSettings: [
      AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor:
              Theme.of(context).extension<CustomThemes>()?.headerPrimary,
          toolbarWidgetColor:
              Theme.of(context).extension<CustomThemes>()?.headerText,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true,
          hideBottomControls: true),
      IOSUiSettings(
        title: 'Crop Image',
        aspectRatioLockDimensionSwapEnabled: true,
        aspectRatioLockEnabled: true, // iOS-specific lock
        resetAspectRatioEnabled: false, // Disable reset to original
      ),
    ],
  );
  if (croppedFile == null) return null;

  return File(croppedFile.path);
}

InputDecoration getDropDownloadStyle(
    BuildContext context, String label, Color color) {
  return InputDecoration(
    labelText: label,
    labelStyle: textBody.copyWith(color: color),
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    border: UnderlineInputBorder(
      borderRadius: BorderRadius.circular(5),
      borderSide: BorderSide(
        color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
            Theme.of(context).colorScheme.primary,
      ),
    ),
    focusedBorder: UnderlineInputBorder(
      borderRadius: BorderRadius.circular(5),
      borderSide: BorderSide(
        color: Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
            Theme.of(context).colorScheme.primary,
      ),
    ),
  );
}

List<DropdownMenuItem<int>> professionDropdownMenu(
    List<ProfessionData> data, int selectedOccupation) {
  List<DropdownMenuItem<int>> items = [];
  for (var e in data) {
    if (e.occupationID == selectedOccupation) {
      items.add(DropdownMenuItem(
        value: int.parse(e.code!),
        child: Text(
          e.name!,
          style: textBody,
        ),
      ));
    }
  }
  return mergeSelector(items);
}

List<DropdownMenuItem<String>> generateDropdownItems(
    List<SelectionModel> data) {
  return List.generate(data.length, (i) {
    return DropdownMenuItem(
      value: data[i].value,
      child: Text(
        data[i].name,
        style: textBody,
      ),
    );
  });
}

List<DropdownMenuItem<int>> generateDropdownMenu(List<CommonModel> data,
    {bool mergeSelect = true, bool usePosition = false}) {
  return mergeSelect
      ? mergeSelector(List.generate(data.length, (i) {
          return DropdownMenuItem(
            value: usePosition ? i : data[i].id,
            child: Text(
              data[i].name,
              style: textBody,
            ),
          );
        }))
      : List.generate(data.length, (i) {
          return DropdownMenuItem(
            value: usePosition ? i : data[i].id,
            child: Text(
              data[i].name,
              style: textBody,
            ),
          );
        });
}

List<DropdownMenuItem<int>> purposeDropdownMenu(List<PurposeData> data) {
  return mergeSelector(List.generate(data.length, (i) {
    return DropdownMenuItem(
      value: int.parse(data[i].purposeCode ?? "0"),
      child: Text(
        data[i].purposeName!,
        style: textBody,
      ),
    );
  }));
}

List<DropdownMenuItem<int>> relationDropdownMenu(List<RelationData> data) {
  return mergeSelector(List.generate(data.length, (i) {
    return DropdownMenuItem(
      value: int.parse(data[i].relationCode ?? "0"),
      child: Text(
        data[i].relationName!.trim(),
        style: textBody,
      ),
    );
  }));
}

List<DropdownMenuItem<int>> mergeSelector(List<DropdownMenuItem<int>> data,
    {String title = 'Select', int? value = 0}) {
  List<DropdownMenuItem<int>> items = [];
  items.add(DropdownMenuItem(
    value: value,
    child: Text(
      title,
      style: textBody,
    ),
  ));
  items.addAll(data);
  return items;
}

List<DropdownMenuItem<String>> mergeSelectorString(
    List<DropdownMenuItem<String>> data,
    {String title = 'Select'}) {
  List<DropdownMenuItem<String>> items = [];
  items.add(DropdownMenuItem(
    value: null,
    child: Text(
      title,
      style: textBody,
    ),
  ));
  items.addAll(data);
  return items;
}

List<DropdownMenuItem<int>> generateAccountDropdownItems(
    BuildContext context, List<AccountInfoData> data) {
  return List.generate(data.length, (i) {
    return DropdownMenuItem(
        value: i,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data[i].accountNo!,
                  style: textMedium.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  data[i].accountProductName!,
                  style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary,
                      fontSize: 10),
                ),
              ],
            ),
            if (i != data.length - 1)
              const Divider(
                color: Colors.grey,
              ),
          ],
        ));
  });
}

class CommonModel {
  int id;
  String name;

  CommonModel({required this.id, required this.name});
}

class IconValueModel {
  int id;
  String name;
  IconData icon;

  IconValueModel({required this.id, required this.name, required this.icon});
}

class SelectionModel {
  String value;
  String name;

  SelectionModel({required this.value, required this.name});
}

class NameValuePairModel {
  String name;
  String value;

  NameValuePairModel({required this.name, required this.value});
}

Widget getTitleDivider(BuildContext context, int step) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            flex: 1,
            child: Divider(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.primaryAltarColor ??
                  Theme.of(context).colorScheme.primary,
              thickness: 2,
            ),
          ),
          Expanded(
            flex: 3,
            child: Divider(
              color: Colors.redAccent.shade400,
              thickness: 2,
            ),
          )
        ],
      ),
      if (step != 0)
        Text(
          '${S.of(context).step} $step ${S.of(context).out_of} 10',
          style: textSubTitle,
        )
    ],
  );
}

Widget widgetTitle(BuildContext context, String title) {
  return Column(
    children: [
      Row(
        children: [
          Text(title,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary)),
          SizedBox(
            width: minHeight,
          ),
          // Expanded(
          //     child: Divider(
          //   color: Theme.of(context).colorScheme.primary,
          // ))
        ],
      ),
      SizedBox(
        height: minHeight / 2,
      )
    ],
  );
}

Widget widgetTitleBold(BuildContext context, String title) {
  return Column(
    children: [
      Row(
        children: [
          Text(title,
              style: textSmallBold.copyWith(
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.dashboardTitle ??
                    Theme.of(context).colorScheme.primary,
              )),
          SizedBox(
            width: minHeight,
          ),
          Expanded(
              child: Divider(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary))
        ],
      ),
      SizedBox(
        height: minHeight / 2,
      )
    ],
  );
}

Widget widgetTitleBackground(
    BuildContext context, String title, Color? backgroundColor) {
  return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(color: backgroundColor ?? Colors.grey.shade300),
      child: Text(title,
          style: textSemiMediumBold.copyWith(
              color: Theme.of(context).colorScheme.primary)));
}

Widget bottomBarItem(BuildContext context, String title, IconData? iconData,
    {bool isActive = false, VoidCallback? callback, String? assetImage}) {
  return Expanded(
    child: InkWell(
      onTap: callback,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              iconData != null
                  ? Icon(
                      iconData,
                      color: isActive
                          ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextActive ??
                              Colors.white
                          : Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextInactive ??
                              Colors.grey,
                      size: 20,
                    )
                  : assetImage != null
                      ? SvgPicture.asset(
                          assetImage,
                          color: isActive
                              ? Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.bottomNavigationTextActive ??
                                  Colors.white
                              : Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.bottomNavigationTextInactive ??
                                  Colors.grey,
                          height: 20,
                        )
                      : Container(),
              SizedBox(
                height: minHeight / 2.5,
              ),
              Text(title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: textSmall.copyWith(
                      color: isActive
                          ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextActive ??
                              Colors.white
                          : Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextInactive ??
                              Colors.grey,
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget cardItemTitle(
    BuildContext context, String title, String value, bool isRounded) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
      borderRadius: BorderRadius.only(
          topLeft:
              isRounded ? const Radius.circular(5) : const Radius.circular(0),
          topRight:
              isRounded ? const Radius.circular(5) : const Radius.circular(0)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: textBody.copyWith(
                fontWeight: FontWeight.bold,
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary)),
        Text(
          value,
          style: textSmall.copyWith(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

Widget cardItem(
    BuildContext context, String title, String value, bool hasDivider) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textSmall.copyWith(
              color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                  Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(
          height: 5,
        ),
        Text(value, style: textBodyBold),
        if (hasDivider)
          Wrap(
            children: [
              const SizedBox(
                height: 8,
              ),
              Divider(
                color: Colors.grey.shade300,
              )
            ],
          ),
      ],
    ),
  );
}

Widget settingItem(BuildContext context, IconData iconData, String title,
    String? content, bool? status, VoidCallback? callback,
    {bool showLine = true, String customTitle = "", String? assetImage}) {
  return Column(
    children: [
      InkWell(
        onTap: callback,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                iconData,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                              ),
                              SizedBox(
                                width: minHeight,
                              ),
                              Flexible(
                                child: Text(
                                  title,
                                  style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (status != null)
                          Row(
                            children: [
                              SizedBox(
                                width: minHeight,
                              ),
                              Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: status
                                          ? Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.success ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                          : Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.failed ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                      borderRadius: const BorderRadius.all(
                                          Radius.elliptical(5, 5))),
                                  child: Text(
                                    customTitle.isEmpty
                                        ? (status ? "Enabled" : "Disabled")
                                        : customTitle,
                                    style: textSmallBold.copyWith(
                                        color: Colors
                                            .white // status ? Colors.white : Colors.black
                                        ),
                                  )),
                            ],
                          )
                      ],
                    ),
                    if (content != null)
                      Column(
                        children: [
                          SizedBox(
                            height: minHeight / 2,
                          ),
                          Text(
                            content,
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                        ],
                      )
                  ],
                ),
              ),
              SizedBox(
                width: minHeight,
              ),
              callback != null
                  ? Icon(
                      FontAwesomeIcons.angleRight,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Colors.white,
                    )
                  : const SizedBox(
                      width: 25,
                    ),
            ],
          ),
        ),
      ),
      if (showLine)
        CustomDivider(
          dividerColor: Colors.grey.shade300,
          horizontalPadding: 0,
          verticalPadding: 16,
        )
    ],
  );
}

Widget cardOfferItem(Offers imageData) {
  return InkWell(
    onTap: imageData.link != null && imageData.link!.isNotEmpty
        ? () {
            AppHelper.launchURL(imageData.link!);
          }
        : null,
    child: Container(
        decoration: BoxDecoration(color: Colors.grey.shade200),
        padding: EdgeInsets.all(minHeight / 2),
        width: double.infinity,
        child: FadeInImage.assetNetwork(
            placeholder: 'assets/gif/spinner.gif',
            image: imageData.image!,
            placeholderFit: BoxFit.scaleDown,
            fit: BoxFit.cover)),
  );
}

hexStringToColor(String hexColor) {
  hexColor = hexColor.toUpperCase().replaceAll("#", "");
  if (hexColor.length == 6) {
    hexColor = "FF$hexColor";
  }
  return Color(int.parse(hexColor, radix: 16));
}

mixin FileSourceCallBack {
  void setImageFile(String base64File, int index, BuildContext context);
}

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.');
  }

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}

Future<void> getBinimoyWebSDKResource(
    BuildContext context,
    OverlayEntry loader,
    WidgetRef ref,
    String senderVid,
    String senderMobile,
    String latitude,
    String longitude,
    String receiverVid,
    String amount,
    String regType,
    BinimoyRegistrationCallBack callback,
    {bool needPop = false}) async {
  AppHelper.showLoader(context, loader);
  int randomNumber = Random().nextInt(1000000000);
  String deviceID = await AppHelper.getDeviceIdentifier();
  String deviceIp = await AppHelper.getLocalIpAddress("");

  BinimoyDeviceRegResp response =
      await ref.read(binimoyRegisterDeviceProvider(BinimoyDeviceRegReq(
    amount: await amount.encrypted(),
    deviceID: await deviceID.encrypted(),
    iP: await deviceIp.encrypted(),
    latitude: await latitude.encrypted(),
    longitude: await longitude.encrypted(),
    mobileNo: await senderMobile.encrypted(),
    randomNo: await "$randomNumber".encrypted(),
    receiverVID: await receiverVid.encrypted(),
    requestTypeId: await regType.encrypted(),
    userVID: await senderVid.encrypted(),
  )).future);
  await AppHelper.hideLoader(loader);

  if (response.globalResponse!.isValid! &&
      response.iDTPTemplateString != null) {
    String template = await response.iDTPTemplateString!.decrypted();
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    String templateDecode = stringToBase64.encode(template);

    if (needPop) {
      Navigator.of(context)
          .popAndPushNamed("/MicrositeContent",
              arguments: Tuple3(MicroContentRespData(url: templateDecode),
                  "Binimoy", "Binimoy"))
          .then((value) async {
        Tuple2<String, String> data = value as Tuple2<String, String>;
        if (data.item1 == '200') {
          callback.setRegistrationValue(data.item2.toString(), senderVid, true);
        } else {
          callback.setRegistrationValue(
              await data.item2.toString().decrypted(), senderVid, false);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed("/MicrositeContent",
              arguments: Tuple3(MicroContentRespData(url: templateDecode),
                  "Binimoy", "Binimoy"))
          .then((value) async {
        Tuple2<String, String> data = value as Tuple2<String, String>;
        if (data.item1 == '200') {
          callback.setRegistrationValue(data.item2.toString(), senderVid, true);
        } else {
          callback.setRegistrationValue(
              await data.item2.toString().decrypted(), senderVid, false);
        }
      });
    }
  } else {
    if (response.globalResponse != null &&
        response.globalResponse!.executionMessage != null) {
      callback.setRegistrationValue(
          response.globalResponse!.executionMessage!.toString(),
          senderVid,
          response.globalResponse!.isValid ?? false);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }
}

ThemeType getThemeType(int index) {
  switch (index) {
    case 1:
      return ThemeType.neo;
    case 2:
      return ThemeType.bloom;
    case 3:
      return ThemeType.azure;
    case 4:
      return ThemeType.devine;
    default:
      return ThemeType.dark;
  }
}

String formatMobileNumber(String mobileNumber) {
  if (mobileNumber.startsWith('+88')) {
    mobileNumber = mobileNumber.substring(3);
  }
  if (mobileNumber.length > 11) {
    mobileNumber = mobileNumber.substring(mobileNumber.length - 11);
  }
  return mobileNumber;
}

mixin BinimoyRegistrationCallBack {
  void setRegistrationValue(String value, String senderVid, bool isValid);
}
