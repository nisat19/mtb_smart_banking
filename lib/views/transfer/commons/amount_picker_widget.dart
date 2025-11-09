/*
 * Created on May Oct 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_recharge.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/transfer_providers.dart';

const double titleFontSize = 14.0;
const double valueFontSize = 14.0;
final chargeAmountProvider = StateProvider<String>((ref) => '');
final vatAmountProvider = StateProvider<String>((ref) => '');
final totalAmountProvider = StateProvider<String>((ref) => '');

// ignore: must_be_immutable
class AmountPickerWidget extends ConsumerStatefulWidget {
  late AmountCallbacks amountCallbacks;
  var showAmount;
  var showRemarks;
  var usingFor;

  AmountPickerWidget(
      {super.key,
      required this.amountCallbacks,
      required this.showAmount,
      required this.showRemarks,
      this.usingFor});

  @override
  ConsumerState<AmountPickerWidget> createState() => _AmountPickerWidgetState();
}

class _AmountPickerWidgetState extends ConsumerState<AmountPickerWidget> {
  final remarksController = TextEditingController();
  final amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.usingFor == 'TOPUP' && ref.read(selectedBundleAmount) != '') {
      amountController.text = ref.read(selectedBundleAmount);
    }
    amountController.addListener(() {
      widget.amountCallbacks.onAmountListen(amountController.text);
      if (ref.watch(isCardChargeDisplay)) {
        String amountString = amountController.text.replaceCommasBdt();
        double amountDouble = amountString.toDoubleWithTwoDecimals();
        var chargesAmount = (amountDouble * ref.read(cardTransferCharge)) / 100;
        //Minimun Charge checking
        if (chargesAmount < ref.read(cardTransferMinimumCharge)) {
          chargesAmount = ref.read(cardTransferMinimumCharge);
        }
        var vatAmount = (chargesAmount * ref.read(cardTransferVat)) / 100;
        var totalAmount = chargesAmount + vatAmount + amountDouble;

        ref.read(chargeAmountProvider.notifier).state =
            chargesAmount.toStringAsFixed(2);
        // chargesAmount.toString();
        ref.read(vatAmountProvider.notifier).state =
            vatAmount.toStringAsFixed(2); //vatAmount.toString();
        ref.read(totalAmountProvider.notifier).state =
            totalAmount.toStringAsFixed(2); //totalAmount.toString();

        widget.amountCallbacks.onChargeVatListen(
            vatAmount.toStringAsFixed(2), chargesAmount.toStringAsFixed(2));
      } else {
        //tumpa for credit card selection then payroll card/account selection issue fixed.
        ref.read(vatAmountProvider.notifier).state = "0.00";
        ref.read(chargeAmountProvider.notifier).state = "0.00";
        ref.read(totalAmountProvider.notifier).state = "0.00";

        widget.amountCallbacks.onChargeVatListen('0.00', '0.00');
      }
    });

    remarksController.addListener(() {
      widget.amountCallbacks.onRemarksListen(remarksController.text);
    });
  }

  @override
  void dispose() {
    amountController.dispose();
    remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chargeAmount = ref.watch(chargeAmountProvider);
    final vatAmount = ref.watch(vatAmountProvider);
    final totalAmount = ref.watch(totalAmountProvider);
    final transferTypeProvider = ref.watch(globalSelectedTransferTypeProvider);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // widgetTitle("Set ${widget.showAmount ? "Amount" : "Remarks"}"),
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.showAmount)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text("Enter amount", style: textBody),
                              TextFormField(
                                validator: (input) {
                                  if (input!.isEmpty) {
                                    return S.of(context).fieldShouldNotBeEmpty;
                                  } else if (!input
                                      .contains(RegExp(r'^[\.\,\৳\s0-9]+$'))) {
                                    return S.of(context).invalidNumber;
                                  } else if (input.contains('..') ||
                                      input.contains(',,') ||
                                      input.contains(RegExp(r'\s\s$'))) {
                                    return S.of(context).invalidNumber;
                                  } else {
                                    return null;
                                  }
                                },
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                textAlignVertical: TextAlignVertical.center,
                                controller: amountController,
                                textInputAction: TextInputAction.done,
                                style: textBody.copyWith(
                                    fontSize: 20,
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600),
                                decoration: InputDecoration(
                                    focusedBorder: const OutlineInputBorder(
                                        borderSide: BorderSide.none),
                                    border: const OutlineInputBorder(
                                        borderSide: BorderSide.none),
                                    hintText: "Amount",
                                    hintStyle: textBody.copyWith(
                                        fontSize: 25,
                                        color: Colors.grey.shade400)),
                              ),

                              widget.usingFor == 'MFS'
                                  ? Center(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            amountItem("500"),
                                            amountItem("1000"),
                                            amountItem("2000"),
                                            amountItem("5000"),
                                            amountItem("10000"),
                                          ],
                                        ),
                                      ),
                                    )
                                  : widget.usingFor == 'PositivePay'
                                      ? Center(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                amountItem("500000"),
                                                amountItem("600000"),
                                                amountItem("700000"),
                                                amountItem("800000"),
                                              ],
                                            ),
                                          ),
                                        )
                                      : widget.usingFor == 'TOPUP'
                                          ? Center(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    amountItem("20"),
                                                    amountItem("30"),
                                                    amountItem("50"),
                                                    amountItem("100"),
                                                    amountItem("150"),
                                                  ],
                                                ),
                                              ),
                                            )
                                          : Center(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    amountItem(
                                                        transferTypeProvider ==
                                                                "RTGS"
                                                            ? "100000"
                                                            : "1000"),
                                                    amountItem(
                                                        transferTypeProvider ==
                                                                "RTGS"
                                                            ? "200000"
                                                            : "2000"),
                                                    amountItem(
                                                        transferTypeProvider ==
                                                                "RTGS"
                                                            ? "300000"
                                                            : "5000"),
                                                    amountItem(
                                                        transferTypeProvider ==
                                                                "RTGS"
                                                            ? "500000"
                                                            : "10000"),
                                                    amountItem(
                                                        transferTypeProvider ==
                                                                "RTGS"
                                                            ? "1000000"
                                                            : "100000"),
                                                  ],
                                                ),
                                              ),
                                            ),
                              if (ref.watch(isCardChargeDisplay))
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          'Charge: ${amountController.text.isEmpty ? 0.0 : chargeAmount}',
                                          style: textOrange12Bold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textAccent ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          'VAT: ${amountController.text.isEmpty ? 0.0 : vatAmount}',
                                          style: textOrange12Bold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textAccent ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          'Total: ${amountController.text.isEmpty ? 0.0 : totalAmount}',
                                          style: textOrange12Bold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textAccent ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        if (widget.showRemarks)
                          Remarks(remarksController: remarksController),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  amountItem(String s) {
    return InkWell(
      onTap: () {
        amountController.text = '৳ ${double.parse(s).formatWithCommas()}';
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
              color: Colors.grey.shade200,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: const BorderRadius.all(Radius.circular(4))),
          child: Text(
            double.parse(s).formatWithCommas(),
            style: textBody.copyWith(
                fontSize: 12,
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.amountTextColor ??
                    Theme.of(context).colorScheme.primary),
          ),
        ),
      ),
    );
  }
}

/*Amount Click Callback*/
// typedef AmountClickCallback = void Function(String);
mixin AmountCallbacks {
  void onAmountListen(String amount);

  void onRemarksListen(String value);

  void onChargeVatListen(String vat, String charge);
}

class Remarks extends StatelessWidget {
  const Remarks({
    super.key,
    required this.remarksController,
  });

  final TextEditingController remarksController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: minHeight,
        ),
        // Align(
        //   alignment: Alignment.center,
        //   child: Text(S.of(context).remarks, style: textSmall)),
        SizedBox(
          width: double.infinity,
          child: TextField(
              textAlign: TextAlign.center,
              textAlignVertical: TextAlignVertical.center,
              controller: remarksController,
              decoration: InputDecoration(
                hintText: "Remarks (${S.of(context).write_remarks})",
                hintStyle: textBody.copyWith(
                    color: AppColor.gray, fontSize: valueFontSize),
                // border: const UnderlineInputBorder(
                //   borderSide: BorderSide(color: Colors.cyan),
                // ),
              ),
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary,
                  fontSize: valueFontSize),
              inputFormatters: [
                LengthLimitingTextInputFormatter(20),
                FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z ]")),
              ]),
        ),
      ],
    );
  }
}
