// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:intl/intl.dart';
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
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';
import 'package:mtb_smart_banking/views/nominee/view_model/nominee_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/update_nid_info_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class NomineeNID extends ConsumerStatefulWidget {
  const NomineeNID({
    super.key,
  });

  @override
  ConsumerState<NomineeNID> createState() => _NomineeNIDState();
}

class _NomineeNIDState extends ConsumerState<NomineeNID>
    with OnNIDFormSubmitCallback {
  String? nidValue = ""; // 1592824588424
  String? dobValue = ""; // 03-Jun-1984

  String? _nidFrontImagePath = "";
  String? _nidBackImagePath = "";

  int docType = 0;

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          getPageTitle(
                              context,
                              S.of(context).upload_nominee_document,
                              step,
                              ref.read(productConfigState).nOMINEEISREQUIRED ==
                                      'Y'
                                  ? null
                                  : () {
                                      Navigator.of(context)
                                          .pushNamed("/SignatureCapture");
                                    }),
                          generateImage(context),
                          SizedBox(
                            height: minHeight,
                          ),
                        ],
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
                  onPressed: nidValue != null &&
                          dobValue != null &&
                          nidValue!.isNotEmpty &&
                          dobValue!.isNotEmpty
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

  Future<void> submitFormData(BuildContext context) async {
    if (nidValue != null && dobValue != null) {
      AppHelper.showLoader(context, loader);
      NomineeNIDRes response = await ref.read(
          nomineeNIDProvider(NIDReqData(nid: nidValue, dob: dobValue)).future);
      AppHelper.hideLoader(loader);

      if (response.globalResponse != null &&
          response.globalResponse!.isValid! &&
          response.data != null) {
        ref.read(nomineeNIDDataState.notifier).state = response.data!;

        NomineeInfoData data = NomineeInfoData(stepperId: '$step', document: [
          Document(
              docImage: _nidFrontImagePath, docType: 6, docExtension: "PNG"),
          Document(
              docImage: _nidBackImagePath, docType: 7, docExtension: "PNG"),
        ]);

        ref.read(nomineeInfoDataState.notifier).state = data;
        ref.read(nomineeAddressDataState.notifier).state = response.data!;

        Navigator.of(context).pushNamed('/NomineeDetails');
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    } else {
      showCustomSnackBar(context, S.of(context).nid_verfication_failed);
    }
  }

  Widget generateImage(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.width;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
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
              color: Colors.green,
              child: InkWell(
                onTap: () async {
                  showAlertDialog(context, true, true);
                },
                child: _nidFrontImagePath != null
                    ? SizedBox(
                        height: screenHeight / 2,
                        width: double.infinity,
                        child: Image.memory(
                          base64Decode(_nidFrontImagePath!),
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
                            const FaIcon(
                              FontAwesomeIcons.cameraRetro,
                              color: Colors.green,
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
          if (nidValue != null || dobValue != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.all(8.0),
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).captured_information,
                            style: textBodyBold,
                          ),
                          if (nidValue != null)
                            Wrap(
                              children: [
                                Text(
                                  '${S.of(context).national_id}: $nidValue',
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
                          if (dobValue != null)
                            Wrap(
                              children: [
                                Text(
                                  '${S.of(context).date_birth}: $dobValue',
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
                    if (nidValue != null &&
                        nidValue!.isNotEmpty &&
                        dobValue != null &&
                        dobValue!.isNotEmpty &&
                        !ref.read(hideNomineeNidEditButton))
                      IconButton(
                          onPressed: () {
                            DateFormat formatter =
                                DateFormat('dd-MMM-yyyy', "en_US");
                            String formatted = "";
                            try {
                              formatted = formatter.format(
                                  DateFormat("dd/MM/yyyy", "en_US")
                                      .parse(dobValue!));
                            } catch (_) {
                              formatted = formatter.format(
                                  DateFormat("dd-MMM-yyyy", "en_US")
                                      .parse(dobValue!));
                            }

                            showDialog(
                                context: context,
                                builder: (context) => Padding(
                                      padding:
                                          MediaQuery.of(context).viewInsets,
                                      child: UpdateNidInfoWidget(
                                          callback: this,
                                          nid: nidValue!,
                                          dob: formatted),
                                    ));
                          },
                          icon: Icon(FontAwesomeIcons.pencil,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary))
                  ],
                ),
              ),
            ),
          _nidFrontImagePath != null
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
          _nidFrontImagePath != null
              ? Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: DottedBorder(
                    color: Colors.green,
                    child: InkWell(
                      onTap: () async {
                        showAlertDialog(context, false, false);
                      },
                      child: _nidBackImagePath != null
                          ? SizedBox(
                              height: screenHeight / 2,
                              width: double.infinity,
                              child: Image.memory(
                                base64Decode(_nidBackImagePath!),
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
                                  const FaIcon(
                                    FontAwesomeIcons.cameraRetro,
                                    color: Colors.green,
                                  ),
                                  Text(
                                    S.of(context).nidBackSide,
                                    style:
                                        textBody.copyWith(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }

  showAlertDialog(BuildContext context, bool isFront, bool updateNid) =>
      showDialog(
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
                            if (updateNid) {
                              nidValue = data['nid'];
                              dobValue = data['dob'];

                              bool dateFormatOk = false;
                              try {
                                DateFormat("dd-MMM-yyyy", "en_US")
                                    .parse(data['dob']);
                                dateFormatOk = true;
                              } catch (e) {
                                dateFormatOk = false;
                              }

                              if (dateFormatOk) {
                                if (isFront) {
                                  _nidFrontImagePath = base64Encode(listData);
                                } else {
                                  _nidBackImagePath = base64Encode(listData);
                                }
                              } else {
                                showCustomSnackBar(context,
                                    S.of(context).nid_verfication_failed);
                              }
                            } else {
                              if (isFront) {
                                _nidFrontImagePath = base64Encode(listData);
                              } else {
                                _nidBackImagePath = base64Encode(listData);
                              }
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
                            if (updateNid) {
                              nidValue = data['nid'];
                              dobValue = data['dob'];

                              bool dateFormatOk = false;
                              try {
                                DateFormat("dd-MMM-yyyy", "en_US")
                                    .parse(data['dob']);
                                dateFormatOk = true;
                              } catch (e) {
                                dateFormatOk = false;
                              }

                              if (dateFormatOk) {
                                if (isFront) {
                                  _nidFrontImagePath = base64Encode(listData);
                                } else {
                                  _nidBackImagePath = base64Encode(listData);
                                }
                              } else {
                                showCustomSnackBar(context,
                                    S.of(context).nid_verfication_failed);
                              }
                            } else {
                              if (isFront) {
                                _nidFrontImagePath = base64Encode(listData);
                              } else {
                                _nidBackImagePath = base64Encode(listData);
                              }
                            }
                          });
                        }
                      }
                    })
              ]));

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    if (docRes.nomineeInfo != null) {
      nidValue = docRes.nomineeInfo!.nID;
      dobValue = docRes.nomineeInfo!.dOB;
      if (docRes.document!.isNotEmpty) {
        for (var doc in docRes.document!) {
          if (doc.docType == 6) {
            setState(() {
              _nidFrontImagePath = doc.docImage!;
            });
          }

          if (doc.docType == 7) {
            setState(() {
              _nidBackImagePath = doc.docImage!;
            });
          }
        }
      }
    }
  }

  @override
  void formSubmitAction(String nid, String dob) {
    setState(() {
      nidValue = nid;
      dobValue = dob;
    });
  }
}
