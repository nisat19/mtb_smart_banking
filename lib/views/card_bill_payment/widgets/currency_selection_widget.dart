import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/viewmodels/card_bill_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/currency/view_model/currency_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

/*
 * Created on Sun Jan 12 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */


final selectedCurrencyPositionProvider = StateProvider<int>((ref) => 0);

// ignore: must_be_immutable
class CurrencySelectionWidget extends ConsumerWidget {
  late CurrencySelectionCallback currencySelectionCallback;
  var isUsdCurrencySelect = true;
  CurrencySelectionWidget(
      {super.key,
      required this.currencySelectionCallback,
      this.isUsdCurrencySelect = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCurrency = ref.watch(cardPaymentCurrencyProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).select_payment_currency,
                style: textSmall.copyWith(fontSize: titleFontSize, color: AppColor.gray),
              ),
              Text(
                selectedCurrency.name,
                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
          ElevatedButton(
              onPressed: isUsdCurrencySelect
                  ? () {
                      currencySelection(context, ref);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: EdgeInsets.zero,
                  elevation: 1),
              child: Container(
                constraints:
                    const BoxConstraints(minWidth: 100.0, minHeight: 40.0),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        selectedCurrency.name,
                        style: textBody.copyWith(fontSize: 24, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                      const TrailingDownArrorWidget()
                    ],
                  ),
                ),
              ))
        ],
      ),
    );
  }

  void currencySelection(context, WidgetRef ref) {
    final selectedRadio = ref.read(selectedCurrencyPositionProvider);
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
                const BottomSheetTitle(titleString: 'Select Payment Currency'),
                Flexible(
                  fit: FlexFit.loose,
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: 2,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          leading: Text(index == 0 ? "৳" : "\$",
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                                  fontSize: 24,
                                  letterSpacing: 0.5)),
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            index == 0
                                ? CurrencyType.BDT.name
                                : CurrencyType.USD.name,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref
                                .read(selectedCurrencyPositionProvider.notifier)
                                .state = index;
                            currencySelectionCallback.onCurrencySelected(
                                index == 0
                                    ? CurrencyType.BDT
                                    : CurrencyType.USD);

                            if (index == 1) {
                              getUsdCurrencyRateNew(context, ref);
                            }
                            final amountController =
                                ref.read(amountControllerProvider);
                            amountController.text = '0';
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

  //Get Usd Currency Rate from Service
  Future<void> getUsdCurrencyRate(context, WidgetRef ref) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    final usdCurrencyRateResponse =
        await ref.read(usdCurrencyRateProviderApiRes('1').future);

    AppHelper.hideLoader(loader);
    if (usdCurrencyRateResponse!.globalResponse!.isValid!) {
      final doubleUsdRateValue =
          await usdCurrencyRateResponse.equivalentBDTAmount?.decrypted();
      ref.read(usdCurrencyRateProvider.notifier).state =
          double.parse(doubleUsdRateValue ?? '0.0');
    } else {
      ref.read(usdCurrencyRateProvider.notifier).state = 0.0;
      AppHelper.handleExecutionFailed(
          context, usdCurrencyRateResponse.globalResponse);
    }
  }

  //Get Usd Currency Rate from Service
  Future<void> getUsdCurrencyRateNew(context, WidgetRef ref) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    final usdCurrencyRateResponse = await ref.read(currencyRateProvider.future);

    AppHelper.hideLoader(loader);
    if (usdCurrencyRateResponse.globalResponse!.isValid! &&
        usdCurrencyRateResponse.data != null) {
      String doubleUsdRateValue = '0';
      for (int i = 0; i < usdCurrencyRateResponse.data!.length; i++) {
        if (usdCurrencyRateResponse.data![i].currency == "USD") {
          doubleUsdRateValue =
              usdCurrencyRateResponse.data![i].cardPaymentRate ?? "0";
        }
      }

      ref.read(usdCurrencyRateProvider.notifier).state =
          double.parse(doubleUsdRateValue);
    } else {
      ref.read(usdCurrencyRateProvider.notifier).state = 0.0;
      AppHelper.handleExecutionFailed(
          context, usdCurrencyRateResponse.globalResponse);
    }
  }
}

// Card Payment Selection Callback
mixin CurrencySelectionCallback {
  void onCurrencySelected(CurrencyType currencyType);
}

//Currency Selection Delegate
// mixin CurrencySelectionCallback {
//   void onCurrencySelect(
//     String selectedCurrency,
//   );
// }
