import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_bill_payment_amount_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/currency_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';

/*
 * Created on Sun Jan 12 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class MtbOtherbankCreditCardBeneficiarySelectionWidget
    extends ConsumerStatefulWidget {
  late String beneficiaryFor;
  late CardBeneficiarySelectionCallback cardBeneficiarySelectionCallback;
  MtbOtherbankCreditCardBeneficiarySelectionWidget(
      {super.key,
      required this.beneficiaryFor,
      required this.cardBeneficiarySelectionCallback});

  @override
  ConsumerState<MtbOtherbankCreditCardBeneficiarySelectionWidget>
      createState() => _MtbOtherbankCreditCardBeneficiarySelectionWidgetState();
}

class _MtbOtherbankCreditCardBeneficiarySelectionWidgetState
    extends ConsumerState<MtbOtherbankCreditCardBeneficiarySelectionWidget>
    implements CurrencySelectionCallback {
  final selectedCardBenePosiProvider = StateProvider<int>((ref) => -1);
  final selectedCardBeneTitleProvider = StateProvider<String>((ref) => '');
  final selectedCardBeneBankLogoProvider = StateProvider<String>((ref) => '');
  final selectedCardBeneNumbereProvider = StateProvider<String>((ref) => '');

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(selectedCurrencyPositionProvider.notifier).state = 0;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //River Pod Variable Listening
    final selectedCardTitle = ref.watch(selectedCardBeneTitleProvider);
    final selectedCardPosition = ref.watch(selectedCardBenePosiProvider);
    final selectedCard = ref.watch(selectedCardBeneNumbereProvider);
    final selectedCardBankLogo = ref.watch(selectedCardBeneBankLogoProvider);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          widgetTitle(context, S.of(context).select_card_beneficiary),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => {
                      getCardBeneficiary(
                          context,
                          widget.beneficiaryFor == "MTBCREDITCARD"
                              ? "MTBCARD"
                              : "OBCARD",
                          ref)
                    },
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            selectedCardTitle.isEmpty
                                ? 'Select Card'
                                : selectedCardTitle,
                            style: selectedCardTitle.isEmpty
                                ? textSmall
                                : textBody,
                          ),
                        ),
                        const TrailingDownArrorWidget()
                      ],
                    ),
                  ),
                  Visibility(
                      visible: selectedCardPosition != -1,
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
                                  ImageFromUrl(
                                      selectedCardBankLogo:
                                          selectedCardBankLogo),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Selected Card Number',
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          selectedCard,
                                          style: textSmall.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              fontSize: titleFontSize,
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
                                currencySelectionCallback: this,
                                isUsdCurrencySelect:
                                    widget.beneficiaryFor == "MTBCREDITCARD"
                                        ? true
                                        : false),
                            Visibility(
                              visible: widget.beneficiaryFor == "MTBCREDITCARD"
                                  ? false
                                  : true,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        '-Payment will update within two working days',
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            letterSpacing: 1.5)),
                                    Text('-Only BDT payment is acceptable',
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            letterSpacing: 1.5))
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //Get Credit Card List MTB & Other Bank
  Future<void> getCardBeneficiary(
      context, String cardType, WidgetRef ref) async {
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
    final selectedRadio = ref.read(selectedCardBenePosiProvider);
    final cardBenefiListResponse =
        await ref.read(otherBankBeneficiaryListProvider(cardType).future);

    AppHelper.hideLoader(loader);
    if (cardBenefiListResponse.globalResponse.isValid! &&
        cardBenefiListResponse.data != null &&
        cardBenefiListResponse.data!.isNotEmpty) {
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
                  const BottomSheetTitle(
                      titleString: 'Select Card Beneficiary'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: cardBenefiListResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          MTBOtherAccountBeneficiaryResponseData
                              singleCardBeneficiary =
                              cardBenefiListResponse.data![index];
                          return ListTile(
                            leading: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: AppHelper.of(context).getNetworkImageWithSize(
                                  singleCardBeneficiary.beneficiaryImage ?? ""),
                                ),
                                // ImageFromUrl(
                                //     selectedCardBankLogo:
                                //         singleCardBeneficiary.bankImage ?? ''),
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
                              singleCardBeneficiary.beneficiaryAccountNo ?? '',
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Row(
                              children: [
                                Text(
                                  singleCardBeneficiary.nickName ?? '',
                                  style:
                                      textSmall.copyWith(color: AppColor.gray),
                                ),
                                SizedBox(
                                  width: minHeight / 2,
                                ),
                                AppHelper.of(context).getNetworkImageWithSize(
                                    singleCardBeneficiary.bankImage ?? '',
                                    height: 20,
                                    width: 20),
                              ],
                            ),
                            onTap: () {
                              ref
                                  .read(selectedCardBenePosiProvider.notifier)
                                  .state = index;
                              ref
                                  .read(
                                      selectedCardBeneNumbereProvider.notifier)
                                  .state = singleCardBeneficiary
                                      .beneficiaryAccountNo ??
                                  '';

                              ref
                                  .read(selectedCardBeneTitleProvider.notifier)
                                  .state = singleCardBeneficiary.nickName ?? '';
                              ref
                                      .read(selectedCardBeneBankLogoProvider
                                          .notifier)
                                      .state =
                                  singleCardBeneficiary.bankImage ?? '';

                              widget.cardBeneficiarySelectionCallback
                                  .onCardBeneficiarySelect(
                                      singleCardBeneficiary);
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
      AppHelper.handleExecutionFailed(
          context, cardBenefiListResponse.globalResponse);
    }
  }

  @override
  void onCurrencySelected(CurrencyType currencyType) {
    ref.read(cardPaymentCurrencyProvider.notifier).state = currencyType;
    ref.read(isEquivalentBdtAountShowProvider.notifier).state =
        currencyType == CurrencyType.BDT ? false : true;
    widget.cardBeneficiarySelectionCallback
        .onCurrencySelected(currencyType.name);
  }
}

class ImageFromUrl extends StatelessWidget {
  const ImageFromUrl({
    super.key,
    required this.selectedCardBankLogo,
  });

  final String selectedCardBankLogo;

  @override
  Widget build(BuildContext context) {
    return AppHelper.of(context)
        .getNetworkImageWithSize(selectedCardBankLogo, height: 50, width: 50);
  }
}

mixin CardBeneficiarySelectionCallback {
  void onCardBeneficiarySelect(
      MTBOtherAccountBeneficiaryResponseData cardBeneficiary);

  void onCurrencySelected(String currency);
}
