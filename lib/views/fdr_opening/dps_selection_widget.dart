import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_dropdown_selection_commons%20.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/view_model/fdr_opening_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

TextEditingController amountController = TextEditingController();
final loanAmountTotalPayPercentage = StateProvider((ref) => 0.0);
final depositBankingType = StateProvider((ref) => ""); //islamic or convertional

List<AccountInfoModel> accountInfoList = [];

ProductInfoModel productInfoModel = ProductInfoModel();
AccInfoList accInfoObject = AccInfoList();

//dps
final dpsSelectedAmountPosition = StateProvider<double>((ref) => 0.0);
final dpsSelectedTenorPosition = StateProvider<double>((ref) => 0.0);
final dpsSelectedTenor = StateProvider<int>((ref) => 0);
final dpsSelectedAmount = StateProvider<double>((ref) => 0.0);
final dpsInterestRate = StateProvider<double>((ref) => 0.0);
final totalDpsOpeningAmount = StateProvider<String>((ref) => "");
final dpsMaturityAmount = StateProvider<String>((ref) => "");
final dpsInterestAmount = StateProvider<double>((ref) => 0.0);
List<AccInfoList> productInfoList = [];

Map<String, List<String>> tenureForAmount = {};

String amountStr = "";
String tenureStr = "";
//final List<int> tenureArray = [1, 3, 5, 8, 10];
//List<String> amountArray = ['250', '500', '1000', '1500', '2000', '2500'];
List<String> amountArray = [];
List<int> tenureArray = [];

String dpsInterestRateStr = "", matureAmount = "", depositAmount = "";
//late OverlayEntry loader;

class DpsSelectionWidget extends ConsumerStatefulWidget {
  const DpsSelectionWidget({super.key});

  @override
  ConsumerState<DpsSelectionWidget> createState() => _DpsSelectionWidget();
}

