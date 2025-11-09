/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/common_widget/choose_card_widget.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class ChooseCardByStatusWidget extends ConsumerStatefulWidget {
  CardSelectionCallbacks cardSelectionCallbacks;
  String? cardType;
  String? cardStatus;
  ChooseCardByStatusWidget(
      {super.key,
      required this.cardSelectionCallbacks,
      this.cardType,
      this.cardStatus});

  @override
  ConsumerState<ChooseCardByStatusWidget> createState() =>
      _ChooseCardByStatusWidgetState();
}

class _ChooseCardByStatusWidgetState
    extends ConsumerState<ChooseCardByStatusWidget> {
  final selectedCardPositionInt = StateProvider((ref) => -1);
  final selectedCardText = StateProvider((ref) => 'Select Card');
  @override
  Widget build(BuildContext context) {
    final selectedCard = ref.watch(selectedCardText);
    return GestureDetector(
      onTap: () {
        loadCardList(
            context, widget.cardType ?? 'ALL', widget.cardStatus ?? 'ACTIVE');
      },
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                  child: Text(
                selectedCard,
                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
              )),
              const TrailingDownArrorWidget()
            ],
          ),
        ),
      ),
    );
  }

  //load card list
  Future<void> loadCardList(context, String cardType, String cardStatus) async {
    final selectedCardPosi = ref.read(selectedCardPositionInt);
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
    CardSummaryByStatusResponseModel data = await ref.read(
        cardSummaryByStatusListProvider(CardSummaryByStatusReqData(
                cardType: await cardType.encrypted(),
                cardStatus: await cardStatus.encrypted()))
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
            return Column(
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
                                    fontSize: 10, color: AppColor.prepardCard),
                              )
                            ],
                          ),
                          trailing: Radio(
                              value: index,
                              groupValue: selectedCardPosi,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                singleData.accountType ?? '',
                                style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                              Text(
                                singleData.maskedCard ?? '',
                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                            ],
                          ),
                          onTap: () {
                            ref.read(selectedCardPositionInt.notifier).state =
                                index;
                            ref.read(selectedCardText.notifier).state =
                                singleData.maskedCard ?? '';

                            widget.cardSelectionCallbacks
                                .onCardTypeSelection(singleData);

                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }
}
