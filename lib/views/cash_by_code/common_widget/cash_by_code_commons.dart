import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
//import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

final selectedCardPositionInt = StateProvider((ref) => -1);
final selectedCardText = StateProvider<String>((ref) => '');
String cardProductName = '';
String cardHolderName = '';

class ChooseCardListUsingServiceTypeWidget extends ConsumerStatefulWidget {
  CardSelectionCallbacks cardSelectionCallbacks;
  final selectedBankingType = StateProvider<String>((ref) => '');

  ChooseCardListUsingServiceTypeWidget({
    super.key,
    required this.cardSelectionCallbacks,
  });

  @override
  ConsumerState<ChooseCardListUsingServiceTypeWidget> createState() =>
      _ChooseCardListUsingServiceTypeWidget();
}

class _ChooseCardListUsingServiceTypeWidget
    extends ConsumerState<ChooseCardListUsingServiceTypeWidget> {
  String cardTypeStr = "";
  String cardStatus = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String cardSelectionText = ref.watch(selectedCardText);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          children: [
            //selectedBankingTypeText
            InkWell(
              onTap: () =>
                  {getCardSummaryByServiceList(context, "cash_by_code")},
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: cardSelectionText.isEmpty
                        ? Text(
                            S.of(context).choose_card,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        S.of(context).choose_card,
                                        style: textBodyBold.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    cardSelectionText,
                                    style: textBodyBold.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ],
                              ),
                              if (cardProductName.isNotEmpty)
                                const Divider(
                                  color: Colors.grey,
                                ),
                              if (cardProductName.isNotEmpty)
                                Text(
                                  S.of(context).product_name, //transfer_from
                                  style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              if (cardProductName.isNotEmpty)
                                Text(
                                  cardProductName,
                                  //selectedAccountAvailableBalance,
                                  style: textBodyBold.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              if (cardProductName.isNotEmpty)
                                const Divider(
                                  color: Colors.grey,
                                ),
                              if (cardHolderName.isNotEmpty)
                                Text(
                                  S.of(context).car_holder_name, //transfer_from
                                  style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              if (cardHolderName.isNotEmpty)
                                Text(
                                  cardHolderName,
                                  //selectedAccountAvailableBalance,
                                  style: textBodyBold.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary), //valueFontSize
                                ),
                            ],
                          ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

//CardSummaryResponse
  // card  summary using service type selection Bottom Sheet
  Future<void> getCardSummaryByServiceList(context, String serviceType) async {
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
    final cardListResponse =
        await ref.read(cardListProvider(serviceType).future);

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
            const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize));
            return ClipRRect(
              child: Column(
                children: [
                  const BottomSheetTitle(titleString: 'Choose Card'),
                  Expanded(
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: cardListResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          // CardSummaryData singleData = data.data![index];
                          CardSummaryData singleData =
                              cardListResponse.data![index];
                          return ListTile(
                            leading: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppHelper.getOrgIcon(
                                    context, singleData.cardVendor ?? ""),
                                Text(
                                  singleData.cardType ?? '',
                                  style: textBody.copyWith(
                                      color: AppColor.prepardCard,
                                      fontSize: 10),
                                )
                              ],
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: ref.watch(selectedCardPositionInt),
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.maskedCard ?? '',
                              style: textTitleGray14Bold.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(singleData.accountType ?? '',
                                style: text12Gray.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                            onTap: () async {
                              ref.read(selectedCardPositionInt.notifier).state =
                                  index;
                              ref.read(selectedCardText.notifier).state =
                                  singleData.maskedCard ?? '';
                              cardProductName = singleData.accountType!;
                              cardHolderName = singleData.accountName!;
                              widget.cardSelectionCallbacks
                                  .onCashByCodeCardTypeSelection(singleData,
                                      singleData.accountNumber ?? '');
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

  void initializeData() {
    ref.read(selectedCardText.notifier).state = '';
    ref.read(selectedCardPositionInt.notifier).state = -1;

    ref.read(selectedValue.notifier).state = '';
    ref.read(selectedValuePosition.notifier).state = -1;
  }
}

//Banking type selection Delegate method
mixin CardSelectionCallbacks {
  void onCashByCodeCardTypeSelection(CardSummaryData data, String cardNum) {}
}

final selectedValue = StateProvider<String>((ref) => '');
final selectedValuePosition = StateProvider<int>((ref) => -1);
String cashByCodeAmount = '';

//ignore: must_be_immutable
class CashByCodeStringValueSelection extends ConsumerWidget {
  String title;
  List<String> valueList;
  CashByCodeStringValueSelectionCallback callback;
  CashByCodeStringValueSelection(
      {super.key,
      required this.title,
      required this.valueList,
      required this.callback});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      padding: const EdgeInsets.all(8.0),
      child: Wrap(
        children: [
          //selectedBankingTypeText
          InkWell(
            onTap: () => {selectValueFromBottomSheet(context, ref)},
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ref.watch(selectedValue) == ''
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Select $title',
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      color: Colors.grey.shade600,
                                      size: 24.0,
                                    ),
                                  ],
                                )
                              : Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        S.of(context).select_amount,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      Text(
                                        AppHelper.getCurrencyFormatedText(
                                            double.parse(
                                                ref.watch(selectedValue)),
                                            S.of(context).currency_bdt),
                                        style: textSemiMediumBold.copyWith(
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
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  //?Bottom Sheet for Selection Value
  //Source & Destination Type Selection Bottom Sheet
  Future<void> selectValueFromBottomSheet(context, WidgetRef ref) async {
    List<String> list = valueList;
    final selectedRadio = ref.read(selectedValuePosition);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return SizedBox(
            height: double.infinity,
            child: Column(
              children: [
                BottomSheetTitle(titleString: 'Select $title'),
                Expanded(
                  child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                            title: Text(
                              list[index],
                              style: textTitleGray14.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            onTap: () {
                              ref.read(selectedValuePosition.notifier).state =
                                  index;
                              ref.read(selectedValue.notifier).state =
                                  list[index];
                              callback.onCashByCodeAmountValueSelected(
                                  list[index], index);
                              cashByCodeAmount = list[index];
                              Navigator.pop(context);
                            });
                      },
                      separatorBuilder: (context, index) => const CustomDivider(
                            dividerColor: AppColor.platinumGray,
                            horizontalPadding: 0,
                          ),
                      itemCount: list.length),
                ),
              ],
            ),
          );
        });
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection
  }
}

//? Bottom Sheet value selection call back mixin
mixin CashByCodeStringValueSelectionCallback {
  void onCashByCodeAmountValueSelected(String value, int intPosition);
}