class _DpsSelectionWidget extends ConsumerState<DpsSelectionWidget>
    implements FdrProductTypeSelectionCallbacks, BankingTypeSelectionCallbacks {
  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });
    super.initState();
  }

  void initializeData() {
    if (accountInfoList.isNotEmpty) {
      accountInfoList.clear();
    }
    ref.read(selectedFdrProductTypeText.notifier).state = '';
    ref.read(selectedBankingTypePositionInt.notifier).state = -1;
    ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;
    ref.read(selectedBankingTypeText.notifier).state = '';

    ref.read(selectedFdAccountInfoPositionInt.notifier).state = -1;
    ref.read(selectedAccountNoText.notifier).state = '';
    ref.read(dpsMaturityAmount.notifier).state = '';
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;
    selectedAccountAvailableBalance = '';
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;
    // TODO: implement build
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).opening_dps, false),
            Expanded(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // Adjust as needed
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Adjust as needed
                mainAxisSize: MainAxisSize.min, // Adjust as needed

                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment
                              .spaceBetween, // Adjust as needed
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BankingTypeSelectionWidget(
                              bankingTypeSelectionCallbacks: this,
                              depositTypeStr: 'DPS',
                            ),
                            FdrLoadLinkAccountWidget(
                              fdrProductTypeSelectionCallbacks: this,
                              depositType: 'DPS',
                            ),
                            if (accountInfoList.isNotEmpty)
                              DPSCalculation(
                                  oneThirdHeight: oneThirdHeight, ref: ref),
                            if (accountInfoList.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, // Adjust as needed
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8.0),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        child: Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0),
                                              child: Text(
                                                  S.of(context).select_product,
                                                  style: textBody.copyWith(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          //crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(S.of(context).amount),
                                            Text(
                                              ref
                                                  .watch(dpsSelectedAmount)
                                                  .getCurrencyFormatedText(),
                                              style: textBody.copyWith(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (amountArray.isNotEmpty)
                                        Slider(
                                          value: ref
                                              .watch(dpsSelectedAmountPosition),
                                          min: 0,
                                          max: (amountArray.length - 1)
                                              .toDouble(),
                                          divisions: amountArray.length > 1
                                              ? amountArray.length - 1
                                              : null, //amountArray.length - 1,
                                          label: amountArray[ref
                                              .read(dpsSelectedAmountPosition)
                                              .round()],
                                          // .toInt()], //tumpa
                                          activeColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          onChanged: (double newValue) {
                                            setState(() {
                                              ref
                                                  .read(
                                                      dpsSelectedAmountPosition
                                                          .notifier)
                                                  .state = newValue;
                                              amountStr =
                                                  amountArray[newValue.toInt()];
                                              ref
                                                      .read(dpsSelectedAmount
                                                          .notifier)
                                                      .state =
                                                  double.parse(amountStr);
                                            });

                                            updateSliderValues();

                                            searchDepositStringFromArray(
                                                amountStr,
                                                ref
                                                    .read(dpsSelectedTenor)
                                                    .toStringAsFixed(0));
                                          },
                                        ),
                                      if (tenureArray.isNotEmpty &&
                                          tenureArray.length > 1)
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            // print('');
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            //crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(S.of(context).year),
                                              Text(
                                                'Year ${ref.watch(dpsSelectedTenor).toString()}',
                                                style: textBody.copyWith(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (tenureArray.isNotEmpty &&
                                          tenureArray.length > 1)
                                        Slider(
                                          value: ref
                                              .watch(dpsSelectedTenorPosition),
                                          min: 0,
                                          max: (tenureArray.length - 1)
                                              .toDouble(),
                                          // Only set divisions if there are more than one tenure options
                                          divisions: tenureArray.length > 1
                                              ? tenureArray.length - 1
                                              : null,
                                          label: tenureArray[ref
                                                  .read(
                                                      dpsSelectedTenorPosition)
                                                  .toInt()]
                                              .toString(),
                                          activeColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          onChanged: (double newValue) {
                                            setState(() {
                                              ref
                                                  .read(dpsSelectedTenorPosition
                                                      .notifier)
                                                  .state = newValue;
                                              tenureStr = tenureArray[
                                                      newValue.toInt()]
                                                  .toString(); // Convert int to String

                                              ref
                                                  .read(
                                                      dpsSelectedTenor.notifier)
                                                  .state = int.parse(tenureStr);
                                            });

                                            // updateSliderValues();

                                            searchDepositStringFromArray(
                                                ref
                                                    .read(dpsSelectedAmount)
                                                    .toStringAsFixed(0),
                                                tenureStr);
                                          },
                                        ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: accountInfoList.isNotEmpty
                              ? () async {
                                  AppHelper.unfocus();
                                  Navigator.of(context).pushNamed(
                                      '/DpsProductDetails',
                                      arguments: Tuple7(
                                          'DPS',
                                          ref.read(dpsSelectedAmount),
                                          ref.read(dpsSelectedTenor),
                                          accInfoObject,
                                          0.0,
                                          accountInfoList,
                                          productInfoModel));
                                }
                              : null,
                          text: S.of(context).next_arrow,
                          isDefault: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onBankingTypeSelection(
      LoadAccountProductBankingResponseData data, String cbsType) {
    // TODO: implement onBankingTypeSelection
    ref.read(depositBankingType.notifier).state = cbsType;
    print('banking type is: $cbsType');
    ref.read(selectedFdrProductTypeText.notifier).state = '';
    ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
    setState(() {
      accountInfoList.clear();
    });
    //ref.read(selectedFdrProductTypeText.notifier).state = '';
    //ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
  }

  @override
  void onFdrProductTypeSelection(
      List<AccountInfoModel> accList,
      ProductInfoModel data,
      String productName,
      List<ProductInfoModel> productList) {
    // TODO: implement onFdrProductTypeSelection
    ref.read(dpsSelectedAmountPosition.notifier).state = 0.0;
    ref.read(dpsSelectedTenorPosition.notifier).state = 0.0;
    accountInfoList.clear();
    setState(() {
      accountInfoList.addAll(accList);
    });

    productInfoModel = data;

    if (accountInfoList.isNotEmpty) {
      getDpsProductTenorList(ref);
    } else {
      if (ref.read(depositBankingType) == 'ICBS') {
        showCustomSnackBar(ref.context, S.of(ref.context).no_islamic_account,
            isError: true);
      } else {
        showCustomSnackBar(
            ref.context, S.of(ref.context).no_conventional_account,
            isError: true);
      }
    }

    setState(() {});
  }

  Future<void> getDpsProductTenorList(WidgetRef ref) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(ref.context, S.of(ref.context).no_internet,
            isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(ref.context);
    // ignore: use_build_context_synchronously
    AppHelper.showLoader(ref.context, loader);

    DepositAccountProductInfoV2Response data = await ref.read(
        accountProductInfoProvider(DepositProductInfoRequestData(
                prodType: await 'DPS'.encrypted(),
                productCode: await productInfoModel.productCode!.encrypted(),
                subProductCode:
                    await productInfoModel.productSubCode!.encrypted(),
                cbsType: await ref.read(depositBankingType).encrypted()))
            .future);

    AppHelper.hideLoader(loader);
    if (data.globalResponse != null &&
        data.globalResponse!.isValid! &&
        data.data != null) {
      if (data.data!.accountInfoList != null &&
          data.data!.accountInfoList!.isNotEmpty) {}
      productInfoList = data.data!.accountInfoList!;
      if (data.data!.accountInfoList != null &&
          data.data!.accountInfoList!.isNotEmpty) {
        AccInfoList singleData = data.data!.accountInfoList![0];
        accInfoObject = singleData;
        String s = singleData.amountVsTenor ?? '';
        int idx = s.indexOf(":");
        List parts = [s.substring(0, idx).trim(), s.substring(idx + 1).trim()];

        // print('nadia parts[0] string is: ${parts[0]}');
        // print('nadia parts[0] string is: ${parts[1]}');

        ref.read(dpsSelectedAmount.notifier).state =
            double.parse('${parts[0]}');

        ref.read(dpsSelectedTenor.notifier).state = int.parse('${parts[1]}');
        amountStr = parts[0];
        tenureStr = parts[1];
        populateSliderValues(productInfoList);
        searchDepositStringFromArray(amountStr, tenureStr);
      } else {
        showCustomSnackBar(ref.context,
            await data.globalResponse!.executionMessage!.decrypted(),
            isError: true);
      }

      // print('nadia accInfoObject amountvsTemor: ${singleData.amountVsTenor}');
    }
  }

  void searchDepositStringFromArray(
      String amountSelected, String tenorSelected) {
    String amountTenureStr = "";
    String amount = amountSelected;
    String tenor = tenorSelected;

    if (amount != '' && tenor != '') {
      amountTenureStr = '$amount:$tenor'; // amount + ":" + tenor; '250:1';
    }
    for (int i = 0; i < productInfoList.length; i++) {
      if (productInfoList[i].amountVsTenor! == amountTenureStr) {
        accInfoObject = productInfoList[i];
        ref.read(dpsInterestRate.notifier).state =
            double.parse(accInfoObject.interestRate!);
        ref.read(dpsMaturityAmount.notifier).state =
            accInfoObject.maturityAmount!;
        ref.read(totalDpsOpeningAmount.notifier).state =
            accInfoObject.depositAmount!;

        calculateDepositMaturity(
            ref.read(totalDpsOpeningAmount), ref.read(dpsMaturityAmount));
        break;
      }
    }
  }

  void populateSliderValues(List<AccInfoList> accInfoLists) {
    //amountStringArray
    tenureForAmount.clear();
    tenureArray.clear();
    amountArray.clear();

    for (var accInfo in accInfoLists) {
      String amountVsTenor = accInfo.amountVsTenor!;
      List<String> parts = amountVsTenor.split(":");
      String amountValue = parts[0];
      String yearValue = parts[1];

      if (tenureForAmount.containsKey(amountValue)) {
        tenureForAmount[amountValue]?.add(yearValue);
      } else {
        tenureForAmount[amountValue] = [yearValue];
        amountArray.add(amountValue);
      }
    }

    String minAmountValue = accInfoLists.first.amountVsTenor!.split(":")[0];

    if (tenureForAmount.containsKey(amountStr)) {
      List<String>? years = tenureForAmount[amountStr];
      if (years != null && years.isNotEmpty) {
        tenureArray.clear();
        for (int j = 0; j < years.length; j++) {
          tenureArray.add(int.parse(years[j]));
        }
      }
    }
    // if (tenureArray.isNotEmpty) {}
    setState(() {});
  }

  void updateSliderValues() {
    tenureArray.clear();

    if (tenureForAmount.containsKey(amountStr)) {
      List<String> years = tenureForAmount[amountStr]!;
      for (String year in years) {
        tenureArray.add(int.parse(year));
      }
    }

    if (tenureArray.isNotEmpty) {
      String firstYearStr = tenureArray[0].toString();
      tenureStr = firstYearStr;

      setState(() {
        ref.read(dpsSelectedTenor.notifier).state = int.parse(firstYearStr);
        ref.read(dpsSelectedTenorPosition.notifier).state = 0.0;
      });
    }
    if (tenureArray.isNotEmpty) {}
  }

  Future<void> calculateDepositMaturity(
      String depositAmount, String dpsMaturityAmount) async {
    double depositValue = double.parse(depositAmount);
    double matureAmountValue = double.parse(dpsMaturityAmount);
    double interestAmount = matureAmountValue - depositValue;
    ref.read(dpsInterestAmount.notifier).state = interestAmount;
    double depositPercantage = (depositValue / matureAmountValue);

    ref.read(loanAmountTotalPayPercentage.notifier).state = depositPercantage;
    setState(() {});
  }
}

class DPSCalculation extends StatefulWidget {
  const DPSCalculation({
    super.key,
    required this.oneThirdHeight,
    required this.ref,
  });

  final double oneThirdHeight;
  final WidgetRef ref;

  @override
  State<DPSCalculation> createState() => _DPSCalculationState();
}

class _DPSCalculationState extends State<DPSCalculation> {
  @override
  Widget build(BuildContext context) {
    // Get screen width to adapt the UI
    double screenHeight = MediaQuery.of(context).size.height * 0.18;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.ref
                                .watch(dpsInterestAmount)
                                .getCurrencyFormatedText(),
                            style: textSmallBold,
                          ),
                          Text(
                            widget.ref.read(depositBankingType) == 'ICBS'
                                ? S.of(context).total_profit
                                : S.of(context).total_interest,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.buttonPrimary ??
                              Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.ref
                                .watch(totalDpsOpeningAmount)
                                .toDoubleWithTwoDecimals()
                                .getCurrencyFormatedText(),
                            style: textSmallBold,
                          ),
                          Text(
                            S.of(context).deposit_amount,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: screenHeight < 150 ? 150 : screenHeight,
                  width: screenHeight < 150 ? 150 : screenHeight,
                  child: CircularProgressIndicator(
                    strokeWidth: 10,
                    value: widget.ref.watch(loanAmountTotalPayPercentage),
                    valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context)
                            .extension<CustomThemes>()
                            ?.buttonPrimary ??
                        Theme.of(context).colorScheme.primary),
                    backgroundColor: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  children: [
                    Text(
                      widget.ref
                          .watch(dpsMaturityAmount)
                          .toDoubleWithTwoDecimals()
                          .getCurrencyFormatedText(),
                      style: textSmallBold,
                    ),
                    Text(
                      S.of(context).maturity_amount,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: textSmall.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cardTwoGrStart,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.ref.watch(dpsInterestRate)}%',
                            style: textSmallBold,
                          ),
                          Text(
                            widget.ref.read(depositBankingType) == 'ICBS'
                                ? S.of(context).profit_rate
                                : S.of(context).interest_rate,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cardThreeGrStart,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              widget.ref
                                  .watch(dpsSelectedTenor)
                                  .toStringAsFixed(0),
                              style: textSmallBold),
                          Text(
                            S.of(context).year,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
