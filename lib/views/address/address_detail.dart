import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/views/address/address_communication.dart';
import 'package:mtb_smart_banking/views/address/address_permanent.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/address/view_model/address_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/views/nominee/nominee_address.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final selectedDivisionCode = StateProvider<String>((ref) => "0");
final selectedDistrictCode = StateProvider<String>((ref) => "0");
final selectedThanaCode = StateProvider<String>((ref) => "0");
final selectedPostCode = StateProvider<String>((ref) => "0");

final address1Text = StateProvider<String>((ref) => "");
final address2Text = StateProvider<String>((ref) => "");

class AddressDetails extends ConsumerStatefulWidget {
  const AddressDetails({
    super.key,
  });

  @override
  ConsumerState<AddressDetails> createState() => _AddressDetailsState();
}

class _AddressDetailsState extends ConsumerState<AddressDetails>
    with ToggleStatus {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  int step = 4;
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
        ref.watch(districtListProvider(ref.watch(selectedDivisionCode)));
    final thanaProvider =
        ref.watch(thanaListProvider(ref.watch(selectedDistrictCode)));
    final postProvider =
        ref.watch(postListProvider(ref.watch(selectedThanaCode)));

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
                                S.of(context).present_address,
                                style: textMedium.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                              Column(
                                children: [
                                  FormFieldStyle(
                                    controller: address1Controller,
                                    textInputType: TextInputType.multiline,
                                    label: S.of(context).village_town,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
                                    suffixIcon: Icon(Icons.edit,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    onChanged: (value) {
                                      ref.read(address1Text.notifier).state =
                                          value;
                                    },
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
                                    controller: address2Controller,
                                    onChanged: (value) {
                                      ref.read(address2Text.notifier).state =
                                          value;
                                    },
                                    textInputType: TextInputType.multiline,
                                    suffixIcon: const Icon(Icons.edit),
                                    label: S.of(context).sector_union,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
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
                                          int.parse(
                                              ref.read(selectedDivisionCode)));

                                      return CustomSelector(
                                        labelText: S.of(context).state,
                                        // initValue: itemIndex != -1
                                        //     ? data.elementAt(itemIndex).name
                                        //     : S.of(context).select,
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
                                                  selectedDivisionCode.notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(
                                                  selectedDistrictCode.notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedThanaCode.notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedPostCode.notifier)
                                              .state = "0";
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
                                  districtProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(
                                              ref.read(selectedDistrictCode)));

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
                                                  selectedDistrictCode.notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(selectedThanaCode.notifier)
                                              .state = "0";
                                          ref
                                              .read(selectedPostCode.notifier)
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
                                          int.parse(
                                              ref.watch(selectedThanaCode)));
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
                                              .read(selectedThanaCode.notifier)
                                              .state = value!.formatPadLeft();
                                          ref
                                              .read(selectedPostCode.notifier)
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
                                              ref.read(selectedPostCode)));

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
                                              .read(selectedPostCode.notifier)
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
                              )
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
    AddressInfoData data = AddressInfoData(
        stepperId: '$step',
        presentAddress: PresentAddress(
            adrressLine1: address1Controller.text,
            adrressLine2: address2Controller.text,
            postCode: ref.read(selectedPostCode),
            division: ref.read(selectedDivisionCode),
            district: ref.read(selectedDistrictCode),
            upazillaThana: ref.read(selectedThanaCode),
            country: "BD"));

    ref.read(addressInfoDataState.notifier).state = data;

    Navigator.of(context).pushNamed('/AddressPermanent');
  }

  @override
  void dispose() {
    address1Controller.dispose();
    address2Controller.dispose();

    super.dispose();
  }

  @override
  void updateStatus(int index, ToggleType toggleType) {
    switch (toggleType) {
      default:
        break;
    }
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);

    if (docRes.presentAddress != null) {
      address1Controller.text = ref.read(address1Text).isEmpty
          ? docRes.presentAddress!.adrressLine1 ?? ''
          : ref.read(address1Text);
      address2Controller.text = ref.read(address2Text).isEmpty
          ? docRes.presentAddress!.adrressLine2 ?? ''
          : ref.read(address2Text);
      ref.read(selectedDivisionCode.notifier).state =
          docRes.presentAddress!.division ?? "0";
      ref.read(selectedDistrictCode.notifier).state =
          docRes.presentAddress!.district ?? "0";
      ref.read(selectedThanaCode.notifier).state =
          docRes.presentAddress!.upazillaThana ?? "0";
      ref.read(selectedPostCode.notifier).state =
          docRes.presentAddress!.postCode ?? "0";
    }

    if (docRes.permanentAddress != null) {
      ref.read(selectedPermanentDivisionCode.notifier).state =
          docRes.permanentAddress!.division ?? "0";
      ref.read(selectedPermanentDistrictCode.notifier).state =
          docRes.permanentAddress!.district ?? "0";
      ref.read(selectedPermanentThanaCode.notifier).state =
          docRes.permanentAddress!.upazillaThana ?? "0";
      ref.read(selectedPermanentPostCode.notifier).state =
          docRes.permanentAddress!.postCode ?? "0";
    }

    if (docRes.officeAddress != null) {
      ref.read(selectedCommunicationDivisionCode.notifier).state =
          docRes.officeAddress!.division ?? "0";
      ref.read(selectedCommunicationDistrictCode.notifier).state =
          docRes.officeAddress!.district ?? "0";
      ref.read(selectedCommunicationThanaCode.notifier).state =
          docRes.officeAddress!.upazillaThana ?? "0";
      ref.read(selectedCommunicationPostCode.notifier).state =
          docRes.officeAddress!.postCode ?? "0";
    }

    if (docRes.nomineeInfo != null && docRes.nomineeInfo!.preAddress != null) {
      ref.read(selectedNomineeDivisionCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.division ?? '0';
      ref.read(selectedNomineeDistrictCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.district ?? '0';
      ref.read(selectedNomineeThanaCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.upazillaThana ?? '0';
      ref.read(selectedNomineePostCode.notifier).state =
          docRes.nomineeInfo!.preAddress!.postCode ?? '0';
    }

    setState(() {});
  }
}
