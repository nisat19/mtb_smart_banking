// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/employment/view_model/employee_view_model.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final organizationText = StateProvider<String>((ref) => "");
final designationText = StateProvider<String>((ref) => "");

class EmploymentFinance extends ConsumerStatefulWidget {
  const EmploymentFinance({
    super.key,
  });

  @override
  ConsumerState<EmploymentFinance> createState() => _EmploymentFinanceState();
}

class _EmploymentFinanceState extends ConsumerState<EmploymentFinance> {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;

  final organizationController = TextEditingController();
  final designationController = TextEditingController();
  final eTinController = TextEditingController();
  final incomeController = TextEditingController();
  final avgMonthlySalesController = TextEditingController();
  final stockController = TextEditingController();
  final payableController = TextEditingController();
  final receivableController = TextEditingController();
  final avgMonthlyProfitController = TextEditingController();
  bool checkBoxState = false;

  int selectedOccupation = 1;
  int selectedProfessionCode = 0;

  String? eTINCirtName;
  String? eTinBase64Image;
  String? utilityBillBase64Image;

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
    final double screenHeight = MediaQuery.of(context).size.width;
    final professionsProvider = ref.watch(fetchProfessionsProvider);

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
                            Text(S.of(context).income_info,
                                style: textSemiLarge),
                            getTitleDivider(context, step),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (ref.read(productTypeState) ==
                                      ProductType.CARD)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        Text(
                                          S.of(context).occupation,
                                          style:
                                              textSmall.copyWith(fontSize: 12),
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Row(children: [
                                                Radio(
                                                  value: 1,
                                                  groupValue:
                                                      selectedOccupation,
                                                  onChanged: ref
                                                              .read(
                                                                  productConfigState)
                                                              .fINANCEINFOISUPDATE ==
                                                          'N'
                                                      ? null
                                                      : (int? val) {
                                                          setState(() {
                                                            selectedOccupation =
                                                                val!;
                                                          });
                                                        },
                                                ),
                                                Text(
                                                  S.of(context).profession,
                                                ),
                                              ]),
                                            ),
                                            Expanded(
                                              child: Row(children: [
                                                Radio(
                                                  value: 2,
                                                  groupValue:
                                                      selectedOccupation,
                                                  onChanged: ref
                                                              .read(
                                                                  productConfigState)
                                                              .fINANCEINFOISUPDATE ==
                                                          'N'
                                                      ? null
                                                      : (int? val) {
                                                          setState(() {
                                                            selectedOccupation =
                                                                val!;
                                                          });
                                                        },
                                                ),
                                                Text(
                                                  S.of(context).business,
                                                ),
                                              ]),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: minHeight / 2,
                                        ),
                                        FormFieldStyle(
                                          label:
                                              S.of(context).name_organization,
                                          hint: "",
                                          controller: organizationController,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          onChanged: (value) => ref
                                              .read(organizationText.notifier)
                                              .state = value,
                                          readOnly: ref
                                                  .read(productConfigState)
                                                  .fINANCEINFOISUPDATE ==
                                              'N',
                                        ),
                                      ],
                                    ),
                                  if (ref.read(productTypeState) ==
                                      ProductType.CARD)
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).designation,
                                          hint: "",
                                          controller: designationController,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          onChanged: (value) => ref
                                              .read(designationText.notifier)
                                              .state = value,
                                          readOnly: ref
                                                  .read(productConfigState)
                                                  .fINANCEINFOISUPDATE ==
                                              'N',
                                        ),
                                      ],
                                    ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  professionsProvider.when(data: (data) {
                                    List<DropdownMenuItem<int>> items =
                                        professionDropdownMenu(
                                            data, selectedOccupation);
                                    if (items.isNotEmpty) {
                                      int itemIndex = items.indexWhere((f) =>
                                          f.value == selectedProfessionCode);

                                      return CustomSelector(
                                        labelText: selectedOccupation == 1
                                            ? S.of(context).select_profesion
                                            : S.of(context).select_organization,
                                        selectedIndex:
                                            itemIndex != -1 ? itemIndex : 0,
                                        items: items,
                                        validator: (input) => input == null
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : null,
                                        onChanged: ref
                                                        .read(
                                                            productConfigState)
                                                        .fINANCEINFOISUPDATE ==
                                                    'N' &&
                                                selectedProfessionCode != 0
                                            ? null
                                            : (int? value) {
                                                setState(() {
                                                  selectedProfessionCode =
                                                      value!;
                                                });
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
                                  FormFieldStyle(
                                    label: S.of(context).monthly_income,
                                    hasBottomBorder: true,
                                    contentPadding: 0,
                                    hint: "",
                                    controller: incomeController,
                                    textInputType: TextInputType.number,
                                    validator: (input) {
                                      if (input!.isEmpty) {
                                        return S
                                            .of(context)
                                            .fieldShouldNotBeEmpty;
                                      } else if (!input
                                          .contains(RegExp(r'^[0-9]+$'))) {
                                        return S.of(context).invalidNumber;
                                      } else {
                                        return null;
                                      }
                                    },
                                    onChanged: (value) =>
                                        incomeController.text = value,
                                  ),
                                  if (ref
                                              .read(productConfigState)
                                              .fINANCETRANSACTIONISREQUIRED !=
                                          null &&
                                      ref
                                              .read(productConfigState)
                                              .fINANCETRANSACTIONISREQUIRED ==
                                          'Y')
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                            label:
                                                S.of(context).avg_monthly_sales,
                                            hasBottomBorder: true,
                                            contentPadding: 0,
                                            hint: "",
                                            controller:
                                                avgMonthlySalesController,
                                            textInputType: TextInputType.number,
                                            validator: (input) {
                                              if (input!.isNotEmpty &&
                                                  !input.contains(
                                                      RegExp(r'^[0-9]+$'))) {
                                                return S
                                                    .of(context)
                                                    .invalidNumber;
                                              } else {
                                                return null;
                                              }
                                            },
                                            onChanged: (value) =>
                                                avgMonthlySalesController.text =
                                                    value),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).stock,
                                          hint: "",
                                          controller: stockController,
                                          textInputType: TextInputType.number,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          validator: (input) {
                                            if (input!.isNotEmpty &&
                                                !input.contains(
                                                    RegExp(r'^[0-9]+$'))) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else {
                                              return null;
                                            }
                                          },
                                          onChanged: (value) =>
                                              stockController.text = value,
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).payable,
                                          hint: "",
                                          controller: payableController,
                                          textInputType: TextInputType.number,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          validator: (input) {
                                            if (input!.isNotEmpty &&
                                                !input.contains(
                                                    RegExp(r'^[0-9]+$'))) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else {
                                              return null;
                                            }
                                          },
                                          onChanged: (value) =>
                                              payableController.text = value,
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).receivable,
                                          hint: "",
                                          controller: receivableController,
                                          textInputType: TextInputType.number,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          validator: (input) {
                                            if (input!.isNotEmpty &&
                                                !input.contains(
                                                    RegExp(r'^[0-9]+$'))) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else {
                                              return null;
                                            }
                                          },
                                          onChanged: (value) =>
                                              receivableController.text = value,
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label:
                                              S.of(context).avg_monthly_profit,
                                          hint: "",
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          controller:
                                              avgMonthlyProfitController,
                                          textInputType: TextInputType.number,
                                          validator: (input) {
                                            if (input!.isNotEmpty &&
                                                !input.contains(
                                                    RegExp(r'^[0-9]+$'))) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else {
                                              return null;
                                            }
                                          },
                                          onChanged: (value) =>
                                              avgMonthlyProfitController.text =
                                                  value,
                                        ),
                                      ],
                                    ),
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
                                        value: checkBoxState,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            checkBoxState = value!;
                                          });
                                        },
                                      ),
                                      Expanded(
                                          child: Text(
                                        S.of(context).no_loan_decleration,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                        softWrap: true,
                                      ))
                                    ],
                                  ),
                                  if (ref
                                          .read(productConfigState)
                                          .tINISREQUIRED ==
                                      'Y')
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).etin_number,
                                          hint: "",
                                          controller: eTinController,
                                          textInputType: TextInputType.number,
                                          onChanged: (value) =>
                                              eTinController.text = value,
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Text(S
                                                      .of(context)
                                                      .etin_certificate),
                                                  const Spacer(),
                                                  ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                              backgroundColor:
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary),
                                                      onPressed: () async {
                                                        // FilePickerResult? result =
                                                        //     await FilePicker.platform
                                                        //         .pickFiles(
                                                        //   type: FileType.custom,
                                                        //   allowedExtensions: ['pdf'],
                                                        // );
                                                        // setState(() {
                                                        //   List<File> files = result!
                                                        //       .paths
                                                        //       .map((path) =>
                                                        //           File(path!))
                                                        //       .toList();

                                                        //   eTinBase64Image = base64Encode(
                                                        //       File(files.first
                                                        //               .absolute.path)
                                                        //           .readAsBytesSync());
                                                        //   eTINCirtName = files
                                                        //       .first.absolute.path
                                                        //       .split('/')
                                                        //       .last;
                                                        // });
                                                      },
                                                      child: Text(S
                                                          .of(context)
                                                          .choose_file)),
                                                ],
                                              ),
                                              if (eTINCirtName != null)
                                                Row(
                                                  children: [
                                                    const Text(
                                                      'Uploaded File: ',
                                                      style: textBodyBold,
                                                    ),
                                                    Text(eTINCirtName!),
                                                  ],
                                                ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: minHeight * 2,
                                        ),
                                        Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                S.of(context).utility_bill,
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                              ),
                                            ),
                                            SizedBox(
                                              height: minHeight,
                                            ),
                                            DottedBorder(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Colors.white,
                                              child: InkWell(
                                                onTap: () async {
                                                  final String result =
                                                      await AppHelper.platform
                                                          .invokeMethod(
                                                              'getCameraImage',
                                                              {'path': ''});
                                                  final data =
                                                      jsonDecode(result);
                                                  if (data['error'] != "") {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(SnackBar(
                                                            content: Text(data[
                                                                'error'])));
                                                  } else {
                                                    Uint8List? listData =
                                                        await AppHelper
                                                            .compressFile(File(
                                                                    data[
                                                                        'image'])
                                                                .readAsBytesSync());
                                                    if (listData != null) {
                                                      setState(() {
                                                        utilityBillBase64Image =
                                                            base64Encode(
                                                                listData);
                                                      });
                                                    }
                                                  }
                                                },
                                                child: utilityBillBase64Image !=
                                                        null
                                                    ? SizedBox(
                                                        height:
                                                            screenHeight / 2,
                                                        width: double.infinity,
                                                        child: Image.memory(
                                                          base64Decode(
                                                              utilityBillBase64Image!),
                                                          fit: BoxFit.cover,
                                                          errorBuilder: (context,
                                                                  error,
                                                                  stackTrace) =>
                                                              AppHelper.getDefaultPlaceHolder(
                                                                  context,
                                                                  S
                                                                      .of(context)
                                                                      .etin_certificate),
                                                        ),
                                                      )
                                                    : SizedBox(
                                                        height:
                                                            screenHeight / 2.5,
                                                        width: double.infinity,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            FaIcon(
                                                              FontAwesomeIcons
                                                                  .cameraRetro,
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.primaryAltarColor ??
                                                                  Colors.white,
                                                            ),
                                                            Text(
                                                              S
                                                                  .of(context)
                                                                  .utility_bill_optional,
                                                              style: textBody
                                                                  .copyWith(
                                                                      color: Colors
                                                                          .grey),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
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
                  onPressed: _enableSubmit && checkBoxState
                      ? () async {
                          bool connectionStatus =
                              await ConnectionStatusSingleton.getInstance()
                                  .checkConnection();
                          if (connectionStatus) {
                            // ignore: use_build_context_synchronously
                            await submitFormData(context, ref);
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

  Future<void> submitFormData(BuildContext context, WidgetRef ref) async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
          content: Text(S.of(context).fieldShouldNotBeEmpty,
              style: textBody.copyWith(color: Colors.white))));
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.showLoader(context, loader);

      PersonalDataReq data = ref.read(personalDataReqState);
      data.organizationName = organizationController.text;
      data.designation = designationController.text;
      data.occupation = "$selectedOccupation";
      data.profession = selectedProfessionCode.toString().padLeft(4, '0');
      data.eTin = eTinController.text;
      data.monthlyIncome = incomeController.text;
      data.averageMonthlySalesAmount = avgMonthlySalesController.text;
      data.stockAmount = stockController.text;
      data.totalPaybleAmount = payableController.text;
      data.totalReceivableAmount = receivableController.text;
      data.averageMonthlyProfitAmount = avgMonthlyProfitController.text;
      data.document = [
        if (eTinBase64Image != null)
          EmpDocument(docImage: eTinBase64Image, docType: 4),
        if (utilityBillBase64Image != null)
          EmpDocument(docImage: utilityBillBase64Image, docType: 10)
      ];

      UploadDocumentRes response =
          await ref.read(uploadPersonalInfoProvider(data).future);
      AppHelper.hideLoader(loader);

      if (response.globalResponse != null &&
          response.globalResponse!.isValid!) {
        if (response.data != null) {
          ref.read(personalInfoDataState.notifier).state = response.data!;
        }

        Navigator.of(context).pushNamed('/AddressDetails');
      } else {
        // ignore: use_build_context_synchronously
        AppHelper.handleExecutionFailed(context, response.globalResponse!);
      }
    }
  }

  @override
  void dispose() {
    eTinController.dispose();
    incomeController.dispose();
    super.dispose();
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    organizationController.text = ref.read(organizationText).isEmpty
        ? docRes.organizationName ?? ''
        : ref.read(organizationText);
    designationController.text = ref.read(designationText).isEmpty
        ? docRes.designation ?? ''
        : ref.read(designationText);
    selectedProfessionCode = docRes.profession == null ||
            docRes.profession == "-1" ||
            docRes.profession == "0"
        ? 0
        : int.parse(docRes.profession ?? "0");

    eTinController.text = docRes.eTin ?? '';
    incomeController.text = docRes.monthlyIncome ?? '0';
    avgMonthlySalesController.text = docRes.averageMonthlySalesAmount ?? '0';
    stockController.text = docRes.stockAmount ?? '0';
    payableController.text = docRes.totalPaybleAmount ?? '0';
    receivableController.text = docRes.totalReceivableAmount ?? '0';
    avgMonthlyProfitController.text = docRes.averageMonthlyProfitAmount ?? '0';

    if (docRes.document != null && docRes.document!.isNotEmpty) {
      for (var d in docRes.document!) {
        if (d.docType == 4) {
          setState(() {
            eTINCirtName = 'Sample E-Tin.pdf';
            eTinBase64Image = d.docImage!;
          });
        }
        if (d.docType == 10) {
          setState(() {
            utilityBillBase64Image = d.docImage;
          });
        }
      }
    }

    selectedOccupation = int.parse(docRes.occupation ?? "1");

    setState(() {});
  }
}
