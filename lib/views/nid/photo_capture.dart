// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/nid/view_model/nid_view_model.dart';

class PhotoCapture extends ConsumerStatefulWidget {
  const PhotoCapture({
    super.key,
  });

  @override
  ConsumerState<PhotoCapture> createState() => _PhotoCaptureState();
}

class _PhotoCaptureState extends ConsumerState<PhotoCapture> {
  var img1 = Image.asset('assets/portrait.png');
  int step = 2;
  String? profileBase64Image;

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
              child: Container(
                height: SizeConfig.frontendHeight,
                width: SizeConfig.screenWidth,
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).uploadPhoto, style: textSemiLarge),
                    getTitleDivider(context, step),
                    SizedBox(
                      height: minHeight,
                    ),
                    // Text(S.of(context).size_not_exceed, style: textMedium),
                    // SizedBox(
                    //   height: minHeight,
                    // ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: createImage(img1.image),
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
                  onPressed: () async {
                    Navigator.of(context).pop();
                  },
                  text: S.of(context).cancel,
                  isDefault: false,
                ),
              ),
              Expanded(
                child: CustomButton(
                  onPressed: profileBase64Image != null
                      ? () async {
                          // ignore: use_build_context_synchronously
                          bool connectionStatus =
                              await ConnectionStatusSingleton.getInstance()
                                  .checkConnection();
                          if (connectionStatus) {
                            // ignore: use_build_context_synchronously
                            await submitFormData(context);
                          } else {
                            // ignore: use_build_context_synchronously
                            AppHelper.showSnackbar(
                                context, S.of(context).no_internet);
                          }
                        }
                      : null,
                  text: S.of(context).submit,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> submitFormData(BuildContext context) async {
    AppHelper.showLoader(context, loader);

    PersonDetailsModel? personDetail = ref.read(personalInfoDataState);

    UploadDocumentData data = UploadDocumentData(
        nid: ref.read(nidValueState) ?? '${personDetail!.nID}',
        dob: ref.read(dobValueState) ?? '${personDetail!.dOB}',
        stepperId: '$step',
        document: [
          Document(
              docImage: profileBase64Image, docType: 3, docExtension: "PNG"),
        ]);

    UploadDocumentRes response =
        await ref.read(uploadDocumentProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.data != null) {
        ref.read(personalInfoDataState.notifier).state = response.data!;
      }

      Navigator.of(context).pushNamed('/EmploymentDetail');
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  showAlertDialog(BuildContext context, bool first) => showDialog(
      context: context,
      builder: (BuildContext context) =>
          AlertDialog(title: const Text("Select option"), actions: [
            // ignore: deprecated_member_use
            TextButton(
                child: const Text("Use gallery"),
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pop();
                  // ImagePicker().pickImage(source: ImageSource.gallery).then(
                  //     (value) => {
                  //           setImage(first, File(value!.path).readAsBytesSync(),
                  //               Regula.ImageType.PRINTED)
                  //         });
                }),
            // ignore: deprecated_member_use
            TextButton(
                child: const Text("Use camera"),
                onPressed: () {
                  Navigator.pop(context);
                })
          ]));

  Widget createImage(image) => Material(
          child: InkWell(
        onTap: () async {
          final result = await AppHelper.platform
              .invokeMethod('startLiveness', {'data': ''});
          if (result != null) {
            final data = json.decode(result);
            String confidenceScore = data['ConfidenceScore'];
            double confidenceScoreValue = double.parse(confidenceScore);

            // bool isLive = bool.parse(data['IsLive']);

            String? imgData = data['ReferenceImage'];
            if (confidenceScoreValue > 75 && imgData != null) {
              // Uint8List? listData = await AppHelper.compressFile(
              //     base64.decode(data['ReferenceImage']));
              // if (listData != null) {
              //   setState(() {
              //     profileBase64Image = base64Encode(listData);
              //   });
              // }

              setState(() {
                // Uint8List? imgBytes = Uint8List.fromList(base64.decode(ReferenceImage));
                profileBase64Image = imgData;
              });
            } else {
              showCustomSnackBar(context, S.of(context).failed_detect_liveness);
            }
          }
        },
        child: Center(
          child: Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            height: double.infinity,
            child: ClipRRect(
              child: profileBase64Image != null
                  ? Image.memory(
                      base64.decode(profileBase64Image!),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          AppHelper.getDefaultPlaceHolder(
                              context, S.of(context).capture_photo),
                    )
                  : Image(image: image),
            ),
          ),
        ),
      ));

  void initDataSet() {
    PersonDetailsModel data = ref.read(personalInfoDataState);
    if (data.document!.isNotEmpty) {
      for (var d in data.document!) {
        if (d.docType == 3) {
          setState(() {
            profileBase64Image = d.docImage;
          });
        }
      }
    }
  }
}
