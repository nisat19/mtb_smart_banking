import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/decimal_text_input_formatter.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

/*
 * Created on Sun Jan 12 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */


class CardBillPaymentAmountWidget extends ConsumerStatefulWidget {
  const CardBillPaymentAmountWidget({super.key});

  @override
  ConsumerState<CardBillPaymentAmountWidget> createState() =>
      _CardBillPaymentAmountWidgetState();
}

class _CardBillPaymentAmountWidgetState
    extends ConsumerState<CardBillPaymentAmountWidget> {
  late TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    // Access the controller using ProviderContainer or wait for build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Since initState doesn't have access to ref directly, use addPostFrameCallback
      final ref = ProviderScope.containerOf(context);
      amountController = ref.read(amountControllerProvider);

      // Add a listener to the controller
      amountController.addListener(_onAmountChanged);
    });
  }

  void _onAmountChanged() {
    if (ref.read(isEquivalentBdtAountShowProvider) &&
        amountController.text.isNotEmpty) {
      final usdCurrencyRate = ref.read(usdCurrencyRateProvider);
      final bdtAmount = double.parse(amountController.text.replaceCommasBdt()) *
          usdCurrencyRate;
      ref.read(equivalentBdtAmountProvider.notifier).state =
          bdtAmount.roundToDouble().toString();
      ref.read(amountToPayProvider.notifier).state =
          double.parse(amountController.text);
    } else {
      ref.read(equivalentBdtAmountProvider.notifier).state = '0.0';
      ref.read(amountToPayProvider.notifier).state = 0.0;
    }
  }

  @override
  void dispose() {
    // Remove the listener when the widget is disposed
    amountController.removeListener(_onAmountChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bdtAmount = ref.watch(equivalentBdtAmountProvider);
    final usdRate = ref.watch(usdCurrencyRateProvider);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Wrap(
          children: [
            SizedBox(
              width: double.infinity,
              child: TextFormField(
                validator: (input) {
                  if (input!.isEmpty) {
                    return S.of(context).fieldShouldNotBeEmpty;
                  } else if (!input.contains(RegExp(r'^[\.\,\৳\s0-9]+$'))) {
                    return S.of(context).invalidNumber;
                  } else if (input.contains('..') ||
                      input.contains(',,') ||
                      input.contains(RegExp(r'\s\s$'))) {
                    return S.of(context).invalidNumber;
                  } else {
                    return null;
                  }
                },
                inputFormatters: [
                  DecimalInputFormatter(),
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                controller: ref.watch(amountControllerProvider),
                textInputAction: TextInputAction.done,
                style: textBody.copyWith(
                    color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600),
             
                decoration: const InputDecoration(
                    hintText: "Amount", // S.of(context).enter_amount,
                    ),
                  
              ),
            ),
            Visibility(
              visible: ref.watch(isEquivalentBdtAountShowProvider),
              child: Text(
                'Equivalent BDT amount is $bdtAmount (@ $usdRate)',
                style: textOrange12Bold,
              ),
            )
          ],
        ),
      ],
    );
  }
}
