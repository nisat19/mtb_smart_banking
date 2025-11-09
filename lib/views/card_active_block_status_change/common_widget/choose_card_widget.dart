import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/card_status_change.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class ChooseCardypeSelectionWidget extends ConsumerStatefulWidget {
  CardSelectionCallbacks cardSelectionCallbacks;
  CardStatusAction cardStatusAction;
  final selectedBankingType = StateProvider<String>((ref) => '');

  ChooseCardypeSelectionWidget(
      {super.key,
      required this.cardSelectionCallbacks,
      required this.cardStatusAction});

  @override
  ConsumerState<ChooseCardypeSelectionWidget> createState() =>
      _ChooseCardypeSelectionWidget();
}

class _ChooseCardypeSelectionWidget
    extends ConsumerState<ChooseCardypeSelectionWidget> {
  String cardTypeStr = "";
  String cardStatus = "";
  String cardProductName = '';
  String cardHolderName = '';
  int selectedCardPositionInt = -1;
  String selectedCardText = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: widgetTitle(context,S.of(context).choose_linked_account),
          ),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: InkWell(
              onTap: () => {getCardSummaryByStatusList(context)},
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
                            Row(
                              children: [
                                Text(
                                  selectedCardText.isEmpty
                                      ? S.of(context).select_card
                                      : S.of(context).choose_card,
                                  style: textSmall.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
),
                              ),
                                const Spacer(),
                                const TrailingDownArrorWidget(),
                              ],
                            ),
                            if (selectedCardText != '')
                              Text(
                                selectedCardText,
                                style: textBody.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                          ],
                        ),
                        if (cardProductName.isNotEmpty)
                          const Divider(
                            color: Colors.grey,
                          ),
                        if (cardProductName.isNotEmpty)
                          Text(
                            S.of(context).product_name,
                            //transfer_from

                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold),
                          ),
                        if (cardProductName.isNotEmpty)
                          Text(
                            cardProductName,
                            //selectedAccountAvailableBalance,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                        if (cardProductName.isNotEmpty)
                          const Divider(
                            color: Colors.grey,
                          ),
                        if (cardHolderName.isNotEmpty)
                          Text(
                            S.of(context).car_holder_name, //transfer_from
                            style:
                                textBody.copyWith(fontWeight: FontWeight.bold),
                          ),
                        if (cardHolderName.isNotEmpty)
                          Text(
                            cardHolderName,
                            //selectedAccountAvailableBalance,

                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                      ],
                    ),
                  ),
                  //  Icon(
                  //   Icons.arrow_drop_down,
                  //   color: Theme.of(context).colorScheme.primary,
                  //   size: 24.0,
                  // ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // card type by status selection Bottom Sheet
  Future<void> getCardSummaryByStatusList(context) async {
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
//    final selectedRadio = ref.read(selectedCardPositionInt);
    if (widget.cardStatusAction == CardStatusAction.CARD_BLOCK) {
      cardTypeStr = "ALL";
      cardStatus = "ACTIVE";
    } else {
      cardTypeStr = "ALL";
      cardStatus = "INACTIVE";
    }

    CardSummaryByStatusResponseModel data = await ref
        .read(cardSummaryByStatusListProvider(CardSummaryByStatusReqData(
                cardType: await cardTypeStr.encrypted(), //"ALL"
                cardStatus: await cardStatus.encrypted())) //'ACTIVE'
            .future);

    AppHelper.hideLoader(loader);

    if (data.globalResponse != null &&
        data.globalResponse!.isValid! &&
        data.data != null) {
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
                        itemCount: data.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          CardSummaryData singleData = data.data![index];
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
                                      fontSize: 10,
                                      color: AppColor.prepardCard),
                                )
                              ],
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedCardPositionInt,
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
                                style: text12Gray),
                            onTap: () async {
                              setState(() {
                                selectedCardPositionInt = index;
                                selectedCardText = singleData.maskedCard ?? '';
                                cardProductName = singleData.accountType!;
                                cardHolderName = singleData.accountName!;
                                widget.cardSelectionCallbacks
                                    .onCardTypeSelection(singleData);
                              });
                              Navigator.pop(context);
                            },
                          );
                          /* return ListTile(
                            trailing: Radio(
                                value: index,
                                groupValue: ref.watch(selectedCardPositionInt),
                                activeColor: Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.maskedCard ?? '',
                              style: textTitleGray14Bold,
                            ),
                            onTap: () {
                              ref.read(selectedCardPositionInt.notifier).state =
                                  index;
                              ref.read(selectedCardText.notifier).state =
                                  singleData.maskedCard ?? '';
                              cardProductName = singleData.accountType!;
                              cardHolderName = singleData.accountName!;
                              widget.cardSelectionCallbacks.onCardTypeSelection(
                                  singleData, singleData.maskedCard ?? '');
                              //ref.read(bankingTypeDataState.notifier).state = singleData;
                              Navigator.pop(context);
                            },
                          ); */
                        }),
                  ),
                ],
              ),
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }
}

//Banking type selection Delegate method
mixin CardSelectionCallbacks {
  void onCardTypeSelection(CardSummaryData data) {}
}
