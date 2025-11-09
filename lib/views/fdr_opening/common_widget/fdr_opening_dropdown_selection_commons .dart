import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/view_model/fdr_opening_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

final selectedFdrProductTypeText = StateProvider<String>((ref) => '');
final selectedFdrProductTypePositionInt = StateProvider<int>((ref) => -1);

final selectedTenoText = StateProvider<String>((ref) => '');
final selectedFdrProductInfoPositionInt = StateProvider<int>((ref) => -1);

final selectedAccountNoText = StateProvider<String>((ref) => '');
String selectedAccountAvailableBalance = '';
final selectedFdAccountInfoPositionInt = StateProvider<int>((ref) => -1);

late String productName;
late int tenorMin;
late int tenorMax;
late int interestRate;
late WidgetRef contextRef;
final loanAmount = StateProvider((ref) => 0.0);
final interestAmount = StateProvider((ref) => 0.0);
final totalPayAmount = StateProvider((ref) => 0.0);
final emiSize = StateProvider((ref) => 0.0);
late String selectedAccType;
double totalLoanAmount = 100.00;
late String selectedAccList;
late Tuple3<String, double, String> selectedLoanData;
final loanAmountTotalPayPercentage = StateProvider((ref) => 0.8);
final linkedDebitCreditAcc = StateProvider((ref) => '');
final selectedTenor = StateProvider((ref) => 1.0);
final selectedLoanAmount = StateProvider((ref) => 0.0);

class FdrLoadLinkAccountWidget extends ConsumerStatefulWidget {
  FdrProductTypeSelectionCallbacks fdrProductTypeSelectionCallbacks;
  String depositType;
  final selectedBankingType = StateProvider<String>((ref) => '');

  FdrLoadLinkAccountWidget(
      {super.key,
      required this.fdrProductTypeSelectionCallbacks,
      required this.depositType});

  @override
  ConsumerState<FdrLoadLinkAccountWidget> createState() =>
      _FdrLoadLinkAccountWidget();
}

class _FdrLoadLinkAccountWidget
    extends ConsumerState<FdrLoadLinkAccountWidget> {
  late String depositTypeStr; //= widget.depositType;

  @override
  Widget build(BuildContext context) {
    String fdrTypeText = ref.watch(selectedFdrProductTypeText);
    depositTypeStr = widget.depositType;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          children: [
            //selectedBankingTypeText
            InkWell(
              onTap: () => {
                if ((ref
                        .read(selectedBankingTypeText)
                        .isEmpty) /* &&
                    depositTypeStr == "FDR"*/
                    )
                  {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return const AlertDialog(
                            content: Text('Please select Banking type first.'),
                          );
                        })
                  }
                else
                  {getFdrLinkAccountSelectionList(context)}
              },
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      fdrTypeText.isEmpty
                          ? 'Select $depositTypeStr Type' //'Select Product'
                          : fdrTypeText,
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
    );
  }

  // load link account selection Bottom Sheet
  Future<void> getFdrLinkAccountSelectionList(context) async {
    LoadAccountProductBankingResponseData productData =
        ref.watch(bankingTypeDataState);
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
    DepositLinkAccountResponseModel data;

    if (depositTypeStr == "FDR") {
      data = await ref.read(depositInfoProvider(DepositLinkAccountRequestData(
              prodType: await productData.prodType!.encrypted(),
              cbsType: await productData.cbsType!.encrypted()))
          .future);
    } else {
      data = await ref.read(depositInfoProvider(DepositLinkAccountRequestData(
              prodType: await productData.prodType!
                  .encrypted(), //await 'DPS'.encrypted()
              cbsType: await productData.cbsType!
                  .encrypted())) //productData.cbsType! //''.encrypted()
          .future);
    }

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
                BottomSheetTitle(
                    titleString:
                        'Select $depositTypeStr Product Type'), //depositTypeStr
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.productInfoList!.length,
                      itemBuilder: (BuildContext context, int index) {
                        ProductInfoModel singleData =
                            data.data!.productInfoList![index];

                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue:
                                  ref.watch(selectedFdrProductTypePositionInt),
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleData.productName ?? '',
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold),
                          ),
                          onTap: () {
                            ref
                                .read(
                                    selectedFdrProductTypePositionInt.notifier)
                                .state = index;
                            ref
                                .read(selectedFdrProductTypeText.notifier)
                                .state = singleData.productName ?? '';
                            widget.fdrProductTypeSelectionCallbacks
                                .onFdrProductTypeSelection(
                                    data.data!.accountInfoList!,
                                    singleData,
                                    singleData.productName ?? '',
                                    data.data!.productInfoList!);
                            ref
                                    .read(fdrProductTypeDataState.notifier)
                                    .state = //tumpa
                                singleData;
                            //getFdrProductTenorList(context);
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      showCustomSnackBar(
          context, await data.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }
}

