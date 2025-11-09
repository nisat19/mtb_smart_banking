// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/signature_resp.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/nid/view_model/nid_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final checkDeclaration = StateProvider<bool>((ref) => false);

class SignatureCapture extends ConsumerStatefulWidget {
  const SignatureCapture({
    super.key,
  });

  @override
  ConsumerState<SignatureCapture> createState() => _SignatureCaptureState();
}

class _SignatureCaptureState extends ConsumerState<SignatureCapture> {
  String? nidSignatureImagePath;
  String? otherSignatureImagePath;
  int step = 8;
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).signature, style: textSemiLarge),
                    getTitleDivider(context, step),
                    SizedBox(
                      height: minHeight,
                    ),
                    Text(S.of(context).applicant_signature, style: textTitle),
                    SizedBox(
                      height: minHeight,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5.5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          generateImage(context),
                        ],
                      ),
                    )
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
                  onPressed: nidSignatureImagePath == null
                      ? null
                      : () async {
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
                        },
                  text: S.of(context).upload,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget generateImage(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.width;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: DottedBorder(
              color: Colors.green,
              child: InkWell(
                onTap: () async {
                  showAlertDialog(context, true);
                },
                child: nidSignatureImagePath != null
                    ? SizedBox(
                        height: screenHeight / 2,
                        width: double.infinity,
                        child: Image.memory(
                          base64Decode(nidSignatureImagePath!),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              AppHelper.getDefaultPlaceHolder(
                                  context, S.of(context).nid_signature),
                        ),
                      )
                    : SizedBox(
                        height: screenHeight / 2.5,
                        width: double.infinity,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.cameraRetro,
                              color: Colors.green,
                            ),
                            Text(
                              S.of(context).nid_signature,
                              style: textBody.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
          SizedBox(
            height: minHeight,
          ),
          if (GlobalConfiguration().getValue('HAS_ALTERNATIVE_SIGNATURE'))
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  activeColor: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary,
                  value: ref.read(checkDeclaration),
                  onChanged: (bool? value) {
                    ref.read(checkDeclaration.notifier).state = value!;
                  },
                ),
                Expanded(
                  child: Text(S.of(context).nid_signature_detail,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary)),
                ),
              ],
            ),
          SizedBox(
            height: minHeight,
          ),
          if (ref.watch(checkDeclaration))
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: DottedBorder(
                color: Colors.green,
                child: InkWell(
                  onTap: () async {
                    showAlertDialog(context, false);
                  },
                  child: otherSignatureImagePath != null
                      ? SizedBox(
                          height: screenHeight / 2,
                          width: double.infinity,
                          child: Image.memory(
                            base64Decode(otherSignatureImagePath!),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                AppHelper.getDefaultPlaceHolder(
                                    context, S.of(context).capture_signature),
                          ),
                        )
                      : SizedBox(
                          height: screenHeight / 2.5,
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(
                                FontAwesomeIcons.cameraRetro,
                                color: Colors.green,
                              ),
                              Text(
                                S.of(context).capture_signature,
                                style: textBody.copyWith(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            )
        ],
      ),
    );
  }

  Future<void> submitFormData(BuildContext context) async {
    AppHelper.showLoader(context, loader);

    PersonDetailsModel? personDetail = ref.read(personalInfoDataState);

    UploadDocumentData data = UploadDocumentData(
        stepperId: '$step',
        nid: ref.read(nidValueState) ?? '${personDetail!.nID}',
        dob: ref.read(dobValueState) ?? '${personDetail!.dOB}',
        document: [
          Document(
              docImage: nidSignatureImagePath, docType: 8, docExtension: "PNG"),
          if (otherSignatureImagePath != null)
            Document(
                docImage: otherSignatureImagePath,
                docType: 9,
                docExtension: "PNG"),
        ]);

    UploadDocumentRes response =
        await ref.read(uploadDocumentProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.info != null) {
        ref.read(finalMsgStateProvider.notifier).state = response.info!;
      }

      Navigator.of(context).pushNamed('/TermsConditions');
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  showAlertDialog(BuildContext context, bool isFront) => showDialog(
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
                        if (isFront) {
                          nidSignatureImagePath = base64Encode(listData);
                        } else {
                          otherSignatureImagePath = base64Encode(listData);
                        }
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
                        if (isFront) {
                          nidSignatureImagePath = base64Encode(listData);
                        } else {
                          otherSignatureImagePath = base64Encode(listData);
                        }
                      });
                    }
                  }
                })
          ]));

  void initDataSet() {
    SignatureResp docRes = ref.read(signatureReqState);
    PersonDetailsModel personalModel = ref.read(personalInfoDataState);
    if (docRes.document != null && docRes.document!.isNotEmpty) {
      for (var e in docRes.document!) {
        if (e.docType! == 8) {
          setState(() {
            nidSignatureImagePath = e.docImage!;
          });
        } else if (e.docType! == 9) {
          setState(() {
            otherSignatureImagePath = e.docImage!;
          });
        }
      }
    } else if (personalModel.document != null &&
        personalModel.document!.isNotEmpty) {
      for (var e in personalModel.document!) {
        if (e.docType! == 8) {
          setState(() {
            nidSignatureImagePath = e.docImage!;
          });
        } else if (e.docType! == 9) {
          setState(() {
            otherSignatureImagePath = e.docImage!;
          });
        }
      }
    }

    ref.read(checkDeclaration.notifier).state = otherSignatureImagePath != null;
  }
}
