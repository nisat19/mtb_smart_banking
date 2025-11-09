import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

/*
 * Created on Sun Jan 12 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

class PaymentStandardSelectionWidget extends ConsumerWidget {
  CardPaymentStandardSelectionCallback cardPaymentStandardSelectionCallback;
  PaymentStandardSelectionWidget(
      {super.key, required this.cardPaymentStandardSelectionCallback});
  final selectedPaymentStandardPositionProvider =
      StateProvider<int>((ref) => -1);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentStandard = ref.watch(cardPaymentStandardProvider);
    return Padding(
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: () => {paymentStandardSelection(context, ref)},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).select_payment_standard,
                  style: textSmall.copyWith(color: AppColor.gray),
                ),
                Text(
                  paymentStandard,
                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                ),
              ],
            ),
            const TrailingDownArrorWidget()
          ],
        ),
      ),
    );
  }

  void paymentStandardSelection(context, WidgetRef ref) {
    final selectedRadio = ref.read(selectedPaymentStandardPositionProvider);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BottomSheetTitle(titleString: 'Select Payment Standard'),
                Flexible(
                  fit: FlexFit.loose,
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: 3,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            index == 0
                                ? "Minimum Due"
                                : index == 1
                                    ? "Statement Balance"
                                    : "Current Outstanding",
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref
                                .read(selectedPaymentStandardPositionProvider
                                    .notifier)
                                .state = index;
                            cardPaymentStandardSelectionCallback
                                .onCardPaymentStandardSelected(index == 0
                                    ? PaymentStandard.minimumDue
                                    : index == 1
                                        ? PaymentStandard.statementBalance
                                        : PaymentStandard.currentOutStanding);
                            ref.read(cardPaymentStandardProvider.notifier).state =
                                index == 0
                                    ? "Minimum Due"
                                    : index == 1
                                        ? "Statement Balance"
                                        : "Current Outstanding";
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            ),
          );
        });
  }
}

// Card Payment Selection Callback
mixin CardPaymentStandardSelectionCallback {
  void onCardPaymentStandardSelected(PaymentStandard selectedPaymentStandard);
}

enum PaymentStandard { minimumDue, statementBalance, currentOutStanding }
