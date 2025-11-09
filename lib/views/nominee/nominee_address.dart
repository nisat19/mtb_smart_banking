// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/views/address/view_model/address_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/signature_resp.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';
import 'package:mtb_smart_banking/views/nominee/view_model/nominee_view_model.dart';
import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final selectedNomineeDivisionCode = StateProvider<String>((ref) => "0");
final selectedNomineeDistrictCode = StateProvider<String>((ref) => "0");
final selectedNomineeThanaCode = StateProvider<String>((ref) => "0");
final selectedNomineePostCode = StateProvider<String>((ref) => "0");

final nomineeAddress1PresentText = StateProvider<String>((ref) => "");
final nomineeAddress2PresentText = StateProvider<String>((ref) => "");

// ignore: must_be_immutable
class NomineeAddress extends ConsumerStatefulWidget {
  const NomineeAddress({
    super.key,
  });

  @override
  ConsumerState<NomineeAddress> createState() => _NomineeAddressState();
}

class _NomineeAddressState extends ConsumerState<NomineeAddress>
    with ToggleStatus {
  ValueNotifier<List<bool>> accHolderNotifier = ValueNotifier([true, false]);

  TextEditingController dateInput = TextEditingController();

  int step = 7;
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;

  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();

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
    final divisionProvider = ref.watch(divisionListProvider);
    final districtProvider =
        ref.watch(districtListProvider(ref.watch(selectedNomineeDivisionCode)));
    final thanaProvider =
        ref.watch(thanaListProvider(ref.watch(selectedNomineeDistrictCode)));
    final postProvider =
        ref.watch(postListProvider(ref.watch(selectedNomineeThanaCode)));

    SizeConfig().init(context);

    return Scaffold(
      appBar: getAppbar(context, step, true, ref),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                onChanged: () => setState(() => _enableSubmit =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.of(context).nominee_details, style: textSemiLarge),
                      getTitleDivider(context, step),
                      SizedBox(
                        height: minHeight,
                      ),
                      Text(
                        S.of(context).nominee_address,
                        style: textTitle.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                      SizedBox(
                        height: minHeight,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Column(
                              children: [
                                FormFieldStyle(
                                  controller: address1Controller,
                                  textInputType: TextInputType.multiline,
                                  label: S.of(context).village_town,
                                  hint: "",
                                  maxLines: 0,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  onChanged: (value) {
                                    ref
                                        .read(
                                            nomineeAddress1PresentText.notifier)
                                        .state = value;
                                  },
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                                SizedBox(
                                  height: minHeight / 2,
                                ),
                                Text(
                                  S.of(context).village_town_example,
                                  style: textFaded,
                                ),
                                SizedBox(
                                  height: minHeight,
                                ),
                                FormFieldStyle(
                                  controller: address2Controller,
                                  onChanged: (value) {
                                    ref
                                        .read(
                                            nomineeAddress2PresentText.notifier)
                                        .state = value;
                                  },
                                  textInputType: TextInputType.multiline,
                                  label: S.of(context).sector_union,
                                  hint: "",
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                                SizedBox(
                                  height: minHeight / 2,
                                ),
                                Text(
                                  S.of(context).sector_union_example,
                                  style: textFaded,
                                ),
                                SizedBox(
                                  height: minHeight,
                                ),
                                divisionProvider.when(data: (data) {
                                  List<DropdownMenuItem<int>> items =
                                      CommonWidget.of(context)
                                          .codeBasedDropdownMenu(data);
                                  if (items.isNotEmpty) {
                                    int itemIndex = items.indexWhere((f) =>
                                        f.value ==
                                        int.parse(ref.read(
                                            selectedNomineeDivisionCode)));
                                    return CustomSelector(
                                      labelText: S.of(context).state,
                                      // initValue: itemIndex != -1
                                      //     ? data.elementAt(itemIndex).name
                                      //     : S.of(context).select,
                                      selectedIndex:
                                          itemIndex != -1 ? itemIndex : 0,
                                      items: items,
                                      validator: (input) => input == null
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (int? value) {
                                        ref
                                            .read(selectedNomineeDivisionCode
                                                .notifier)
                                            .state = value!.formatPadLeft();
                                        ref
                                            .read(selectedNomineeDistrictCode
                                                .notifier)
                                            .state = "0";
                                        ref
                                            .read(selectedNomineeThanaCode
                                                .notifier)
                                            .state = "0";
                                        ref
                                            .read(selectedNomineePostCode
                                                .notifier)
                                            .state = "0";
                                      },
                                    );
                                  } else {
                                    return Text(S.of(context).failed_load_info);
                                  }
                                }, error:
                                    (Object error, StackTrace stackTrace) {
                                  return Text(S.of(context).failed_load_info);
                                }, loading: () {
                                  return Center(
                                      child: Lottie.asset(
                                          "assets/json/ic_mtb_loader.json",
                                          height: 150.0));
                                }),
                                SizedBox(
                                  height: minHeight,
                                ),
                                districtProvider.when(data: (data) {
                                  List<DropdownMenuItem<int>> items =
                                      CommonWidget.of(context)
                                          .codeBasedDropdownMenu(data);
                                  if (items.isNotEmpty) {
                                    int itemIndex = items.indexWhere((f) =>
                                        f.value ==
                                        int.parse(ref.read(
                                            selectedNomineeDistrictCode)));

                                    return CustomSelector(
                                      labelText: S.of(context).district,
                                      selectedIndex:
                                          itemIndex != -1 ? itemIndex : 0,
                                      items: items,
                                      validator: (input) => input == null
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (int? value) {
                                        ref
                                            .read(selectedNomineeDistrictCode
                                                .notifier)
                                            .state = value!.formatPadLeft();
                                        ref
                                            .read(selectedNomineeThanaCode
                                                .notifier)
                                            .state = "0";
                                        ref
                                            .read(selectedNomineePostCode
                                                .notifier)
                                            .state = "0";
                                      },
                                    );
                                  } else {
                                    return Container();
                                  }
                                }, error:
                                    (Object error, StackTrace stackTrace) {
                                  return Text(S.of(context).failed_load_info);
                                }, loading: () {
                                  return Center(
                                      child: Lottie.asset(
                                          "assets/json/ic_mtb_loader.json",
                                          height: 150.0));
                                }),
                                SizedBox(
                                  height: minHeight,
                                ),
                                thanaProvider.when(data: (data) {
                                  List<DropdownMenuItem<int>> items =
                                      CommonWidget.of(context)
                                          .codeBasedDropdownMenu(data);
                                  if (items.isNotEmpty) {
                                    int itemIndex = items.indexWhere((f) =>
                                        f.value ==
                                        int.parse(ref
                                            .watch(selectedNomineeThanaCode)));
                                    return CustomSelector(
                                      labelText: S.of(context).thana,
                                      selectedIndex:
                                          itemIndex != -1 ? itemIndex : 0,
                                      items: items,
                                      validator: (input) => input == null
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (int? value) {
                                        ref
                                            .read(selectedNomineeThanaCode
                                                .notifier)
                                            .state = value!.formatPadLeft();
                                        ref
                                            .read(selectedNomineePostCode
                                                .notifier)
                                            .state = "0";
                                      },
                                    );
                                  } else {
                                    return Container();
                                  }
                                }, error:
                                    (Object error, StackTrace stackTrace) {
                                  return Text(S.of(context).failed_load_info);
                                }, loading: () {
                                  return Center(
                                      child: Lottie.asset(
                                          "assets/json/ic_mtb_loader.json",
                                          height: 150.0));
                                }),
                                SizedBox(
                                  height: minHeight,
                                ),
                                postProvider.when(data: (data) {
                                  List<DropdownMenuItem<int>> items =
                                      CommonWidget.of(context)
                                          .codeBasedDropdownMenu(data);
                                  if (items.isNotEmpty) {
                                    int itemIndex = items.indexWhere((f) =>
                                        f.value ==
                                        int.parse(
                                            ref.read(selectedNomineePostCode)));

                                    return CustomSelector(
                                      labelText: S.of(context).post_office,
                                      selectedIndex:
                                          itemIndex != -1 ? itemIndex : 0,
                                      items: items,
                                      validator: (input) => input == null
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (int? value) {
                                        ref
                                            .read(selectedNomineePostCode
                                                .notifier)
                                            .state = value!.formatPadLeft();
                                      },
                                    );
                                  } else {
                                    return Container();
                                  }
                                }, error:
                                    (Object error, StackTrace stackTrace) {
                                  return Text(S.of(context).failed_load_info);
                                }, loading: () {
                                  return Center(
                                      child: Lottie.asset(
                                          "assets/json/ic_mtb_loader.json",
                                          height: 150.0));
                                }),
                                SizedBox(
                                  height: minHeight,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: minHeight / 2,
                            ),
                            Text(
                              S.of(context).nominee_note,
                              style: textFaded,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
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
                  onPressed: _enableSubmit
                      ? () async {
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
    AppHelper.showLoader(context, loader);

    NomineeInfoData data = ref.read(nomineeInfoDataState);
    data.nomineeInfo!.preAddress = PresentAddress(
        adrressLine1: address1Controller.text,
        adrressLine2: address2Controller.text,
        postCode: ref.read(selectedNomineePostCode),
        division: ref.read(selectedNomineeDivisionCode),
        district: ref.read(selectedNomineeDistrictCode),
        upazillaThana: ref.read(selectedNomineeThanaCode),
        country: "BD");

    SignatureResp response = await ref.read(nomineeInfoProvider(data).future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.document != null && response.document!.isNotEmpty) {
        ref.read(signatureReqState.notifier).state = response;
      }
      Navigator.of(context).pushNamed('/SignatureCapture');
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void dispose() {
    accHolderNotifier.dispose();
    super.dispose();
  }

  @override
  void updateStatus(int index, ToggleType toggleType) {
    switch (toggleType) {
      case ToggleType.nomineeAccHolder:
        setState(() {
          for (int indexBtn = 0;
              indexBtn < accHolderNotifier.value.length;
              indexBtn++) {
            if (indexBtn == index) {
              accHolderNotifier.value[indexBtn] = true;
            } else {
              accHolderNotifier.value[indexBtn] = false;
            }
          }
        });
        break;
      default:
        break;
    }
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    NIDResData nidResData = ref.read(nomineeAddressDataState);

    if (docRes.nomineeInfo != null && docRes.nomineeInfo!.preAddress != null) {
      address1Controller.text = docRes.nomineeInfo!.preAddress!.adrressLine1 ??
          ref.read(nomineeAddress1PresentText);
      address2Controller.text = docRes.nomineeInfo!.preAddress!.adrressLine2 ??
          ref.read(nomineeAddress2PresentText);
      ref.read(selectedNomineeDivisionCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.division ?? '0';
      ref.read(selectedNomineeDistrictCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.district ?? '0';
      ref.read(selectedNomineeThanaCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.upazillaThana ?? '0';
      ref.read(selectedNomineePostCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.postCode ?? '0';
    } else if (nidResData.presentAddressModel != null) {
      address1Controller.text = nidResData.presentAddressModel!.adrressLine1 ??
          ref.read(nomineeAddress1PresentText);
      address2Controller.text = nidResData.presentAddressModel!.adrressLine2 ??
          ref.read(nomineeAddress2PresentText);
      ref.read(selectedNomineeDivisionCode.notifier).state =
          nidResData.presentAddressModel!.division ?? '0';
      ref.read(selectedNomineeDistrictCode.notifier).state =
          nidResData.presentAddressModel!.district ?? '0';
      ref.read(selectedNomineeThanaCode.notifier).state =
          nidResData.presentAddressModel!.upazillaThana ?? '0';
      ref.read(selectedNomineePostCode.notifier).state =
          nidResData.presentAddressModel!.postCode ?? '0';
    }

    setState(() {});
  }
}

enum PhotoType { profile, nidFront, nidBack }
