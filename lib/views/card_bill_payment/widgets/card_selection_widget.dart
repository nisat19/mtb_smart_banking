/*
 * Created on Tue Oct 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_details_res_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/viewmodels/card_bill_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_bill_payment_amount_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/currency_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/payment_standard_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class CardSelectionWidget extends ConsumerStatefulWidget {
  CardSelectionWidget(
      {super.key,
      required this.cardSelectionCallback,
      required this.sourceOrDestination,
      required this.cardFor,
      this.isLoadCardDetails = true,
      this.removePadding = false,
      this.index,
      this.title,
      this.cardSummaryData});
  late CardSelectionCallback cardSelectionCallback;
  SourceOrDestination sourceOrDestination;
  bool isLoadCardDetails = true;
  late String cardFor;
  int? index;
  String? title;
  bool removePadding = false;
  CardSummaryData? cardSummaryData;

  @override
  ConsumerState<CardSelectionWidget> createState() =>
      _CardSelectionWidgetState();
}

// ignore: must_be_immutable
class _CardSelectionWidgetState extends ConsumerState<CardSelectionWidget>
    implements CardPaymentStandardSelectionCallback, CurrencySelectionCallback {
  final selectedCardTitleProvider = StateProvider<String>((ref) => '');
  final selectedCardPositionProvider = StateProvider<int>((ref) => -1);
  final selectedCardProvider = StateProvider<String>((ref) => '');
  final selectedCardTypeProvider = StateProvider((ref) => '');
  final selectedCardVendorProvider = StateProvider((ref) => '');

  final selectedPaymentStandar = StateProvider((ref) => '');
  final selectedCardDetailsProvider =
      StateProvider<List<CreditCardDetailsResData>>((ref) {
    return [];
  });

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setInitializeData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //River Pod Variable Listening
    //final selectedCardTitle = ref.watch(selectedCardTitleProvider);
    final selectedCardTitle = ref.read(selectedCardTitleProvider);

    final selectedCardPosition = ref.watch(selectedCardPositionProvider);
    final selectedCard = ref.watch(selectedCardProvider);

    final selectedCardType = ref.watch(selectedCardTypeProvider);
    final selectedCardVendor = ref.watch(selectedCardVendorProvider);
    final selectedCardDetails = ref.watch(selectedCardDetailsProvider);

    return Padding(
      padding: widget.removePadding
          ? const EdgeInsets.all(0.0)
          : const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(
            context,
            widget.title ?? S.of(context).card_selection,
          ),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () => {getCardList(context, widget.cardFor, ref)},
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      selectedCardTitle.isEmpty
                          ? 'Select Card'
                          : selectedCardTitle,
                      style: textSmall.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            ),
          ),
          Visibility(
              visible: selectedCardPosition != -1 && widget.isLoadCardDetails,
              child: Column(
                children: [
                  SizedBox(
                    height: minHeight,
                  ),
                  widgetTitle(context, 'Card Details'),
                  if (selectedCardDetails.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Current Outstanding Amount",
                              style: textSmall.copyWith(color: AppColor.gray),
                            ),
                            SizedBox(
                              height: minHeight / 2,
                            ),
                            ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount: selectedCardDetails.length,
                              itemBuilder: (context, index) {
                                return cardStatementItem(
                                    selectedCardDetails[index]);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppHelper.getOrgIcon(
                                        context, selectedCardVendor),
                                    Text(selectedCardType, style: textSmall)
                                  ],
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text('Selected Card Number',
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary)),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        selectedCard,
                                        style: textSmall.copyWith(
                                            fontWeight: FontWeight.bold),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const CardBillPaymentAmountWidget(),
                          CurrencySelectionWidget(
                              currencySelectionCallback: this),
                          CustomDivider(
                            dividerColor: Colors.grey.shade300,
                            horizontalPadding: 0,
                            verticalPadding: 8,
                          ),
                          PaymentStandardSelectionWidget(
                              cardPaymentStandardSelectionCallback: this)
                        ],
                      ),
                    ),
                  ),
                ],
              ))
        ],
      ),
    );
  }

  Widget cardStatementItem(CreditCardDetailsResData data) {
    String formattedData = AppHelper.getCurrencyFormatedText(
        double.parse(data.outstandingAmount ?? "0"), data.currency ?? "");

    if (double.parse(data.outstandingAmount ?? "0") > 0) {
      List<String> listData = formattedData.split(" ");
      if (listData.length > 1) {
        formattedData = '${listData[0]} +${listData[1]}';
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Text(
            formattedData,
            style: textBodyBold,
          ),
        ],
      ),
    );
  }

  //Source & Destination Account
  Future<void> getCardList(context, String cardType, WidgetRef ref) async {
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
    final selectedRadio = ref.read(selectedCardPositionProvider);
    final cardListResponse = await ref.read(cardListProvider(cardType).future);

    AppHelper.hideLoader(loader);
    if (cardListResponse!.globalResponse!.isValid! &&
        cardListResponse.data != null &&
        cardListResponse.data!.isNotEmpty) {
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
                  const BottomSheetTitle(titleString: 'Select Card'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: cardListResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          CardSummaryData singleCard =
                              cardListResponse.data![index];
                          return ListTile(
                            leading: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppHelper.getOrgIcon(
                                    context, singleCard.cardVendor ?? ""),
                                Text(
                                  singleCard.cardType ?? "",
                                  style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleCard.maskedCard ?? '',
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleCard.accountType ?? '',
                              style: textSmall.copyWith(color: AppColor.gray),
                            ),
                            onTap: () {
                              //Reset If Card select from previous scren
                              widget.cardSummaryData = null;
                              ref
                                  .read(selectedCardPositionProvider.notifier)
                                  .state = index;
                              ref.read(selectedCardProvider.notifier).state =
                                  singleCard.maskedCard ?? '';

                              ref
                                  .read(selectedCardTitleProvider.notifier)
                                  .state = singleCard.maskedCard ?? '';
                              ref
                                  .read(selectedCardVendorProvider.notifier)
                                  .state = singleCard.cardVendor ?? '';
                              ref
                                  .read(selectedCardTypeProvider.notifier)
                                  .state = singleCard.cardType ?? '';
                              widget.cardSelectionCallback.onCardSelect(
                                  widget.sourceOrDestination,
                                  singleCard.accountNumber ?? '',
                                  widget.index ?? 0);
                              if (widget.isLoadCardDetails) {
                                getCardDetails(
                                    context, singleCard.accountNumber!, ref);
                              }
                              Navigator.pop(context);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, cardListResponse.globalResponse);
    }
  }

  //Get Card Details For Bill Payment
  Future<void> getCardDetails(context, String cardPan, WidgetRef ref) async {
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

    final cardDetailsResponse =
        await ref.read(cardDetailsProvider(cardPan).future);

    AppHelper.hideLoader(loader);
    if (cardDetailsResponse!.globalResponse!.isValid! &&
        cardDetailsResponse.data != null &&
        cardDetailsResponse.data!.isNotEmpty) {
      ref.read(selectedCardDetailsProvider.notifier).state =
          cardDetailsResponse.data ?? [];
    } else {
      ref.read(selectedCardPositionProvider.notifier).state = -1;
      AppHelper.handleExecutionFailed(
          context, cardDetailsResponse.globalResponse);
    }
  }

  @override
  void onCardPaymentStandardSelected(PaymentStandard selectedPaymentStandard) {
    if (ref.read(selectedCardDetailsProvider).length >= 2) {
      final selectedCurrency = ref.read(cardPaymentCurrencyProvider);
      final cardDetails = selectedCurrency == CurrencyType.BDT
          ? ref.read(selectedCardDetailsProvider)[0]
          : ref.read(selectedCardDetailsProvider)[1];

      final amountToPay = selectedPaymentStandard == PaymentStandard.minimumDue
          ? cardDetails.minDueAmount?.replaceCommasBdt()
          : selectedPaymentStandard == PaymentStandard.statementBalance
              ? cardDetails.statementOutsandingAmount?.replaceCommasBdt()
              : cardDetails.outstandingAmount?.replaceCommasBdt();
      widget.cardSelectionCallback.onPaymentSelected(
          selectedPaymentStandard == PaymentStandard.minimumDue
              ? "Minimum Due"
              : selectedPaymentStandard == PaymentStandard.statementBalance
                  ? "Statement Balance"
                  : "Current Outstanding");
      final amountController = ref.read(amountControllerProvider);
      amountController.text = amountToPay ?? "0.0";
    }
  }

  @override
  void onCurrencySelected(CurrencyType currencyType) {
    ref.read(cardPaymentCurrencyProvider.notifier).state = currencyType;
    ref.read(isEquivalentBdtAountShowProvider.notifier).state =
        currencyType == CurrencyType.BDT ? false : true;
  }

  Future<void> setInitializeData() async {
    if (widget.cardSummaryData != null) {
      ref.read(selectedCardPositionProvider.notifier).state = 0;
      ref.read(selectedCardTitleProvider.notifier).state =
          await widget.cardSummaryData!.accountNumber?.decrypted() ?? "";

      ref.read(selectedCardProvider.notifier).state =
          widget.cardSummaryData!.maskedCard ?? '';

      ref.read(selectedCardTitleProvider.notifier).state =
          widget.cardSummaryData!.maskedCard ?? '';
      ref.read(selectedCardVendorProvider.notifier).state =
          widget.cardSummaryData!.cardVendor ?? '';
      ref.read(selectedCardTypeProvider.notifier).state =
          widget.cardSummaryData!.cardType ?? '';

      if (widget.cardSummaryData != null &&
          widget.cardSummaryData!.accountNumber != null &&
          widget.isLoadCardDetails) {
        getCardDetails(context,
            await widget.cardSummaryData!.accountNumber!.decrypted(), ref);
      }
    }

    setState(() {});
  }
}

//Source Destination Account selection Delegate method
mixin CardSelectionCallback {
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index);

  void onPaymentSelected(String paymentStandard);
}
