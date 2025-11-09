import 'dart:convert';
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/dynamic_form/model/dynamic_form_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/constant.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/string_selector.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/dynamic_form/view_model/dynamic_form_view_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class DynamicFormView extends ConsumerStatefulWidget {
  // Type, Title
  Tuple2<String, String> service;
  DynamicFormView({super.key, required this.service});

  @override
  ConsumerState<DynamicFormView> createState() => _DynamicFormViewState();
}

class _DynamicFormViewState extends ConsumerState<DynamicFormView>
    with
        FileSourceCallBack,
        SourceDestinationCallbacks,
        CardSelectionCallback,
        AccountSelectionCallback,
        OTPInputWidgetCallback {
  List<dynamic>? _dataArray;
  final List<String> keyAry = [];
  final _formKey = GlobalKey<FormState>();

  late OverlayEntry loader;
  final dateController = TextEditingController();
  final studentIDController = TextEditingController();
  int studentIDIndex = 0;
  bool isFormLoaded = false;
  String selectionGrp = "";
  String base64Image = "";
  String base64ImageValidationMsg = "";
  bool fileRequired = false;
  bool accountRequired = false;
  bool cardRequired = false;
  String sourceType = '';
  String sourceAccCardNo = '';
  DynamicViewRespData? viewRespData;
  String appSignature = '';
  String userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    final institueDetailProvider =
        ref.watch(dynamicFormViewProvider(widget.service.item1));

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
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, widget.service.item2, false),
            Expanded(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: minHeight,
                                ),
                                institueDetailProvider.when(data: (data) {
                                  if (data.globalResponse!.isValid! &&
                                      data.data != null &&
                                      data.data!.inputFields!.isNotEmpty) {
                                    if (_dataArray == null ||
                                        _dataArray!.isEmpty) {
                                      _dataArray = List.filled(
                                          data.data!.inputFields!.length, null);
                                    }

                                    setState(() {
                                      isFormLoaded = true;
                                      viewRespData = data.data!;
                                    });
                                    return Column(
                                      children: [
                                        widgetTitleBold(context, "Information"),
                                        myFormType(data.data!.inputFields!),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        // paymentHistory(data.data!.paymentSummary)
                                      ],
                                    );
                                  } else {
                                    return noDataFoundWidget(
                                        context,
                                        data.globalResponse != null &&
                                                data.globalResponse!
                                                        .executionMessage !=
                                                    null
                                            ? data.globalResponse!
                                                .executionMessage!
                                            : S.of(context).failed_load_info);
                                  }
                                }, error:
                                    (Object error, StackTrace stackTrace) {
                                  return noDataFoundWidget(
                                      context, S.of(context).failed_load_info);
                                }, loading: () {
                                  return Center(
                                      child: Lottie.asset(
                                          "assets/json/ic_mtb_loader.json",
                                          height: 150.0));
                                }),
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
                            onPressed: isFormLoaded
                                ? () {
                                    // if (fileRequired & base64Image.isEmpty) {
                                    //   showCustomSnackBar(
                                    //       context, base64ImageValidationMsg,
                                    //       isError: true);
                                    // } else
                                    if (viewRespData != null &&
                                        _formKey.currentState != null &&
                                        _formKey.currentState!.validate()) {
                                      submitForm(false);
                                    } else {
                                      showCustomSnackBar(context,
                                          S.of(context).invalidFormValue,
                                          isError: true);
                                    }
                                  }
                                : null,
                            text: S.of(context).next,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget myFormType(List<InputFields> data) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: data.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        keyAry.add(data[index].fieldName!);
        if (data[index].fieldName!.toUpperCase() == "STUDENTID" ||
            data[index].fieldName!.toUpperCase() == "BILLNO") {
          studentIDIndex = index;
        }
        // if (data[index].visibility == false) {
        //   return Container();
        // }
        switch (data[index].type) {
          case "AccountCard":
            accountRequired = data[index].required ?? false;
            return SourceDestinationAccountCardSelectionWidget(
              sourceOrDestination: SourceOrDestination.source,
              sourceDestinationCallbacks: this,
              transactionType: 'FAST_FUND',
              values: data[index].values,
              index: index,
            );
          case "Card":
            cardRequired = data[index].required ?? false;
            return CardSelectionWidget(
              cardSelectionCallback: this,
              sourceOrDestination: SourceOrDestination.destination,
              isLoadCardDetails: false,
              cardFor: data[index].accept!,
              title: data[index].label!,
              index: index,
            );
          case "Account":
            accountRequired = data[index].required ?? false;
            return SourceAccountSelectionWidget(
              accountSelectionCallback: this,
              sourceOrDestination: SourceOrDestination.source,
              sourceType: data[index].accept ?? "Account",
              title: data[index].label ?? "Account",
              showBalance: false,
              index: index,
            );
          case "Dropdown":
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: CustomStyle.of(context).getCBoxdecortion(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: StringSelector(
                  initValue: S.of(context).select,
                  labelText: data[index].label!,
                  items: generateDropdownItems(data[index]
                      .values!
                      .map((e) => SelectionModel(
                          value: e.itemValue!, name: e.itemText!))
                      .toList()),
                  onChanged: (String? value) {
                    _onUpdate(index, '$value');
                  },
                  validator: (value) =>
                      value == null ? S.of(context).field_required : null,
                ),
              ),
            );
          case "Number":
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                padding: const EdgeInsets.all(8.0),
                decoration: CustomStyle.of(context).getCBoxdecortion(),
                child: FormFieldStyle(
                  label: data[index].label!,
                  hint: data[index].label!,
                  contentPadding: 0,
                  validator: (input) {
                    if (data[index].required!) {
                      if (input!.isEmpty) {
                        return S.of(context).fieldShouldNotBeEmpty;
                      } else if (!input
                          .hasDynamicValidate(data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    } else {
                      if (input!.isNotEmpty &&
                          !input.hasDynamicValidate(
                              data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    }
                  },
                  textInputType: TextInputType.number,
                  onChanged: (value) {
                    _onUpdate(index, value);
                  },
                ),
              ),
            );
          case "Date":
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: CustomStyle.of(context).getCBoxdecortion(),
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: FormFieldStyle(
                  label: data[index].label!,
                  hint: data[index].label!,
                  controller: dateController,
                  contentPadding: 0,
                  hasBottomBorder: true,
                  validator: (input) {
                    if (data[index].required!) {
                      if (input!.isEmpty) {
                        return S.of(context).fieldShouldNotBeEmpty;
                      } else if (!input
                          .hasDynamicValidate(data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    } else {
                      if (input!.isNotEmpty &&
                          !input.hasDynamicValidate(
                              data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    }
                  },
                  textInputType: TextInputType.datetime,
                  readOnly: true,
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                      builder: (BuildContext context, Widget? child) {
                        return Theme(
                          data: ThemeData(
                              primaryColor:
                                  Theme.of(context).colorScheme.primary,
                              colorScheme: ColorScheme.light(
                                  primary:
                                      Theme.of(context).colorScheme.primary),
                              buttonTheme: const ButtonThemeData(
                                  textTheme: ButtonTextTheme.primary)

                              // primarySwatch: Colors.grey,
                              // splashColor: Colors.black,
                              // textTheme: const TextTheme(
                              //   titleMedium: TextStyle(color: Colors.black),
                              //   labelLarge: TextStyle(color: Colors.black),
                              // ),
                              // colorScheme: ColorScheme.light(
                              //   primary: Theme.of(context).colorScheme.primary,
                              //   primaryContainer: Theme.of(context).colorScheme.primary,
                              //   secondaryContainer: Theme.of(context).colorScheme.primary,
                              //   onSecondary: Colors.black,
                              //   onPrimary: Colors.white,
                              //   surface: Colors.black,
                              //   onSurface: Colors.black,
                              //   secondary: Colors.black,
                              // ),
                              // dialogBackgroundColor: Colors.white,
                              ),
                          child: child ?? const Text(""),
                        );
                      },
                    );
                    if (pickedDate != null) {
                      String formattedDate =
                          DateFormat('dd-MM-yyyy', "en_US").format(pickedDate);
                      _onUpdate(index, formattedDate);
                      setState(() {
                        dateController.text = formattedDate;
                      });
                    } else {
                      showCustomSnackBar(context, S.of(context).noDatePicked);
                    }
                  },
                ),
              ),
            );
          case "Selection":
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data[index].label!,
                    style: textMedium.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary)),
                SizedBox(
                  height: minHeight / 2,
                ),
                if (data[index].values != null &&
                    data[index].values!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: data[index]
                        .values!
                        .map((e) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                onTap: () {
                                  _onUpdate(index, e.itemValue!);
                                  setState(() {
                                    selectionGrp = e.itemValue!;
                                  });
                                },
                                child: Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: minHeight / 2,
                                            ),
                                            if (e.container != null &&
                                                e.container!.isNotEmpty)
                                              ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemCount:
                                                      e.container!.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    return Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                            e.container!
                                                                .elementAt(
                                                                    index)
                                                                .itemText!,
                                                            style: e.container!
                                                                        .elementAt(
                                                                            index)
                                                                        .itemType ==
                                                                    "header"
                                                                ? textBodyBold
                                                                : textBody),
                                                        // if (e.container!
                                                        //         .elementAt(index)
                                                        //         .itemType! ==
                                                        //     "line")
                                                        //   Divider(
                                                        //     color: hexStringToColor(e
                                                        //         .container!
                                                        //         .elementAt(index)
                                                        //         .color!),
                                                        //   ),
                                                        if (e.container![index]
                                                                    .childItems !=
                                                                null &&
                                                            e
                                                                .container![
                                                                    index]
                                                                .childItems!
                                                                .isNotEmpty)
                                                          ListView.builder(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              physics:
                                                                  const NeverScrollableScrollPhysics(),
                                                              shrinkWrap: true,
                                                              itemCount: e
                                                                  .container![
                                                                      index]
                                                                  .childItems!
                                                                  .length,
                                                              itemBuilder:
                                                                  (context, i) {
                                                                return Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          4.0),
                                                                  child: Row(
                                                                    children: [
                                                                      const Icon(
                                                                        FontAwesomeIcons
                                                                            .check,
                                                                        size:
                                                                            15,
                                                                      ),
                                                                      SizedBox(
                                                                        width:
                                                                            minHeight /
                                                                                2,
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(e
                                                                            .container![index]
                                                                            .childItems!
                                                                            .elementAt(i)
                                                                            .itemText!),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                );
                                                              })
                                                      ],
                                                    );
                                                  })
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: Radio<String>(
                                          value: e.itemValue!,
                                          groupValue: selectionGrp,
                                          onChanged: null,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ))
                        .toList(),
                  )
              ],
            );
          case "Text":
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: CustomStyle.of(context).getCBoxdecortion(),
                padding: const EdgeInsets.all(8.0),
                child: FormFieldStyle(
                  label: data[index].label!,
                  hint: data[index].label!,
                  hasBottomBorder: true,
                  contentPadding: 0,
                  controller: data[index].fieldName!.toUpperCase() ==
                              "STUDENTID" ||
                          data[index].fieldName!.toUpperCase() == "BILLNO" ||
                          data[index].fieldName!.toUpperCase() == "CUSTOMERNO"
                      ? studentIDController
                      : null,
                  validator: (input) {
                    if (data[index].required!) {
                      if (input!.isEmpty) {
                        return S.of(context).fieldShouldNotBeEmpty;
                      } else if (!input
                          .hasDynamicValidate(data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    } else {
                      if (input!.isNotEmpty &&
                          !input.hasDynamicValidate(
                              data[index].validationRule!)) {
                        return data[index].validationFailedMessage!;
                      } else {
                        return null;
                      }
                    }
                  },
                  onChanged: (value) {
                    _onUpdate(index, value);
                  },
                ),
              ),
            );
          case "Upload":
            base64ImageValidationMsg =
                data[index].validationFailedMessage ?? "";
            fileRequired = data[index].required ?? false;
            final double screenHeight = MediaQuery.of(context).size.width;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(data[index].label!,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary)),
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
                        showAlertDialog(context, index, this);
                      },
                      child: base64Image.isNotEmpty
                          ? SizedBox(
                              height: screenHeight,
                              width: double.infinity,
                              child: base64Image.contains("http")
                                  ? AppHelper.of(context)
                                      .getNetworkImage(base64Image)
                                  : Image.memory(
                                      base64Decode(base64Image),
                                      // width: SizeConfig.screenWidth - 100,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              AppHelper.getDefaultPlaceHolder(
                                                  context, data[index].label!),
                                    ))
                          : SizedBox(
                              height: screenHeight,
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
                                ],
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            );
          case "Label":
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(data[index].label!),
            );
          default:
            _onUpdate(index, data[index].label!);
            return Container();
        }
      },
      separatorBuilder: (BuildContext context, int index) {
        return const SizedBox(height: 10);
      },
    );
  }

  packageDetail(ContainerData data) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: singleBoxDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.itemText!,
            style: textLarge.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          Text(
            data.itemText!,
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: Row(
          //     children: [
          //       if (data.price != data.discountPrice)
          //         Padding(
          //           padding: const EdgeInsets.only(right: 8.0),
          //           child: Text(
          //             "BDT ${data.discountPrice!}",
          //             style: textLarge.copyWith(
          //                 decoration: TextDecoration.lineThrough),
          //           ),
          //         ),
          //       Text("BDT ${data.price!}", style: textLarge),
          //     ],
          //   ),
          // ),
          if (data.childItems != null && data.childItems!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: data.childItems!.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        children: [
                          const Icon(
                            FontAwesomeIcons.check,
                            size: 15,
                          ),
                          SizedBox(
                            width: minHeight / 2,
                          ),
                          Expanded(
                            child: Text(
                                data.childItems!.elementAt(index).itemText!),
                          ),
                        ],
                      ),
                    );
                  }),
            )
        ],
      ),
    );
  }

  // void __onUpdate(int key, String val) {
  //   void addData() {
  //     Map<String, dynamic> json = {'id': key, 'value': val};
  //     _dataArray.add(json);
  //   }

  //   if (_dataArray.isEmpty) {
  //     addData();
  //   } else {
  //     for (var map in _dataArray) {
  //       if (map["id"] == key) {
  //         if (key < _dataArray.length) {
  //           _dataArray[key]['value'] = val;
  //         }
  //         break;
  //       }
  //     }

  //     for (var map in _dataArray) {
  //       if (map["id"] == key) {
  //         return;
  //       }
  //     }
  //     addData();
  //   }
  // }

  void _onUpdate(int key, String val) {
    _dataArray![key] = val;
  }

  Future<void> submitForm(bool isResent) async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (accountRequired && sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_account_alert,
          isError: true);
      return;
    }

    if (cardRequired && sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_card_alert,
          isError: true);
      return;
    }

    if (fileRequired && base64Image.isEmpty) {
      showCustomSnackBar(context, S.of(context).upload_image_alert,
          isError: true);
      return;
    }

    if (viewRespData!.isOtpRequired!) {
      AppHelper.showLoader(context, loader);
      SendOTPData otpRequest = SendOTPData(
        purpose: viewRespData!.otpPurpose!,
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: viewRespData!.otpId!,
        isOTPForCardMobile: false,
        isResent: isResent,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
      );
      SendOTPRes? response =
          await ref.read(transferOTPProvider(otpRequest).future);
      AppHelper.hideLoader(loader);

      if (!isResent && response != null && response.globalResponse!.isValid!) {
        userOtpRefCode = response.data?.oTPReferenceCode ?? '';
        if (context.mounted) {
          ref.read(progressProvider.notifier).state = 0.0;
          ref.read(progressValueProvider.notifier).state = 120;

          List<NameValuePairModel> transferData = [];
          if (_dataArray != null) {
            for (int i = 0; i < _dataArray!.length; i++) {
              if (_dataArray![i] != null) {
                if (keyAry[i].toLowerCase() == "accountno") {
                  transferData.add(NameValuePairModel(
                      name: "Account No", value: _dataArray![i]));
                } else if (keyAry[i].toLowerCase() == "currency") {
                  transferData.add(NameValuePairModel(
                      name: "Currency", value: _dataArray![i]));
                } else if (keyAry[i].toLowerCase() == "amount") {
                  transferData.add(NameValuePairModel(
                      name: "Amount", value: _dataArray![i]));
                }
              }
            }
          }

          AppHelper.of(context).showOTPInputDialog(
              this, transferData, response.data?.oTPReferenceCode ?? '');
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.handleExecutionFailed(context, response?.globalResponse);
      }
    } else {
      Map<String, dynamic> model = {};
      for (int i = 0; i < _dataArray!.length; i++) {
        // models.add({keyAry[i]: _dataArray[i]['value']});
        String value = await AppHelper.getEncypted(_dataArray![i]);
        model[keyAry[i]] = value;
      }

      AppHelper.showLoader(context, loader);
      FeesGetBillRes response = await ref.read(
          formModuleProvider(Tuple3(model, widget.service.item1, true)).future);
      AppHelper.hideLoader(loader);
      if (response.globalResponse!.isValid! && response.data != null) {
        ref.read(feesGetBillDataState.notifier).state = response.data!;
        ref.read(toolbarTitleState.notifier).state = widget.service.item2;
        ref.read(transactionsTypeState.notifier).state = widget.service.item1;
        Navigator.of(context)
            .pushNamed('/SchoolFeesPayment', arguments: widget.service);
      } else {
        // ignore: use_build_context_synchronously
        showCustomSnackBar(context,
            await response.globalResponse!.executionMessage!.decrypted(),
            isError: true);
      }
    }
  }

  Widget paymentHistory(List<PaymentSummary>? paymentSummary) {
    if (paymentSummary != null && paymentSummary.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: minHeight,
          ),
          widgetTitle(context, "Payment Summary"),
          ListView.separated(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: paymentSummary.length,
              itemBuilder: (BuildContext context, int index) {
                final data = paymentSummary[index];
                return InkWell(
                  onTap: () {
                    studentIDController.text = data.partnerTransactionId!;
                    _onUpdate(studentIDIndex, data.partnerTransactionId!);
                  },
                  child: Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(data.partnerTransactionId!,
                                      style: textBodyBold),
                                  Text(
                                    data.transactionDate!,
                                    style:
                                        textSmall.copyWith(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("Amount", style: textSmall),
                                  Text(
                                      AppHelper.getCurrencyFormatedText(
                                          double.parse(data.amount ?? "0"),
                                          S.of(context).currency_bdt),
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Bill No", style: textSmall),
                                  Text(data.billNo!,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary)),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("From A/C", style: textSmall),
                                  Text(data.drAccount!,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: minHeight,
                );
              }),
        ],
      );
    } else {
      return Container();
    }
  }

  @override
  void setImageFile(String base64File, int index, BuildContext context) {
    if (base64File.isNotEmpty) {
      setState(() {
        base64Image = base64File;
      });
      _onUpdate(index, base64File);
    } else {
      showCustomSnackBar(context, S.of(context).failed_load_info,
          isError: true);
    }
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    this.sourceType = sourceType == SourceType.account ? "ACCOUNT" : "CARD";
    sourceAccCardNo = selectedAccCardNumber;
    if (selectedAccCardNumber.isNotEmpty) {
      _onUpdate(index, selectedAccCardNumber);
    }
  }

  @override
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index) {
    sourceAccCardNo = selectedAccdNumber;
    _onUpdate(index, selectedAccdNumber);
  }

  @override
  void onPaymentSelected(String paymentStandard) {
    // TODO: implement onPaymentSelected
  }

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    sourceAccCardNo = selectedAccdNumber;
    _onUpdate(index, selectedAccdNumber);
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    Map<String, dynamic> model = {};
    if (_dataArray != null) {
      for (int i = 0; i < _dataArray!.length; i++) {
        if (_dataArray![i] != null) {
          String value = await AppHelper.getEncypted(_dataArray![i]);
          model[keyAry[i]] = value;
        }
      }
    }

    if (viewRespData!.isOtpRequired!) {
      model["OTPServiceVerification"] = OTPServiceVerification(
          oTPGenerationReferenceCode: refCode,
          purpose: await viewRespData!.otpPurpose!.encrypted(),
          userOTPValue: await value.encrypted());
    }

    AppHelper.showLoader(context, loader);
    FeesGetBillRes response = await ref.read(
        formModuleProvider(Tuple3(model, widget.service.item1, true)).future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Successful',
          message: await response.globalResponse!.executionMessage!.decrypted(),
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }
}
