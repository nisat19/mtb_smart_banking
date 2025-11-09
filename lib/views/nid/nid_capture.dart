// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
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
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/nid/view_model/nid_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/update_nid_info_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class NIDCapture extends ConsumerStatefulWidget {
  const NIDCapture({
    super.key,
  });

  @override
  ConsumerState<NIDCapture> createState() => _NIDCaptureState();
}

class _NIDCaptureState extends ConsumerState<NIDCapture>
    implements OnNIDFormSubmitCallback {
  String? frontbase64Image;
  String? backbase64Image;

  int step = 1;
  late OverlayEntry loader;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      setInitialData();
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
                    Text(S.of(context).imageOfNID, style: textSemiLarge),
                    getTitleDivider(context, step),
                    SizedBox(
                      height: minHeight,
                    ),
                    generateImage(context)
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
                  onPressed: frontbase64Image == null || backbase64Image == null
                      ? null
                      : () async {
                          bool connectionStatus =
                              await ConnectionStatusSingleton.getInstance()
                                  .checkConnection();
                          if (connectionStatus) {
                            await submitFormData(context);
                          } else {
                            // ignore: use_build_context_synchronously
                            AppHelper.showSnackbar(
                                context, S.of(context).no_internet);
                          }
                        },
                  text: S.of(context).next,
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

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        Text(
          S.of(context).nidFrontSide,
          style: textMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: DottedBorder(
            color: Theme.of(context)
                    .extension<CustomThemes>()
                    ?.primaryAltarColor ??
                Colors.white,
            child: InkWell(
              onTap: () async {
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
                  ref.read(nidValueState.notifier).state = data['nid'];
                  ref.read(dobValueState.notifier).state = data['dob'];
                  bool dateFormatOk = false;
                  try {
                    DateFormat("dd-MMM-yyyy", "en_US").parse(data['dob']);
                    dateFormatOk = true;
                  } catch (e) {
                    dateFormatOk = false;
                  }

                  if (dateFormatOk) {
                    Uint8List? listData = await AppHelper.compressFile(
                        File(data['image']).readAsBytesSync());
                    if (listData != null) {
                      setState(() {
                        frontbase64Image = base64Encode(listData);
                      });
                    }
                  } else {
                    // ignore: use_build_context_synchronously
                    showCustomSnackBar(
                        context, S.of(context).nid_verfication_failed);
                  }
                }
              },
              child: frontbase64Image != null
                  ? SizedBox(
                      height: screenHeight / 2,
                      width: double.infinity,
                      child: Image.memory(
                        base64Decode(frontbase64Image!),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            AppHelper.getDefaultPlaceHolder(
                                context, S.of(context).nidFrontSide),
                      ),
                    )
                  : SizedBox(
                      height: screenHeight / 2.5,
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.cameraRetro,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Colors.white,
                          ),
                          Text(
                            S.of(context).nidFrontSide,
                            style: textBody.copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
        if (ref.watch(nidValueState).isNotEmpty ||
            ref.watch(dobValueState).isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Container(
              padding: const EdgeInsets.all(8.0),
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).captured_information,
                    style: textBodyBold,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (ref.watch(nidValueState).isNotEmpty)
                              Wrap(
                                children: [
                                  Text(
                                    '${S.of(context).national_id}: ${ref.read(nidValueState)}',
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  )
                                ],
                              ),
                            if (ref.watch(dobValueState).isNotEmpty)
                              Wrap(
                                children: [
                                  Text(
                                    '${S.of(context).date_birth}: ${ref.read(dobValueState)}',
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      if (!ref.read(hideNidEditButton))
                        IconButton(
                            onPressed: () {
                              showDialog(
                                  context: context,
                                  builder: (context) => Padding(
                                        padding:
                                            MediaQuery.of(context).viewInsets,
                                        child: UpdateNidInfoWidget(
                                            callback: this,
                                            nid: ref.read(nidValueState),
                                            dob: ref.read(dobValueState)),
                                      ));
                            },
                            icon: Icon(FontAwesomeIcons.pencil,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary))
                    ],
                  ),
                ],
              ),
            ),
          ),
        hasProperInfo()
            ? Column(
                children: [
                  SizedBox(
                    height: minHeight,
                  ),
                  Text(
                    S.of(context).nidBackSide,
                    style: textMedium.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              )
            : Container(),
        hasProperInfo()
            ? Padding(
                padding: const EdgeInsets.all(20.0),
                child: DottedBorder(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Colors.white,
                  child: InkWell(
                    onTap: () async {
                      final String result = await AppHelper.platform
                          .invokeMethod('getCameraImage', {'path': ''});
                      final data = jsonDecode(result);
                      if (data['error'] != "") {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            behavior: SnackBarBehavior.floating,
                            content: Text(data['error'],
                                style:
                                    textBody.copyWith(color: Colors.white))));
                      } else {
                        Uint8List? listData = await AppHelper.compressFile(
                            File(data['image']).readAsBytesSync());
                        if (listData != null) {
                          setState(() {
                            backbase64Image = base64Encode(listData);
                          });
                        }
                      }
                    },
                    child: backbase64Image != null
                        ? SizedBox(
                            height: screenHeight / 2,
                            width: double.infinity,
                            child: Image.memory(
                              base64Decode(backbase64Image!),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  AppHelper.getDefaultPlaceHolder(
                                      context, S.of(context).nidBackSide),
                            ),
                          )
                        : SizedBox(
                            height: screenHeight / 2.5,
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.cameraRetro,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.primaryAltarColor ??
                                      Colors.white,
                                ),
                                Text(
                                  S.of(context).nidBackSide,
                                  style: textBody.copyWith(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              )
            : Container(),
      ],
    );
  }

  Future<void> submitFormData(BuildContext context) async {
    // ignore: use_build_context_synchronously
    AppHelper.showLoader(context, loader);

    PersonDetailsModel? personDetail = ref.read(personalInfoDataState);

    String nid = ref.read(nidValueState) ?? '${personDetail!.nID}';
    String dob = ref.read(dobValueState) ?? '${personDetail!.dOB}';

    UploadDocumentData data = UploadDocumentData(
        nid: nid.replaceAll(" ", ""),
        dob: dob,
        stepperId: '$step',
        document: [
          Document(docImage: frontbase64Image, docType: 1, docExtension: "PNG"),
          Document(docImage: backbase64Image, docType: 2, docExtension: "PNG"),
        ]);

    UploadDocumentRes response =
        await ref.read(uploadDocumentProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.data != null && response.data!.document!.isNotEmpty) {
        PersonDetailsModel model = ref.read(personalInfoDataState);
        if (model.document != null && model.document!.isNotEmpty) {
          int itemIndex = model.document!.indexWhere((f) => f.docType == 3);
          if (itemIndex != -1) {
            model.document!.removeAt(itemIndex);
          }
          model.document!.add(response.data!.document!.first);
          ref.read(personalInfoDataState.notifier).state = model;
        }
      }
      Navigator.of(context).pushNamed('/PhotoCapture');
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  void setInitialData() {
    PersonDetailsModel dataModel = ref.read(personalInfoDataState);
    if (dataModel.document!.isNotEmpty) {
      for (var doc in dataModel.document!) {
        if (doc.docType == 1) {
          setState(() {
            frontbase64Image = doc.docImage;
          });
        } else if (doc.docType == 2) {
          setState(() {
            backbase64Image = doc.docImage;
          });
        }
      }
    }
  }

  bool hasProperInfo() {
    return frontbase64Image != null &&
        ref.read(nidValueState).isNotEmpty &&
        ref.read(dobValueState).isNotEmpty;
  }

  @override
  void formSubmitAction(String nid, String dob) {
    ref.read(nidValueState.notifier).state = nid;
    ref.read(dobValueState.notifier).state = dob;
  }
}
