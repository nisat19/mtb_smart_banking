import 'dart:convert';
import 'dart:math';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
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
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/OwnAccountCardTransfer.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class SchoolFeesInvoice extends ConsumerStatefulWidget {
  Tuple2<String, String> service;
  SchoolFeesInvoice({super.key, required this.service});

  @override
  ConsumerState<SchoolFeesInvoice> createState() => _SchoolFeesInvoiceState();
}

class _SchoolFeesInvoiceState extends ConsumerState<SchoolFeesInvoice>
    with FileSourceCallBack, SourceDestinationCallbacks {
  List<dynamic>? _dataArray;
  final List<String> keyAry = [];
  final _formKey = GlobalKey<FormState>();

  late OverlayEntry loader;
  late InstituteInfo instituteInfo;
  late OTPGenParams otpGenParams;
  final dateController = TextEditingController();
  final studentIDController = TextEditingController();
  int studentIDIndex = 0;
  bool isFormLoaded = false;
  String selectionGrp = "";
  String base64Image = "";
  String sourceType = '';
  String sourceAccCardNo = '';
  bool selectionRequired = false;
  String selectionRequiredMsg = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    initDataSet();
  }

  @override
  Widget build(BuildContext context) {
    final institueDetailProvider =
        ref.watch(institueDetailsProvider(ref.read(instituteIdEncState)));

    return Scaffold(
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
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).paying_to,
                                          style: textSmall.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        Text(
                                          instituteInfo.instituteName!,
                                          style: textSemiLarge.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  AppHelper.of(context).getNetworkImageWithSize(
                                      instituteInfo.image ?? '')
                                ],
                              ),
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
                                  otpGenParams = data.data!.oTPGenParams!;
                                  setState(() {
                                    isFormLoaded = true;
                                  });
                                  return Column(
                                    children: [
                                      widgetTitle(context, "Information"),
                                      myFormType(data.data!.inputFields!),
                                      SizedBox(
                                        height: minHeight,
                                      ),
                                      paymentHistory(data.data!.paymentSummary)
                                    ],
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
                                  if (_formKey.currentState != null &&
                                      _formKey.currentState!.validate()) {
                                    submitForm();
                                  } else {
                                    showCustomSnackBar(
                                        context, S.of(context).invalidFormValue,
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

        switch (data[index].type) {
          case "DebitAccountType":
            return SourceDestinationAccountCardSelectionWidget(
              sourceOrDestination: SourceOrDestination.source,
              sourceDestinationCallbacks: this,
              transactionType: 'FAST_FUND',
            );
          case "Dropdown":
            return Container(
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8.0),
              child: StringSelector(
                initValue: S.of(context).select,
                labelText: data[index].label!,
                items: generateDropdownItems(data[index]
                    .values!
                    .map((e) =>
                        SelectionModel(value: e.itemValue!, name: e.itemText!))
                    .toList()),
                onChanged: (String? value) {
                  _onUpdate(index, '$value');
                },
                validator: (value) =>
                    value == null ? S.of(context).field_required : null,
              ),
            );
          case "Number":
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: FormFieldStyle(
                label: data[index].label!,
                hint: data[index].label!,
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
                        !input
                            .hasDynamicValidate(data[index].validationRule!)) {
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
            );
          case "Date":
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: FormFieldStyle(
                label: data[index].label!,
                hint: data[index].label!,
                controller: dateController,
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
                        !input
                            .hasDynamicValidate(data[index].validationRule!)) {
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
                            primaryColor: Theme.of(context).colorScheme.primary,
                            colorScheme: ColorScheme.light(
                                primary: Theme.of(context).colorScheme.primary),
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
            );
          case "Selection":
            selectionRequired = data[index].required ?? false;
            selectionRequiredMsg =
                data[index].validationFailedMessage ?? "Please select an Item";
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data[index].label!,
                  style: textMedium.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                ),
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
                                                                      Icon(
                                                                        FontAwesomeIcons
                                                                            .check,
                                                                        size:
                                                                            15,
                                                                        color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                                                                            Theme.of(context).colorScheme.primary,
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
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: FormFieldStyle(
                label: data[index].label!,
                hint: data[index].label!,
                controller:
                    data[index].fieldName!.toUpperCase() == "STUDENTID" ||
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
                        !input
                            .hasDynamicValidate(data[index].validationRule!)) {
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
            );
          default:
            final double screenHeight = MediaQuery.of(context).size.width;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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
                                    errorBuilder: (context, error,
                                            stackTrace) =>
                                        AppHelper.getDefaultPlaceHolder(
                                            context, S.of(context).uploadImage),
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
                SizedBox(
                  height: minHeight,
                ),
                Text(
                  S.of(context).uploadImage,
                  style: textBody.copyWith(color: Colors.grey),
                ),
              ],
            );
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

  Future<void> submitForm() async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (selectionRequired && selectionGrp.isEmpty) {
      showCustomSnackBar(context, selectionRequiredMsg, isError: true);
      return;
    }

    AppHelper.showLoader(context, loader);
    ref.read(otpGenParamState.notifier).state = otpGenParams;
    Map<String, String> model = {};
    for (int i = 0; i < _dataArray!.length; i++) {
      // models.add({keyAry[i]: _dataArray![i]});
      String value = await AppHelper.getEncypted(_dataArray![i]);
      model[keyAry[i]] = value;
    }

    FeesGetBillRes response = await ref.read(
        feesGetBillProvider(Tuple2(model, instituteInfo.serviceType!)).future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse!.isValid! && response.data != null) {
      ref.read(feesGetBillDataState.notifier).state = response.data!;
      ref.read(toolbarTitleState.notifier).state = widget.service.item2;
      ref.read(transactionsTypeState.notifier).state = widget.service.item1;
      Navigator.of(context)
          .pushNamed('/SchoolFeesPayment', arguments: widget.service);
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(
          context, await response.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  void initDataSet() {
    instituteInfo = ref.read(instituteInfoState);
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
                                    style: textSmall,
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
  }
}
