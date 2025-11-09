import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/toggle_selector.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/address/view_model/address_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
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
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final address1CommunicationText = StateProvider<String>((ref) => "");
final address2CommunicationText = StateProvider<String>((ref) => "");

final selectedCommunicationDivisionCode = StateProvider<String>((ref) => "0");
final selectedCommunicationDistrictCode = StateProvider<String>((ref) => "0");
final selectedCommunicationThanaCode = StateProvider<String>((ref) => "0");
final selectedCommunicationPostCode = StateProvider<String>((ref) => "0");

class AddressCommunication extends ConsumerStatefulWidget {
  const AddressCommunication({
    super.key,
  });

  @override
  ConsumerState<AddressCommunication> createState() =>
      _AddressCommunicationState();
}

class _AddressCommunicationState extends ConsumerState<AddressCommunication>
    with ToggleStatus {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  ValueNotifier<List<bool>> preferredAddress =
      ValueNotifier([false, false, false]);
  int step = 4;
  late OverlayEntry loader;

  final address1CommunicationController = TextEditingController();
  final address2CommunicationController = TextEditingController();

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
    final divisionCommunicationProvider = ref.watch(divisionListProvider);
    final districtCommunicationProvider = ref.watch(
        districtListProvider(ref.watch(selectedCommunicationDivisionCode)));
    final thanaCommunicationProvider = ref
        .watch(thanaListProvider(ref.watch(selectedCommunicationDistrictCode)));
    final postCommunicationProvider =
        ref.watch(postListProvider(ref.watch(selectedCommunicationThanaCode)));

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
                                S.of(context).office_address,
                                style: textMedium.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                height: minHeight / 2,
                              ),
                              Column(
                                children: [
                                  if (ref
                                          .read(productConfigState)
                                          .oFFICEADDRESSISUPDATE ==
                                      'Y')
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S
                                              .of(context)
                                              .preffered_office_address,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        SizedBox(
                                          height: minHeight / 2,
                                        ),
                                        ValueListenableBuilder(
                                          valueListenable: preferredAddress,
                                          builder: (BuildContext context,
                                                  List<bool> val,
                                                  Widget? child) =>
                                              ToggleSelector(
                                                  screenWidth:
                                                      SizeConfig.screenWidth,
                                                  toggleStatus: this,
                                                  toggleType: ToggleType
                                                      .preferredAddress,
                                                  isSelected:
                                                      preferredAddress.value,
                                                  textList: [
                                                S.of(context).none,
                                                S.of(context).present,
                                                S.of(context).permanent
                                              ]),
                                        ),
                                      ],
                                    ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                    controller: address1CommunicationController,
                                    onChanged: (value) {
                                      ref
                                          .read(address1CommunicationText
                                              .notifier)
                                          .state = value;
                                    },
                                    textInputType: TextInputType.multiline,
                                    label: S.of(context).village_town,
                                    hint: "",
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    maxLines: 0,
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    readOnly: ref
                                            .read(productConfigState)
                                            .oFFICEADDRESSISUPDATE ==
                                        'N',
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
                                    controller: address2CommunicationController,
                                    onChanged: (value) {
                                      ref
                                          .read(address2CommunicationText
                                              .notifier)
                                          .state = value;
                                    },
                                    textInputType: TextInputType.multiline,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    label: S.of(context).sector_union,
                                    hint: "",
                                    maxLines: 0,
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    readOnly: ref
                                            .read(productConfigState)
                                            .oFFICEADDRESSISUPDATE ==
                                        'N',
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
                                  divisionCommunicationProvider.when(data:
                                      (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedCommunicationDivisionCode)));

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
                                        onChanged: ref
                                                    .read(productConfigState)
                                                    .oFFICEADDRESSISUPDATE ==
                                                'N'
                                            ? null
                                            : (int? value) {
                                                String code = value
                                                    .toString()
                                                    .padLeft(3, '0');
                                                ref
                                                    .read(
                                                        selectedCommunicationDivisionCode
                                                            .notifier)
                                                    .state = code;
                                                ref
                                                    .read(
                                                        selectedCommunicationDistrictCode
                                                            .notifier)
                                                    .state = "0";
                                                ref
                                                    .read(
                                                        selectedCommunicationThanaCode
                                                            .notifier)
                                                    .state = "0";
                                                ref
                                                    .read(
                                                        selectedCommunicationPostCode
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
                                  districtCommunicationProvider.when(data:
                                      (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedCommunicationDistrictCode)));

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
                                        onChanged: ref
                                                    .read(productConfigState)
                                                    .oFFICEADDRESSISUPDATE ==
                                                'N'
                                            ? null
                                            : (int? value) {
                                                String code = value
                                                    .toString()
                                                    .padLeft(3, '0');
                                                ref
                                                    .read(
                                                        selectedCommunicationDistrictCode
                                                            .notifier)
                                                    .state = code;
                                                ref
                                                    .read(
                                                        selectedCommunicationThanaCode
                                                            .notifier)
                                                    .state = "0";
                                                ref
                                                    .read(
                                                        selectedCommunicationPostCode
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
                                  thanaCommunicationProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.watch(
                                              selectedCommunicationThanaCode)));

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
                                        onChanged: ref
                                                    .read(productConfigState)
                                                    .oFFICEADDRESSISUPDATE ==
                                                'N'
                                            ? null
                                            : (int? value) {
                                                String code = value
                                                    .toString()
                                                    .padLeft(3, '0');
                                                ref
                                                    .read(
                                                        selectedCommunicationThanaCode
                                                            .notifier)
                                                    .state = code;
                                                ref
                                                    .read(
                                                        selectedCommunicationPostCode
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
                                  postCommunicationProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        CommonWidget.of(context)
                                            .codeBasedDropdownMenu(data);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value ==
                                          int.parse(ref.read(
                                              selectedCommunicationPostCode)));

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
                                        onChanged: ref
                                                    .read(productConfigState)
                                                    .oFFICEADDRESSISUPDATE ==
                                                'N'
                                            ? null
                                            : (int? value) {
                                                String code = value
                                                    .toString()
                                                    .padLeft(3, '0');
                                                ref
                                                    .read(
                                                        selectedCommunicationPostCode
                                                            .notifier)
                                                    .state = code;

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
    AppHelper.showLoader(context, loader);

    PresentAddress comInfo = PresentAddress(
        adrressLine1: address1CommunicationController.text,
        adrressLine2: address2CommunicationController.text,
        postCode: ref.read(selectedCommunicationPostCode),
        division: ref.read(selectedCommunicationDivisionCode),
        district: ref.read(selectedCommunicationDistrictCode),
        upazillaThana: ref.read(selectedCommunicationThanaCode),
        country: "BD");

    AddressInfoData data = ref.read(addressInfoDataState);
    data.officeAddress = comInfo;

    UploadDocumentRes response =
        await ref.read(addressInfoProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.data != null) {
        ref.read(personalInfoDataState.notifier).state = response.data!;
      }

      Navigator.of(context).pushNamed('/OtherFacilities');
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.handleExecutionFailed(context, response.globalResponse!);
    }
  }

  @override
  void dispose() {
    preferredAddress.dispose();
    address1CommunicationController.dispose();
    address2CommunicationController.dispose();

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

        if (preferredAddress.value.first) {
          resetDataSet();
        } else {
          updateDataSet(!preferredAddress.value.last);
        }
        break;
      default:
        break;
    }
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);

    if (docRes.officeAddress != null) {
      address1CommunicationController.text =
          docRes.officeAddress!.adrressLine1 ?? "";
      address2CommunicationController.text =
          docRes.officeAddress!.adrressLine2 ?? "";
      ref.read(selectedCommunicationDivisionCode.notifier).state =
          docRes.officeAddress!.division ?? "0";
      ref.read(selectedCommunicationDistrictCode.notifier).state =
          docRes.officeAddress!.district ?? "0";
      ref.read(selectedCommunicationThanaCode.notifier).state =
          docRes.officeAddress!.upazillaThana ?? "0";
      ref.read(selectedCommunicationPostCode.notifier).state =
          docRes.officeAddress!.postCode ?? "0";
    }
    setState(() {});
  }

  void updateDataSet(bool isPresentAddress) {
    AddressInfoData data = ref.read(addressInfoDataState);

    if (data.permanentAddress != null) {
      address1CommunicationController.text = isPresentAddress
          ? data.presentAddress!.adrressLine1!
          : data.permanentAddress!.adrressLine1!;
      address2CommunicationController.text = isPresentAddress
          ? data.presentAddress!.adrressLine2!
          : data.permanentAddress!.adrressLine2!;
      ref.read(selectedCommunicationDivisionCode.notifier).state =
          isPresentAddress
              ? data.presentAddress!.division!
              : data.permanentAddress!.division!;
      ref.read(selectedCommunicationDistrictCode.notifier).state =
          isPresentAddress
              ? data.presentAddress!.district!
              : data.permanentAddress!.district!;
      ref.read(selectedCommunicationThanaCode.notifier).state = isPresentAddress
          ? data.presentAddress!.upazillaThana!
          : data.permanentAddress!.upazillaThana!;
      ref.read(selectedCommunicationPostCode.notifier).state = isPresentAddress
          ? data.presentAddress!.postCode!
          : data.permanentAddress!.postCode!;
    }
  }

  void resetDataSet() {
    AddressInfoData data = ref.read(addressInfoDataState);

    if (data.permanentAddress != null) {
      address1CommunicationController.text = "";
      address2CommunicationController.text = "";
      ref.read(selectedCommunicationDivisionCode.notifier).state = "0";
      ref.read(selectedCommunicationDistrictCode.notifier).state = "0";
      ref.read(selectedCommunicationThanaCode.notifier).state = "0";
      ref.read(selectedCommunicationPostCode.notifier).state = "0";
    }
  }
}
