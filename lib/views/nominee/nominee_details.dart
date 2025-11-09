// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/constant.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';
import 'package:mtb_smart_banking/views/nominee/view_model/nominee_view_model.dart';

final relationState = StateProvider<String>((ref) => "0");

// ignore: must_be_immutable
class NomineeDetails extends ConsumerStatefulWidget {
  const NomineeDetails({
    super.key,
  });

  @override
  ConsumerState<NomineeDetails> createState() => _NomineeDetailsState();
}

class _NomineeDetailsState extends ConsumerState<NomineeDetails>
    with ToggleStatus {
  // ValueNotifier<List<bool>> accHolderNotifier = ValueNotifier([false, true]);

  String acHolder = "";
  int docType = 0;

  List<CommonModel> documentTypes = [
    CommonModel(id: 0, name: 'NID/Smart Card'),
  ];

  int step = 7;
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;

  String gender = 'FEMALE';
  final nameController = TextEditingController();
  final nidController = TextEditingController();
  final mobController = TextEditingController();
  final fatherController = TextEditingController();
  final motherController = TextEditingController();
  final dateController = TextEditingController();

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
    final relationProvider = ref.watch(relationListProvider);
    SizeConfig().init(context);

    return Scaffold(
      appBar: getAppbar(context, step, true, ref),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).gender,
                              style: textSmall.copyWith(
                                  color: Theme.of(context).colorScheme.primary),
                            ),
                            Text(gender.toUpperCase()),
                            SizedBox(
                              height: minHeight,
                            ),
                            FormFieldStyle(
                              label: S.of(context).name,
                              hint: "",
                              controller: nameController,
                              hasBottomBorder: true,
                              contentPadding: 0,
                              validator: (input) => input!.isEmpty
                                  ? S.of(context).fieldShouldNotBeEmpty
                                  : null,
                              readOnly: true,
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            FormFieldStyle(
                              label: S.of(context).father_name,
                              controller: fatherController,
                              hasBottomBorder: true,
                              contentPadding: 0,
                              hint: "",
                              validator: (input) => input!.isEmpty
                                  ? S.of(context).fieldShouldNotBeEmpty
                                  : null,
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            FormFieldStyle(
                              label: S.of(context).mother_name,
                              controller: motherController,
                              hasBottomBorder: true,
                              contentPadding: 0,
                              hint: "",
                              validator: (input) => input!.isEmpty
                                  ? S.of(context).fieldShouldNotBeEmpty
                                  : null,
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            FormFieldStyle(
                              textInputType: TextInputType.datetime,
                              controller: dateController,
                              label: S.of(context).date_birth,
                              hint: "",
                              hasBottomBorder: true,
                              contentPadding: 0,
                              validator: (input) => input!.isEmpty
                                  ? S.of(context).fieldShouldNotBeEmpty
                                  : null,
                              readOnly: true,
                              // onTap: () async {
                              //     final today = DateTime.now();
                              //     DateFormat dateFormat = DateFormat("dd/MM/yyyy", "en_US");

                              //   DateTime? pickedDate = await showDatePicker(
                              //     context: context,
                              //     initialDate: dateController.text.isNotEmpty ? dateFormat.parse(dateController.text) : DateTime(today.year - 18, today.month, today.day + 1),
                              //     firstDate: DateTime(1900),
                              //     lastDate: DateTime.now(),
                              //     builder:
                              //         (BuildContext context, Widget? child) {
                              //       return Theme(
                              //         data: ThemeData(
                              //           primarySwatch: Colors.grey,
                              //           splashColor: Colors.black,
                              //           textTheme: const TextTheme(
                              //             titleMedium:
                              //                 TextStyle(color: Colors.black),
                              //             labelLarge:
                              //                 TextStyle(color: Colors.black),
                              //           ),
                              //           colorScheme: ColorScheme.light(
                              //             primary: Theme.of(context).colorScheme.primary,
                              //             primaryContainer: Colors.black,
                              //             secondaryContainer: Colors.black,
                              //             onSecondary: Colors.black,
                              //             onPrimary: Colors.white,
                              //             surface: Colors.black,
                              //             onSurface: Colors.black,
                              //             secondary: Colors.black,
                              //           ),
                              //           dialogBackgroundColor: Colors.white,
                              //         ),
                              //         child: child ?? Text(""),
                              //       );
                              //     },
                              //   );
                              //   if (pickedDate != null) {
                              //     String formattedDate =
                              //         DateFormat('MM/dd/yyyy')
                              //             .format(pickedDate);
                              //     setState(() {
                              //       dateController.text = formattedDate;
                              //     });
                              //   } else {
                              //     Text(S.of(context).noDatePicked);
                              //   }
                              // },
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            FormFieldStyle(
                              controller: mobController,
                              inputFormatters: [
                                maskFormate,
                                LengthLimitingTextInputFormatter(19),
                              ],
                              label: S.of(context).mobileNumber,
                              hint: "+880 ___ ___ __ __",
                              hasBottomBorder: true,
                              contentPadding: 0,
                              textInputType: TextInputType.number,
                              validator: (input) => input!.isEmpty
                                  ? S.of(context).fieldShouldNotBeEmpty
                                  : input.length < 19
                                      ? S.of(context).invalidNumber
                                      : null,
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            relationProvider.when(data: (data) {
                              if (data.isNotEmpty) {
                                List<DropdownMenuItem<int>> items =
                                    relationDropdownMenu(data);
                                int itemIndex = items.indexWhere((f) =>
                                    f.value ==
                                    int.parse(ref.read(relationState)));
                                return CustomSelector(
                                  labelText: S.of(context).relationship_type,
                                  selectedIndex:
                                      itemIndex != -1 ? itemIndex : 0,
                                  items: items,
                                  validator: (input) =>
                                      ref.read(relationState).isEmpty
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                  onChanged: (int? value) {
                                    String code =
                                        value.toString().padLeft(3, '0');
                                    ref.read(relationState.notifier).state =
                                        code;
                                  },
                                );
                              } else {
                                return Text(S.of(context).failed_load_info);
                              }
                            }, error: (Object error, StackTrace stackTrace) {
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
                            if (docType == 0)
                              Wrap(
                                children: [
                                  FormFieldStyle(
                                    controller: nidController,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    label: S.of(context).nominee_nid,
                                    hint: "___ ___ ____",
                                    readOnly: true,
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    textInputType: TextInputType.number,
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                ],
                              ),
                            SizedBox(
                              height: minHeight,
                            ),
                            // Align(
                            //   alignment: Alignment.centerLeft,
                            //   child: Text(S.of(context).nominee_ac_mtb,
                            //       style: textBody),
                            // ),
                            // SizedBox(
                            //   height: minHeight / 2,
                            // ),
                            // ValueListenableBuilder(
                            //   valueListenable: accHolderNotifier,
                            //   builder: (BuildContext context, List<bool> val,
                            //           Widget? child) =>
                            //       ToggleSelector(
                            //           screenWidth: SizeConfig.screenWidth,
                            //           toggleStatus: this,
                            //           toggleType: ToggleType.nomineeAccHolder,
                            //           isSelected: accHolderNotifier.value,
                            //           textList: textList),
                            // ),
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
    data.nomineeInfo = NomineeInfo(
      name: nameController.text,
      fatherName: fatherController.text,
      motherName: motherController.text,
      dOB: dateController.text,
      mobile: mobController.text,
      relation: ref.read(relationState),
      sharePercent: "100",
      nID: nidController.text,
      gender: gender,
    );

    ref.read(nomineeInfoDataState.notifier).state = data;

    Navigator.of(context).pushNamed('/NomineePhoto');
  }

  @override
  void dispose() {
    // accHolderNotifier.dispose();
    super.dispose();
  }

  @override
  void updateStatus(int index, ToggleType toggleType) {
    switch (toggleType) {
      // case ToggleType.nomineeAccHolder:
      //   setState(() {
      //     for (int indexBtn = 0;
      //         indexBtn < accHolderNotifier.value.length;
      //         indexBtn++) {
      //       if (indexBtn == index) {
      //         accHolderNotifier.value[indexBtn] = true;
      //       } else {
      //         accHolderNotifier.value[indexBtn] = false;
      //       }
      //     }
      //   });
      //   acHolder = accHolderNotifier.value[index] ? 'Y' : 'N';
      //   break;
      case ToggleType.gender:
        break;
      default:
        break;
    }
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    NIDResData nidRes = ref.read(nomineeNIDDataState);
    nameController.text = nidRes.nameEn ?? '';
    fatherController.text = nidRes.fatherEn ?? '';
    motherController.text = nidRes.motherEn ?? '';
    dateController.text = nidRes.dob != null ? nidRes.dob!.split(" ")[0] : '';
    nidController.text = nidRes.nationalId ?? '';
    mobController.text =
        docRes.nomineeInfo != null ? docRes.nomineeInfo!.mobile ?? '' : "";
    ref.read(relationState.notifier).state =
        docRes.nomineeInfo != null ? docRes.nomineeInfo!.relation ?? '0' : '0';
    gender = nidRes.gender!;
    setState(() {});
  }
}
