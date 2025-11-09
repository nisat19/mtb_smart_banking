import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/views/account_info/model/fatca_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info_resp.dart';
import 'package:mtb_smart_banking/views/account_info/view_model/other_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final usCitizenState = StateProvider<bool>((ref) => false);
final usGreenCardState = StateProvider<bool>((ref) => false);
final usAddressState = StateProvider<bool>((ref) => false);
final usAttorneyState = StateProvider<bool>((ref) => false);
final stayedUSState = StateProvider<bool>((ref) => false);
final usPaymentState = StateProvider<bool>((ref) => false);
final checkDeclaration = StateProvider<bool>((ref) => false);

class FatcaDeclaration extends ConsumerStatefulWidget {
  const FatcaDeclaration({
    super.key,
  });

  @override
  ConsumerState<FatcaDeclaration> createState() => _FatcaDeclarationState();
}

class _FatcaDeclarationState extends ConsumerState<FatcaDeclaration> {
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
    int step = 6;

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
          appBar: getAppbar(context, step, true, ref),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(S.of(context).fatca_declaration,
                            style: textSemiLarge),
                        getTitleDivider(context, step),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(usCitizenState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child: Text(S.of(context).us_citizen)),
                                    Switch(
                                      onChanged: (value) {
                                        ref
                                            .read(usCitizenState.notifier)
                                            .state = value;
                                      },
                                      value: ref.watch(usCitizenState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(usGreenCardState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child:
                                            Text(S.of(context).us_green_card)),
                                    Switch(
                                      onChanged: (value) {
                                        ref
                                            .read(usGreenCardState.notifier)
                                            .state = value;
                                      },
                                      value: ref.watch(usGreenCardState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(usAddressState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child: Text(S.of(context).us_address)),
                                    Switch(
                                      onChanged: (value) {
                                        ref
                                            .read(usAddressState.notifier)
                                            .state = value;
                                      },
                                      value: ref.watch(usAddressState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(usAttorneyState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child: Text(S
                                            .of(context)
                                            .granted_power_attorney)),
                                    Switch(
                                      onChanged: (value) {
                                        ref
                                            .read(usAttorneyState.notifier)
                                            .state = value;
                                      },
                                      value: ref.watch(usAttorneyState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(stayedUSState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child:
                                            Text(S.of(context).stayed_in_us)),
                                    Switch(
                                      onChanged: (value) {
                                        ref.read(stayedUSState.notifier).state =
                                            value;
                                      },
                                      value: ref.watch(stayedUSState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: ref.watch(usPaymentState)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Colors.grey)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                        child: Text(
                                            S.of(context).payment_from_usa)),
                                    Switch(
                                      onChanged: (value) {
                                        ref
                                            .read(usPaymentState.notifier)
                                            .state = value;
                                      },
                                      value: ref.watch(usPaymentState),
                                      activeColor:
                                          Theme.of(context).colorScheme.primary,
                                      activeTrackColor: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      inactiveThumbColor: Colors.grey,
                                      inactiveTrackColor: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(S.of(context).declaration,
                                      style: textMedium.copyWith(
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Checkbox(
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        value: ref.read(checkDeclaration),
                                        onChanged: (bool? value) {
                                          setState(() {
                                            ref
                                                .read(checkDeclaration.notifier)
                                                .state = value!;
                                          });
                                        },
                                      ),
                                      Expanded(
                                        child: Text(
                                            S.of(context).declaration_details,
                                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ],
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
                      onPressed: ref.read(checkDeclaration)
                          ? () async {
                              bool connectionStatus =
                                  await ConnectionStatusSingleton.getInstance()
                                      .checkConnection();
                              if (connectionStatus) {
                                await submitFormData(context, step);
                              } else {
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
          )),
    );
  }

  Future<void> submitFormData(BuildContext context, int step) async {
    AppHelper.showLoader(context, loader);

    FATCAData data = FATCAData(
        stepperId: '$step',
        fatcaInfo: FatcaInfo(
            uSResidentYN: ref.read(stayedUSState) ? 'Y' : 'N',
            uSCitizenYN: ref.read(usCitizenState) ? 'Y' : 'N',
            uSGreenCardYN: ref.read(usGreenCardState) ? 'Y' : 'N',
            uSAddressYN: ref.read(usAddressState) ? 'Y' : 'N',
            uSGrantedAuthorityYN: ref.read(usAttorneyState) ? 'Y' : 'N',
            uSReceivedPaymentYN: ref.read(usPaymentState) ? 'Y' : 'N'));

    UploadDocumentRes response = await ref.read(fatcaInfoProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.data != null) {
        PersonDetailsModel pinfo = ref.read(personalInfoDataState);
        if (response.data!.nomineeInfo != null) {
          pinfo.nomineeInfo = response.data!.nomineeInfo;
        }
        if (response.data!.document != null &&
            response.data!.document!.isNotEmpty) {
          pinfo.document = response.data!.document;
          ref.read(hideNomineeNidEditButton.notifier).state = true;
        }
        ref.read(personalInfoDataState.notifier).state = pinfo;
      }

      // ignore: use_build_context_synchronously
      Navigator.of(context).pushNamed('/NomineeNID');
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void initDataSet() {
    OtherInfoResp docRes = ref.read(othersInfoRespState);
    if (docRes.data != null) {
      if (docRes.data!.uSCitizenYN != null) {
        ref.read(usCitizenState.notifier).state =
            docRes.data!.uSCitizenYN! == "Y" ? true : false;
      }
      if (docRes.data!.uSGreenCardYN != null) {
        ref.read(usGreenCardState.notifier).state =
            docRes.data!.uSGreenCardYN! == "Y" ? true : false;
      }
      if (docRes.data!.uSAddressYN != null) {
        ref.read(usAddressState.notifier).state =
            docRes.data!.uSAddressYN! == "Y" ? true : false;
      }
      if (docRes.data!.uSGrantedAuthorityYN != null) {
        ref.read(usAttorneyState.notifier).state =
            docRes.data!.uSGrantedAuthorityYN! == "Y" ? true : false;
      }
      if (docRes.data!.uSResidentYN != null) {
        ref.read(stayedUSState.notifier).state =
            docRes.data!.uSResidentYN! == "Y" ? true : false;
      }
      if (docRes.data!.uSReceivedPaymentYN != null) {
        ref.read(usPaymentState.notifier).state =
            docRes.data!.uSReceivedPaymentYN! == "Y" ? true : false;
      }
    }
  }
}
