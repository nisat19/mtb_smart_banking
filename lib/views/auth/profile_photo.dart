// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class ProfilePhoto extends ConsumerStatefulWidget {
  String base64ProfileImage;
  ProfilePhoto({super.key, required this.base64ProfileImage});

  @override
  ConsumerState<ProfilePhoto> createState() => _ProfilePhotoState();
}

class _ProfilePhotoState extends ConsumerState<ProfilePhoto>
    with FileSourceCallBack {
  late OverlayEntry loader;
  late SharedPreferences prefs;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initDataSet();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // SizeConfig().init(context);
    final double screenHeight = MediaQuery.of(context).size.width - 50;

    return WillPopScope(
      onWillPop: () {
        try {
          ref.read(profilePhotoStateProvider.notifier).state =
              widget.base64ProfileImage;
          Navigator.of(context).pop();
        } catch (e) {
          Navigator.of(context).pop();
        }
        return Future(() => false);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
              extendedAppbar(context, S.of(context).profile_photo, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DottedBorder(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Colors.white,
                              child: InkWell(
                                onTap: () async {
                                  showAlertDialog(context, 0, this);
                                },
                                child: widget.base64ProfileImage.isNotEmpty
                                    ? SizedBox(
                                        height: screenHeight,
                                        width: screenHeight,
                                        child: widget.base64ProfileImage
                                                .contains("http")
                                            ? AppHelper.of(context)
                                                .getNetworkImage(
                                                    widget.base64ProfileImage)
                                            : Image.memory(
                                                base64Decode(
                                                    widget.base64ProfileImage),
                                                // width: SizeConfig.screenWidth - 100,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    AppHelper.getDefaultPlaceHolder(
                                                        context,
                                                        S
                                                            .of(context)
                                                            .profile_photo_desc),
                                              ))
                                    : SizedBox(
                                        height: screenHeight,
                                        width: screenHeight,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            FaIcon(
                                              FontAwesomeIcons.cameraRetro,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Text(
                              S.of(context).profile_photo_desc,
                              style: textBody.copyWith(color: Colors.grey),
                            ),
                          ],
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
                              ref
                                  .read(profilePhotoStateProvider.notifier)
                                  .state = widget.base64ProfileImage;
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: widget.base64ProfileImage.isNotEmpty &&
                                    !widget.base64ProfileImage.contains("http")
                                ? () async {
                                    bool connectionStatus =
                                        await ConnectionStatusSingleton
                                                .getInstance()
                                            .checkConnection();
                                    if (connectionStatus) {
                                      // ignore: use_build_context_synchronously
                                      submitPhoto(context);
                                    } else {
                                      // ignore: use_build_context_synchronously
                                      AppHelper.showSnackbar(
                                          context, S.of(context).no_internet);
                                    }
                                  }
                                : null,
                            text: S.of(context).upload,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> submitPhoto(BuildContext context) async {
    AppHelper.showLoader(context, loader);
    CommonGlobalResponse response =
        await ref.read(updProfileImageProvider(Tuple2(
                widget.base64ProfileImage,
                ref
                    .read(themeProvider) // (prefs.getInt("THEME_INDEX") ?? 0)
                    .themeTypeName
                    .name))
            .future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      AppLoginResData data = ref.read(userProfileResultState);
      data.profileImage = widget.base64ProfileImage;
      data.profileThumbnail = widget.base64ProfileImage;
      ref.read(userProfileResultState.notifier).update(data);
      ref.read(profilePhotoStateProvider.notifier).state =
          widget.base64ProfileImage;

      showCustomSnackBar(context, S.of(context).photo_upload_success);
      Navigator.pop(context);
    } else {
      showCustomSnackBar(context, S.of(context).photo_upload_failed,
          isError: true);
    }
  }

  @override
  void setImageFile(String base64File, int index, BuildContext context) {
    if (base64File.isNotEmpty) {
      setState(() {
        widget.base64ProfileImage = base64File;
      });
    } else {
      showCustomSnackBar(context, S.of(context).failed_load_info,
          isError: true);
    }
  }

  // Future<void> setImageFile(File? file, BuildContext context) async {
  //   if (file != null && file.path.isNotEmpty) {
  //     String path = await AppHelper.of(context).getResizedImage(file.path);
  //     File phisicalFile = File(path);

  //     if (phisicalFile.existsSync()) {
  //       Uint8List? listData =
  //           await AppHelper.compressFile(phisicalFile.readAsBytesSync());
  //       if (listData != null) {
  //         setState(() {
  //           widget.base64ProfileImage = base64Encode(listData);
  //         });
  //       } else {
  //         showCustomSnackBar(context, S.of(context).failed_load_info,
  //             isError: true);
  //       }
  //     } else {
  //       showCustomSnackBar(context, S.of(context).failed_load_info,
  //           isError: true);
  //     }
  //   } else {
  //     showCustomSnackBar(context, S.of(context).failed_process);
  //   }
  // }

  Future<void> initDataSet() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<Uint8List?> compressFile(Uint8List fileBytes) {
    // Implement compression logic here, keeping memory usage in check
    return AppHelper.compressFile(fileBytes);
  }
}
