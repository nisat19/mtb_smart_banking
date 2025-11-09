// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class NomineePhoto extends ConsumerStatefulWidget {
  const NomineePhoto({
    super.key,
  });

  @override
  ConsumerState<NomineePhoto> createState() => _NomineePhotoState();
}

class _NomineePhotoState extends ConsumerState<NomineePhoto> {
  String? _profileImagePath;
  int step = 7;
  late OverlayEntry loader;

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
    SizeConfig().init(context);

    return Scaffold(
      appBar: getAppbar(context, step, true, ref),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(S.of(context).nominee_details,
                            style: textSemiLarge)),
                    getTitleDivider(context, step),
                    SizedBox(
                      height: minHeight,
                    ),
                    Text(S.of(context).upload_nominee_photo, style: textMedium),
                    SizedBox(
                      height: minHeight,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: DottedBorder(
                        color: Colors.green,
                        child: InkWell(
                          onTap: () async {
                            showAlertDialog(context);
                          },
                          child: _profileImagePath != null
                              ? SizedBox(
                                  height: SizeConfig.screenHeight / 2,
                                  width: double.infinity,
                                  child: Image.memory(
                                    base64Decode(_profileImagePath!),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error,
                                            stackTrace) =>
                                        AppHelper.getDefaultPlaceHolder(context,
                                            S.of(context).upload_nominee_photo),
                                  ),
                                )
                              : SizedBox(
                                  height: SizeConfig.screenHeight / 2,
                                  width: SizeConfig.screenWidth / 1.5,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const FaIcon(
                                        FontAwesomeIcons.cameraRetro,
                                        color: Colors.green,
                                      ),
                                      Text(
                                        S.of(context).uploadPhoto,
                                        style: textBody.copyWith(
                                            color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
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
                  },
                ),
              ),
              Expanded(
                child: CustomButton(
                  onPressed: _profileImagePath != null
                      ? () async {
                          bool connectionStatus =
                              await ConnectionStatusSingleton.getInstance()
                                  .checkConnection();
                          if (connectionStatus) {
                            // ignore: use_build_context_synchronously
                            submitFormData(context);
                          } else {
                            // ignore: use_build_context_synchronously
                            AppHelper.showSnackbar(
                                context, S.of(context).no_internet);
                          }
                        }
                      : null,
                  text: S.of(context).continue_text,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void submitFormData(BuildContext context) {
    NomineeInfoData data = ref.read(nomineeInfoDataState);
    data.document!.add(
        Document(docImage: _profileImagePath, docType: 5, docExtension: "PNG"));

    ref.read(nomineeInfoDataState.notifier).state = data;

    Navigator.of(context).pushNamed('/NomineeAddress');
  }

  showAlertDialog(BuildContext context) => showDialog(
      context: context,
      builder: (BuildContext context) =>
          AlertDialog(title: const Text("Select option"), actions: [
            // ignore: deprecated_member_use
            TextButton(
                child: const Text("Use gallery"),
                onPressed: () async {
                  Navigator.of(context).pop();
                  final String result = await AppHelper.platform
                      .invokeMethod('getGalleryImage', {'path': ''});
                  final data = jsonDecode(result);
                  if (data['error'] != "") {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        behavior: SnackBarBehavior.floating,
                        content: Text(data['error'],
                            style: textBody.copyWith(color: Colors.white))));
                  } else {
                    Uint8List? listData = await AppHelper.compressFile(
                        File(data['image']).readAsBytesSync());
                    if (listData != null) {
                      setState(() {
                        _profileImagePath = base64Encode(listData);
                      });
                    }
                  }
                }),
            // ignore: deprecated_member_use
            TextButton(
                child: const Text("Use camera"),
                onPressed: () async {
                  Navigator.of(context).pop();
                  final String result = await AppHelper.platform
                      .invokeMethod('getCameraImage', {'path': ''});
                  final data = jsonDecode(result);
                  if (data['error'] != "") {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        behavior: SnackBarBehavior.floating,
                        content: Text(data['error'],
                            style: textBody.copyWith(color: Colors.white))));
                  } else {
                    Uint8List? listData = await AppHelper.compressFile(
                        File(data['image']).readAsBytesSync());
                    if (listData != null) {
                      setState(() {
                        _profileImagePath = base64Encode(listData);
                      });
                    }
                  }
                })
          ]));

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    if (docRes.nomineeInfo != null) {
      if (docRes.document!.isNotEmpty) {
        for (var doc in docRes.document!) {
          if (doc.docType == 5) {
            setState(() {
              _profileImagePath = doc.docImage!;
            });
          }
        }
      }
    }
  }
}
