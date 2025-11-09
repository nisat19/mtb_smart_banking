/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_dropdown_selection_commons%20.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class ChequeBookAccountLeafWidget extends ConsumerStatefulWidget {
  ChequeBookAccountLeafSelectionCallbacks
      chequeBookAccountLeafSelectionCallbacks;
  String depositType;
  final selectedBankingType = StateProvider<String>((ref) => '');

  ChequeBookAccountLeafWidget(
      {super.key,
      required this.chequeBookAccountLeafSelectionCallbacks,
      required this.depositType});

  @override
  ConsumerState<ChequeBookAccountLeafWidget> createState() =>
      _ChequeBookAccountLeafWidget();
}

class _ChequeBookAccountLeafWidget
    extends ConsumerState<ChequeBookAccountLeafWidget> {
  @override
  Widget build(BuildContext context) {
    String fdrTenorText = ref.watch(selectedTenoText);

    return Padding(
      padding: const EdgeInsets.only(
        left: 8.0,
        right: 8.0,
        top: 8.0,
        bottom: 0.0,
      ),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              //selectedBankingTypeText
              InkWell(
                onTap: () => {
                  if (ref.read(selectedBankingTypeText).isEmpty)
                    {
                      showDialog(
                          context: context,
                          builder: (context) {
                            return const AlertDialog(
                              content:
                                  Text('Please select Banking type first.'),
                            );
                          })
                    }
                  else
                    {getAccountChequeLeafList(context)}
                },
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        fdrTenorText.isEmpty
                            ? S.of(context).select_tenor
                            : fdrTenorText,
                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    const TrailingDownArrorWidget()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  getAccountChequeLeafList(BuildContext context) async {
    // LoadAccountProductBankingResponseData productData =
    //     ref.watch(bankingTypeDataState);
    // bool connectionStatus =
    //     await ConnectionStatusSingleton.getInstance().checkConnection();
    // if (!connectionStatus) {
    //   if (context.mounted) {
    //     showCustomSnackBar(context, S.of(context).no_internet, isError: true);
    //   }
    //   return;
    // }
    // late OverlayEntry loader = AppHelper.overlayLoader(context);
    // AppHelper.showLoader(context, loader);
    // DepositLinkAccountResponseModel data;

    // if (depositTypeStr == "FDR") {
    //   data = await ref.read(depositInfoProvider(DepositLinkAccountRequestData(
    //           prodType: await productData.prodType!.encrypted(),
    //           cbsType: await productData.cbsType!.encrypted()))
    //       .future);
    // } else {
    //   data = await ref.read(depositInfoProvider(DepositLinkAccountRequestData(
    //           prodType: await productData.prodType!.encrypted(), //await 'DPS'.encrypted()
    //           cbsType: await productData.cbsType!.encrypted())) //productData.cbsType! //''.encrypted()
    //       .future);
    // }

    // AppHelper.hideLoader(loader);
    // if (data.globalResponse != null &&
    //     data.globalResponse!.isValid! &&
    //     data.data != null) {
    //   showModalBottomSheet(
    //       context: context,
    //       shape: const RoundedRectangleBorder(
    //         borderRadius: BorderRadius.only(
    //           topLeft: Radius.circular(8),
    //           topRight: Radius.circular(8),
    //         ),
    //       ),
    //       builder: (BuildContext bc) {
    //         return Column(
    //           children: [
    //             const BottomSheetTitle(titleString: 'Select Account'),
    //             Expanded(
    //               child: ListView.separated(
    //                   separatorBuilder: (context, index) => const Divider(
    //                         color: AppColor.lightGray,
    //                       ),
    //                   shrinkWrap: true,
    //                   padding: const EdgeInsets.only(bottom: 44),
    //                   itemCount: data.data!.productInfoList!.length,
    //                   itemBuilder: (BuildContext context, int index) {
    //                     ProductInfoModel singleData =
    //                         data.data!.productInfoList![index];

    //                     return ListTile(
    //                       trailing: Radio(
    //                           value: index,
    //                           groupValue:
    //                               ref.watch(selectedFdrProductTypePositionInt),
    //                           activeColor: Theme.of(context).colorScheme.primary,
    //                           hoverColor: AppColor.gray,
    //                           onChanged: null),
    //                       title: Text(
    //                         singleData.productName ?? '',
    //                         style: textTitleGray14Bold,
    //                       ),
    //                       onTap: () {
    //                         ref
    //                             .read(
    //                                 selectedFdrProductTypePositionInt.notifier)
    //                             .state = index;
    //                         ref
    //                             .read(selectedFdrProductTypeText.notifier)
    //                             .state = singleData.productName ?? '';
    //                         widget.fdrProductTypeSelectionCallbacks
    //                             .onFdrProductTypeSelection(
    //                                 data.data!.accountInfoList!,
    //                                 singleData,
    //                                 singleData.productName ?? '');
    //                         ref
    //                                 .read(fdrProductTypeDataState.notifier)
    //                                 .state = //tumpa
    //                             singleData;
    //                         //getFdrProductTenorList(context);
    //                         Navigator.pop(context);
    //                       },
    //                     );
    //                   }),
    //             ),
    //           ],
    //         );
    //       });
    // } else {
    //   showCustomSnackBar(
    //       context, await data.globalResponse!.executionMessage!.decrypted(),
    //       isError: true);
    // }
  }
}

class ChequeBookAccountLeafSelectionCallbacks {}
