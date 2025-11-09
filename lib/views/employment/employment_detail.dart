// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final nameText = StateProvider<String>((ref) => "");
final dobText = StateProvider<String>((ref) => "");
final nidText = StateProvider<String>((ref) => "");
final fatherNameText = StateProvider<String>((ref) => "");
final motherNameText = StateProvider<String>((ref) => "");
final spouseNameText = StateProvider<String>((ref) => "");
final eTinText = StateProvider<String>((ref) => "");
final incomeText = StateProvider<String>((ref) => "");

class EmploymentDetail extends ConsumerStatefulWidget {
  const EmploymentDetail({
    super.key,
  });

  @override
  ConsumerState<EmploymentDetail> createState() => _EmploymentDetailState();
}

class _EmploymentDetailState extends ConsumerState<EmploymentDetail>
    with ToggleStatus {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  ValueNotifier<List<bool>> isSelected = ValueNotifier([true, false]);
  ValueNotifier<List<bool>> isOccupation = ValueNotifier([true, false]);

  String? occupation;
  late OverlayEntry loader;

  final nameController = TextEditingController();
  final nidController = TextEditingController();
  final dobController = TextEditingController();
  final fatherController = TextEditingController();
  final motherController = TextEditingController();
  final spouseController = TextEditingController();
  bool checkBoxState = false;

  int step = 3;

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
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                onChanged: () => setState(() => _enableSubmit =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.of(context).employment_detail,
                                style: textSemiLarge),
                            getTitleDivider(context, step),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    S.of(context).gender,
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary),
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  // ValueListenableBuilder(
                                  //   valueListenable: isSelected,
                                  //   builder: (BuildContext context,
                                  //           List<bool> val, Widget? child) =>
                                  //       ToggleSelector(
                                  //           screenWidth: SizeConfig.screenWidth,
                                  //           toggleStatus: this,
                                  //           toggleType: ToggleType.gender,
                                  //           isSelected: isSelected.value,
                                  //           textList: genderList),
                                  // ),
                                  Text(ref.read(personalInfoDataState).gender !=
                                          null
                                      ? ref
                                          .read(personalInfoDataState)
                                          .gender!
                                          .toUpperCase()
                                      : '-'),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                    label: S.of(context).customer_name,
                                    hint: "",
                                    controller: nameController,
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    readOnly: true,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    onChanged: (value) => ref
                                        .read(nameText.notifier)
                                        .state = value,
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                    textInputType: TextInputType.datetime,
                                    controller: dobController,
                                    label: S.of(context).date_birth,
                                    hint: "",
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    readOnly: true,
                                    onTap: () {
                                      // _executeCalender();
                                    },
                                    onChanged: (value) => ref
                                        .read(dobText.notifier)
                                        .state = value,
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                    controller: nidController,
                                    label: S.of(context).nid_card,
                                    textInputType: TextInputType.number,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    readOnly: true,
                                    onChanged: (value) => ref
                                        .read(nidText.notifier)
                                        .state = value,
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                      label: S.of(context).father_name,
                                      hint: "",
                                      controller: fatherController,
                                      hasBottomBorder: true,
                                      contentPadding: 0,
                                      validator: (input) => input!.isEmpty
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (value) => ref
                                          .read(fatherNameText.notifier)
                                          .state = value,
                                      suffixIcon: Icon(Icons.edit)),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                      label: S.of(context).mother_name,
                                      hasBottomBorder: true,
                                      contentPadding: 0,
                                      hint: "",
                                      controller: motherController,
                                      validator: (input) => input!.isEmpty
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                      onChanged: (value) => ref
                                          .read(motherNameText.notifier)
                                          .state = value,
                                      suffixIcon: Icon(Icons.edit)),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  FormFieldStyle(
                                    controller: spouseController,
                                    label: S.of(context).spouse_name,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
                                    onChanged: (value) => ref
                                        .read(spouseNameText.notifier)
                                        .state = value,
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  Row(
                                    children: [
                                      Checkbox(
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        value: checkBoxState,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            checkBoxState = value!;
                                          });
                                        },
                                      ),
                                      Expanded(
                                          child: Text(
                                        S.of(context).spelling_check,
                                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        softWrap: true,
                                      ))
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: minHeight / 2,
                            ),
                          ]),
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
                  isDefault: false,
                  text: S.of(context).cancel,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
              Expanded(
                child: CustomButton(
                  onPressed: checkBoxState && _enableSubmit
                      ? () async {
                          await submitFormData(context, ref);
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

  Future<void> submitFormData(BuildContext context, WidgetRef ref) async {
    if (await ConnectionStatusSingleton.getInstance().checkConnection()) {
      PersonalDataReq data = PersonalDataReq(
          stepperId: '$step',
          fatherName: fatherController.text,
          motherName: motherController.text,
          spouseName: spouseController.text,
          gender: isSelected.value.first == true ? 'male' : 'female',
          organizationName: "",
          profession: "",
          designation: "",
          loanLimitAmount: ref.read(loanOpeningAmountState));

      ref.read(personalDataReqState.notifier).state = data;
      Navigator.of(context).pushNamed('/EmploymentFinance');
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.showSnackbar(context, S.of(context).no_internet);
    }
  }

  @override
  void dispose() {
    isSelected.dispose();
    nameController.dispose();
    dobController.dispose();
    isOccupation.dispose();
    nidController.dispose();
    fatherController.dispose();
    motherController.dispose();
    spouseController.dispose();
    super.dispose();
  }

  @override
  void updateStatus(int index, ToggleType toggleType) {
    switch (toggleType) {
      case ToggleType.occupation:
        setState(() {
          for (int indexBtn = 0;
              indexBtn < isOccupation.value.length;
              indexBtn++) {
            if (indexBtn == index) {
              isOccupation.value[indexBtn] = true;
            } else {
              isOccupation.value[indexBtn] = false;
            }
          }
        });
        break;
      default:
        setState(() {
          for (int indexBtn = 0;
              indexBtn < isSelected.value.length;
              indexBtn++) {
            if (indexBtn == index) {
              isSelected.value[indexBtn] = true;
            } else {
              isSelected.value[indexBtn] = false;
            }
          }
        });
        break;
    }
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    nameController.text =
        ref.read(nameText).isEmpty ? docRes.name ?? '' : ref.read(nameText);
    dobController.text = ref.read(dobText).isEmpty
        ? docRes.dOB != null
            ? docRes.dOB!.split(" ")[0]
            : ''
        : ref.read(dobText);
    if (docRes.gender != null) {
      int index = 0;
      if (docRes.gender == 'female') {
        index = 1;
      }
      for (int indexBtn = 0; indexBtn < isSelected.value.length; indexBtn++) {
        if (indexBtn == index) {
          isSelected.value[indexBtn] = true;
        } else {
          isSelected.value[indexBtn] = false;
        }
      }
    }

    nidController.text =
        ref.read(nidText).isEmpty ? docRes.nID ?? '' : ref.read(nidText);
    fatherController.text = ref.read(fatherNameText).isEmpty
        ? docRes.fatherName ?? ''
        : ref.read(fatherNameText);
    motherController.text = ref.read(motherNameText).isEmpty
        ? docRes.motherName ?? ''
        : ref.read(motherNameText);
    spouseController.text = ref.read(spouseNameText).isEmpty
        ? docRes.spouseName ?? ''
        : ref.read(spouseNameText);

    setState(() {});
  }
}
