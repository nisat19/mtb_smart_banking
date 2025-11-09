import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/address/view_model/address_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final address1PermanentText = StateProvider<String>((ref) => "");
final address2PermanentText = StateProvider<String>((ref) => "");

final selectedPermanentDivisionCode = StateProvider<String>((ref) => "0");
final selectedPermanentDistrictCode = StateProvider<String>((ref) => "0");
final selectedPermanentThanaCode = StateProvider<String>((ref) => "0");
final selectedPermanentPostCode = StateProvider<String>((ref) => "0");

class AddressPermanent extends ConsumerStatefulWidget {
  const AddressPermanent({
    super.key,
  });

  @override
  ConsumerState<AddressPermanent> createState() => _AddressPermanentState();
}

class _AddressPermanentState extends ConsumerState<AddressPermanent>
    with ToggleStatus {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  ValueNotifier<List<bool>> preferredAddress = ValueNotifier([true, false]);
  int step = 4;
  late OverlayEntry loader;

  final address1PermanentController = TextEditingController();
  final address2PermanentController = TextEditingController();
  bool samePresentAddress = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initDataSet(samePresentAddress);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final divisionPermanentProvider = ref.watch(divisionListProvider);
    final districtPermanentProvider = ref
        .watch(districtListProvider(ref.watch(selectedPermanentDivisionCode)));
    final thanaPermanentProvider =
        ref.watch(thanaListProvider(ref.watch(selectedPermanentDistrictCode)));
    final postPermanentProvider =
        ref.watch(postListProvider(ref.watch(selectedPermanentThanaCode)));

    SizeConfig().init(context);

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
                  child: Form(
                    key: _formKey,
                    onChanged: () => setState(() => _enableSubmit =
                        _formKey.currentState != null &&
                            _formKey.currentState!.validate()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S.of(context).address_details,
                                  style: textSemiLarge),
                              getTitleDivider(context, step),
                              SizedBox(
                                height: minHeight,
                              ),
                              Text(
                                S.of(context).permanent_address,
                                style: textMedium.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                height: minHeight / 2,
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                          child: Text(
                                        S.of(context).address_check,
                                        softWrap: true,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      )),
                                      Checkbox(
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        value: samePresentAddress,
                                        onChanged: (bool? value) {
                                          samePresentAddress = value!;
                                          initDataSet(samePresentAddress);
                                        },
                                      ),
                                    ],
                                  ),
                                  const Divider(color: Colors.grey),
                                  FormFieldStyle(
                                    controller: address1PermanentController,
                                    onChanged: (value) {
                                      ref
                                          .read(address1PermanentText.notifier)
                                          .state = value;
                                    },
                                    textInputType: TextInputType.multiline,
                                    label: S.of(context).village_town,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
                                    readOnly: ref
                                            .read(productConfigState)
                                            .pERMANENTADDRESSISUPDATE ==
                                        'N',
                                    maxLines: 0,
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
                                    controller: address2PermanentController,
                                    onChanged: (value) {
                                      ref
                                          .read(address2PermanentText.notifier)
                                          .state = value;
                                    },
                                    textInputType: TextInputType.multiline,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    label: S.of(context).sector_union,
                                    hint: "",
                                    readOnly: ref
                                            .read(productConfigState)
                                            .pERMANENTADDRESSISUPDATE ==
                                        'N',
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
                                  // SizedBox(
                                  //   height: minHeight,
                                  // ),
                                  // FormFieldStyle(
                                  //   label: S.of(context).country,
                                  //   hint: "",
                                  //   validator: (input) => input!.isEmpty
                                  //       ? S
                                  //           .of(context)
                                  //           .fieldShouldNotBeEmpty
                                  //       : null,
                                  // ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  divisionPermanentProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedPermanentDivisionCode)));

                                      return CustomSelector(
                                        labelText: S.of(context).state,
                                        selectedIndex:
                                            itemIndex != -1 ? itemIndex : 0,
                                        items: CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data),
                                        validator: (input) =>
                                            input == null || input == 0
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                        onChanged: (int? value) {
                                          ref
                                              .read(
                                                  selectedPermanentDivisionCode
                                                      .notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(
                                                  selectedPermanentDistrictCode
                                                      .notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedPermanentThanaCode
                                                  .notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedPermanentPostCode
                                                  .notifier)
                                              .state = "0";

                                          setState(() {});
                                        },
                                      );
                                    } else {
                                      return Text(
                                          S.of(context).failed_load_info);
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
                                  districtPermanentProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedPermanentDistrictCode)));

                                      return CustomSelector(
                                        labelText: S.of(context).district,
                                        selectedIndex:
                                            itemIndex != -1 ? itemIndex : 0,
                                        items: items,
                                        validator: (input) =>
                                            input == null || input == 0
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                        onChanged: (int? value) {
                                          ref
                                              .read(
                                                  selectedPermanentDistrictCode
                                                      .notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(selectedPermanentThanaCode
                                                  .notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedPermanentPostCode
                                                  .notifier)
                                              .state = "0";

                                          setState(() {});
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
                                  thanaPermanentProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.watch(
                                              selectedPermanentThanaCode)));

                                      return CustomSelector(
                                        labelText: S.of(context).thana,
                                        selectedIndex:
                                            itemIndex != -1 ? itemIndex : 0,
                                        items: items,
                                        validator: (input) =>
                                            input == null || input == 0
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                        onChanged: (int? value) {
                                          ref
                                              .read(selectedPermanentThanaCode
                                                  .notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(selectedPermanentPostCode
                                                  .notifier)
                                              .state = "0";

                                          setState(() {});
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
                                  postPermanentProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedPermanentPostCode)));

                                      return CustomSelector(
                                        labelText: S.of(context).post_office,
                                        selectedIndex:
                                            itemIndex != -1 ? itemIndex : 0,
                                        items: items,
                                        validator: (input) =>
                                            input == null || input == 0
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                        onChanged: (int? value) {
                                          ref
                                              .read(selectedPermanentPostCode
                                                  .notifier)
                                              .state = value!.formatPadLeft();

                                          setState(() {});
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
          )),
    );
  }

  Future<void> submitFormData(BuildContext context) async {
    // AppHelper.showLoader(context, loader);

    PresentAddress perInfo = PresentAddress(
        adrressLine1: address1PermanentController.text,
        adrressLine2: address2PermanentController.text,
        postCode: ref.read(selectedPermanentPostCode),
        division: ref.read(selectedPermanentDivisionCode),
        district: ref.read(selectedPermanentDistrictCode),
        upazillaThana: ref.read(selectedPermanentThanaCode),
        country: "BD");

    AddressInfoData data = ref.read(addressInfoDataState);
    data.permanentAddress = perInfo;
    ref.read(addressInfoDataState.notifier).state = data;

    // UploadDocumentRes response =
    //     await ref.read(addressInfoProvider(data).future);
    // AppHelper.hideLoader(loader);

    // if (response.globalResponse!.isValid!) {
    //   if (response.data != null) {
    //     ref.read(personalInfoDataState.notifier).state = response.data!;
    //   }

    //   Navigator.of(context).pushNamed('/OtherFacilities');
    // } else {
    //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //       content: Text('Unable to process data. Please try again')));
    // }

    Navigator.of(context).pushNamed('/AddressCommunication');
  }

  @override
  void dispose() {
    preferredAddress.dispose();
    address1PermanentController.dispose();
    address2PermanentController.dispose();

    super.dispose();
  }

  @override
  void updateStatus(int index, ToggleType toggleType) {
    switch (toggleType) {
      case ToggleType.preferredAddress:
        setState(() {
          for (int indexBtn = 0;
              indexBtn < preferredAddress.value.length;
              indexBtn++) {
            if (indexBtn == index) {
              preferredAddress.value[indexBtn] = true;
            } else {
              preferredAddress.value[indexBtn] = false;
            }
          }
        });
        break;
      default:
        break;
    }
  }

  void initDataSet(bool samePresentAddress) {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    AddressInfoData data = ref.read(addressInfoDataState);

    if (docRes.permanentAddress != null) {
      address1PermanentController.text = samePresentAddress
          ? data.presentAddress!.adrressLine1 ?? ref.read(address1PermanentText)
          : docRes.permanentAddress!.adrressLine1 ??
              ref.read(address1PermanentText);
      address2PermanentController.text = samePresentAddress
          ? data.presentAddress!.adrressLine2 ?? ref.read(address2PermanentText)
          : docRes.permanentAddress!.adrressLine2 ??
              ref.read(address2PermanentText);
      ref.read(selectedPermanentDivisionCode.notifier).state =
          samePresentAddress
              ? data.presentAddress!.division ??
                  ref.read(selectedPermanentDivisionCode)
              : docRes.permanentAddress!.division ??
                  ref.read(selectedPermanentDivisionCode);
      ref.read(selectedPermanentDistrictCode.notifier).state =
          samePresentAddress
              ? data.presentAddress!.district ??
                  ref.read(selectedPermanentDistrictCode)
              : docRes.permanentAddress!.district ??
                  ref.read(selectedPermanentDistrictCode);
      ref.read(selectedPermanentThanaCode.notifier).state = samePresentAddress
          ? data.presentAddress!.upazillaThana ??
              ref.read(selectedPermanentThanaCode)
          : docRes.permanentAddress!.upazillaThana ??
              ref.read(selectedPermanentThanaCode);
      ref.read(selectedPermanentPostCode.notifier).state = samePresentAddress
          ? data.presentAddress!.postCode ?? ref.read(selectedPermanentPostCode)
          : docRes.permanentAddress!.postCode ??
              ref.read(selectedPermanentPostCode);
    }
    setState(() {});
  }
}
