//Account Selection for fdr interest transfer
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
// ignore: unused_import
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

final selectedInterestAccountNoText = StateProvider<String>((ref) => '');
final selectedFdrInterestAccountPositionInt = StateProvider<int>((ref) => -1);

class FdrInterestTransferSourceAccInfo extends ConsumerStatefulWidget {
  FdrInterestSourceSelectionCallbacks fdrInterestSourceSelectionCallbacks;
  List<AccountInfoModel> accList;
  final selectedProductInfoType = StateProvider<String>((ref) => '');

  FdrInterestTransferSourceAccInfo(
      {super.key,
      required this.accList,
      required this.fdrInterestSourceSelectionCallbacks});

  @override
  ConsumerState<FdrInterestTransferSourceAccInfo> createState() =>
      _FdrInterestTransferSourceAccInfo();
}

class _FdrInterestTransferSourceAccInfo
    extends ConsumerState<FdrInterestTransferSourceAccInfo> {
  @override
  Widget build(BuildContext context) {
    String fdrLinkAccText = ref.watch(selectedInterestAccountNoText);

    return Container(
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        children: [
          //selectedBankingTypeText
          InkWell(
            onTap: () => {
              selectAccountValueFromBottomSheet(context, ref, widget.accList)
            },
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
                                  //
                                  (ref.read(depositBankingType) == 'ICBS')
                                      ? fdrLinkAccText.isEmpty
                                          ? S.of(context).credit_account_icbs
                                          : S.of(context).credit_account_icbs
                                      : fdrLinkAccText.isEmpty
                                          ? S.of(context).credit_account_cbs
                                          : S
                                              .of(context)
                                              .credit_account_cbs, //transfer_from
                                  style: textBodyBold),
                              const Spacer(),
                              const TrailingDownArrorWidget()
                            ],
                          ),
                          if (fdrLinkAccText != '')
                            Text(
                              fdrLinkAccText,
                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                        ],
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
          )
        ],
      ),
    );
  }

  Future<void> selectAccountValueFromBottomSheet(
      context, WidgetRef ref, List<AccountInfoModel> accountList) async {
    //tumpa new

    List<AccountInfoModel> list = accountList;
    //final selectedRadio = ref.read(selectedValuePosition);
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
              BottomSheetTitle(

                  //titleString: S.of(context).select_account_interest_transfer),
                  titleString: (ref.read(depositBankingType) == 'ICBS')
                      ? S.of(context).select_profit_transfer_account
                      : S.of(context).select_account_interest_transfer),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      AccountInfoModel singleData = list[index];
                      return ListTile(
                        leading: Image.asset(
                          'assets/png/ic_mtb_logo_red.png',
                          width: 48,
                        ),
                        trailing: Radio(
                            value: index,
                            groupValue: ref
                                .watch(selectedFdrInterestAccountPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              singleData.accountNo ?? '',
                              style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            Text(
                              singleData.accountProductName ?? '',
                              style: textBody.copyWith(color: AppColor.gray),
                            ),
                            //if (depositTypeStr == "FDR")
                          ],
                        ),
                        onTap: () {
                          ref
                              .read(selectedFdrInterestAccountPositionInt
                                  .notifier)
                              .state = index;
                          ref
                              .read(selectedInterestAccountNoText.notifier)
                              .state = singleData.accountNo!;
                          widget.fdrInterestSourceSelectionCallbacks
                              .onFdrInterestTransferSourceAccSelection(
                                  singleData, singleData.accountNo!);
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }
}

//product info selection Delegate method
mixin FdrInterestSourceSelectionCallbacks {
  void onFdrInterestTransferSourceAccSelection(
      AccountInfoModel data, String accountNo) {}
}