//product type selection Delegate method
mixin FdrProductTypeSelectionCallbacks {
  void onFdrProductTypeSelection(
      List<AccountInfoModel> accList,
      ProductInfoModel data,
      String productName,
      List<ProductInfoModel> productList) {}
}

String selectedTenorValue = '';
String fdrTenorText = "";

class FdrProductInfoWidget extends ConsumerStatefulWidget {
  List<AmountVsTenureModel> amountVsTenorList;
  FdrProductInfoSelectionCallbacks fdrProductInfoSelectionCallbacks;

  final selectedProductInfoType = StateProvider<String>((ref) => '');

  FdrProductInfoWidget({
    super.key,
    required this.fdrProductInfoSelectionCallbacks,
    required this.amountVsTenorList,
  });

  @override
  ConsumerState<FdrProductInfoWidget> createState() => _FdrProductInfoWidget();
}

class _FdrProductInfoWidget extends ConsumerState<FdrProductInfoWidget> {
  @override
  Widget build(BuildContext context) {
    String fdrTenorText = ref.watch(selectedTenoText);
    //ref.watch(selectedTenoText);
    // String tenorDescription = "";

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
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
                            content: Text('Please select Banking type first'),
                          );
                        })
                  }
                else if (ref.read(selectedFdrProductTypeText).isEmpty)
                  {
                    //fdr type
                    showDialog(
                        context: context,
                        builder: (context) {
                          return const AlertDialog(
                            content: Text('Please select FDR type'),
                          );
                        })
                  }
                else
                  {
                    // if (widget.tenureType == 'D'){
                    //   tenorDescription = "Days"
                    // }else if(widget.tenureType == 'M'){
                    //   tenorDescription = "Months"

                    // }
                    selectFdrTenorValueFromBottomSheet(
                        context, ref, widget.amountVsTenorList)
                    //getFdrProductTenorList(context)
                  }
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
    );
  }

  // load product tenor selection Bottom Sheet
  Future<void> getFdrProductTenorList(context) async {
    ProductInfoModel productInfoModel = ref.watch(fdrProductTypeDataState);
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

    DepositAccountProductInfoV2Response data = await ref.read(
        accountProductInfoProvider(DepositProductInfoRequestData(
                prodType: await productInfoModel.productName!.encrypted(),
                productCode: await productInfoModel.productCode!.encrypted(),
                subProductCode:
                    await productInfoModel.productSubCode!.encrypted()))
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
                const BottomSheetTitle(titleString: 'Select Tenor'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.accountInfoList!.length,
                      itemBuilder: (BuildContext context, int index) {
                        AccInfoList singleData =
                            data.data!.accountInfoList![index];
                        String s = singleData.amountVsTenor ?? '';
                        int idx = s.indexOf(":");
                        List parts = [
                          s.substring(0, idx).trim(),
                          s.substring(idx + 1).trim()
                        ];

                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue:
                                  ref.watch(selectedFdrProductInfoPositionInt),
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            parts[1],
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold),
                          ),
                          onTap: () {
                            ref
                                .read(
                                    selectedFdrProductInfoPositionInt.notifier)
                                .state = index;
                            ref.read(selectedTenoText.notifier).state =
                                parts[1];
                            /* widget.fdrProductInfoSelectionCallbacks
                                .onFdrProductInfoSelection(
                                    singleData, parts[1]); */

                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      showCustomSnackBar(
          context, await data.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  Future<void> selectFdrTenorValueFromBottomSheet(context, WidgetRef ref,
      List<AmountVsTenureModel> amountVsTenorList) async {
    //tumpa new
    List<AmountVsTenureModel> list = amountVsTenorList;
    //List<AccountInfoModel> list = accountList;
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
              const BottomSheetTitle(titleString: 'Select Tenor'),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      AmountVsTenureModel singleData = list[index];
                      return ListTile(
                        trailing: Radio(
                            value: index,
                            groupValue: ref.watch(
                                selectedFdrProductInfoPositionInt), //selectedTenorPosition,
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Text(
                          '${singleData.tenureDescription}',
                          //'${singleData.tenure!} ${singleData.tenureDescription}',
                          style: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        onTap: () {
                          // fdrTenorText = '${singleData.tenureDescription}';
                          selectedTenorValue = singleData.tenure!;
                          ref
                              .read(selectedFdrProductInfoPositionInt.notifier)
                              .state = index;
                          ref.read(selectedTenoText.notifier).state =
                              singleData.tenureDescription!;

                          widget.fdrProductInfoSelectionCallbacks
                              .onFdrProductTenorSelection(
                                  singleData, selectedTenorValue);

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
mixin FdrProductInfoSelectionCallbacks {
  // void onFdrProductInfoSelection(AccInfoList data, String tenor) {}
  void onFdrProductTenorSelection(AmountVsTenureModel data, String tenor) {}
}

// //product info selection Delegate method
// mixin FdrProductTenorSelectionCallbacks {
//   void onFdrProductTenorSelection(AmountVsTenureModel data, String tenor) {}
// }

//Account Selection for fdr/dps
class FdrSourceAccInfoWidget extends ConsumerStatefulWidget {
  FdrSourceAccInfoSelectionCallbacks fdrSourceAccInfoSelectionCallbacks;
  List<AccountInfoModel> accList;
  bool showNomineeInfo;
  final selectedProductInfoType = StateProvider<String>((ref) => '');

  FdrSourceAccInfoWidget(
      {super.key,
      required this.accList,
      required this.fdrSourceAccInfoSelectionCallbacks,
      required this.showNomineeInfo});

  @override
  ConsumerState<FdrSourceAccInfoWidget> createState() =>
      _FdrSourceAccInfoWidget();
}

class _FdrSourceAccInfoWidget extends ConsumerState<FdrSourceAccInfoWidget> {
  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });
    super.initState();
  }

  void initializeData() {
    ref.read(selectedAccountNoText.notifier).state = '';
    ref.read(selectedFdAccountInfoPositionInt.notifier).state = -1;
  }

  @override
  Widget build(BuildContext context) {
    String fdrLinkAccText = ref.watch(selectedAccountNoText);

    return Container(
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      padding: const EdgeInsets.all(8.0),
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
                                fdrLinkAccText.isEmpty
                                    ? S.of(context).source_account_selection
                                    : S
                                        .of(context)
                                        .transfer_from, //transfer_from
                                style: textBodyBold,
                              ),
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
                      if (fdrLinkAccText.isNotEmpty &&
                          selectedAccountAvailableBalance.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(
                              color: Colors.grey,
                            ),
                            Text(
                              S.of(context).available_balance, //transfer_from
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              AppHelper.formateCurrency(
                                  selectedAccountAvailableBalance),
                              //selectedAccountAvailableBalance,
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
          print(
              "ref.read(selectedBankingTypeText): ${ref.read(depositBankingType)}");
          return Column(
            children: [
              const BottomSheetTitle(titleString: 'Select Account'),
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
                            groupValue:
                                ref.watch(selectedFdAccountInfoPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              singleData.accountNo ?? '',
                              style: textBody.copyWith(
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
                            if (widget.showNomineeInfo)
                              Text(
                                singleData.isNomineeEnabled!
                                    ? 'Nominee information found'
                                    : 'No nominee information found',
                                // 'Nominee info found: ${singleData.isNomineeEnabled.toString()}',
                                style: textBody.copyWith(
                                  color: singleData.isNomineeEnabled!
                                      ? Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context).colorScheme.primary
                                      : Colors.red,
                                ),
                              ),
                          ],
                        ),
                        onTap: () {
                          ref
                              .read(selectedFdAccountInfoPositionInt.notifier)
                              .state = index;
                          ref.read(selectedAccountNoText.notifier).state =
                              singleData.accountNo!;
                          selectedAccountAvailableBalance = singleData.balance!;
                          widget.fdrSourceAccInfoSelectionCallbacks
                              .onFdrSourceAccInfoSelection(
                                  singleData,
                                  singleData.accountNo!,
                                  selectedAccountAvailableBalance,
                                  singleData.isNomineeEnabled!);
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
mixin FdrSourceAccInfoSelectionCallbacks {
  void onFdrSourceAccInfoSelection(AccountInfoModel data, String accountNo,
      String availableBalance, bool nomineeInfoIsFound) {}
}
