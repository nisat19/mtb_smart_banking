import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_dropdown_selection_commons%20.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

class DpsProductDetails extends ConsumerStatefulWidget {
  late Tuple7<String, double, int, AccInfoList, double, List<AccountInfoModel>,
      ProductInfoModel> selectedFdrData;

  DpsProductDetails({super.key, required this.selectedFdrData});
  @override
  ConsumerState<DpsProductDetails> createState() => _DpsProductDetails();
}

class _DpsProductDetails extends ConsumerState<DpsProductDetails>
    implements FdrSourceAccInfoSelectionCallbacks {
  final isAgreed = StateProvider((ref) => false);
  late String depositType;
  late double amountPerMonth;
  late int tenor;
  late AccInfoList accInfoObj;
  late double rateOfInterest;
  late double totalDepositedAmount;
  late double maturityAmount;
  late List<AccountInfoModel> sourceAccInfoList;
  late AccountInfoModel accountInfoObj = AccountInfoModel();
  late ProductInfoModel productInfoObj = ProductInfoModel();
  String selectedAccountNo = '';
  String sourceAvailableBalance = '';
  String yearStr = '';

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    depositType = widget.selectedFdrData.item1;
    amountPerMonth = widget.selectedFdrData.item2;
    tenor = widget.selectedFdrData.item3;
    accInfoObj = widget.selectedFdrData.item4;
    if (depositType == "DPS") {
      rateOfInterest = double.parse(accInfoObj.interestRate!);
      totalDepositedAmount = amountPerMonth;
      maturityAmount = double.parse(accInfoObj.maturityAmount!);
    } else {
      rateOfInterest = double.parse(accInfoObj.interestRate!); //crash for dps
      totalDepositedAmount = widget.selectedFdrData.item5;
      maturityAmount = widget.selectedFdrData.item2;
    }

    sourceAccInfoList = widget.selectedFdrData.item6;
    productInfoObj = widget.selectedFdrData.item7;

    if (tenor > 1) {
      yearStr = 'years';
    } else {
      yearStr = 'year';
    }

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
              extendedAppbar(context, S.of(context).product_details, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                            right: 8.0,
                            top: 8.0,
                            bottom: 0.0,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '$depositType ${S.of(context).account_details}',
                                          style: textBody.copyWith(
                                              fontWeight: FontWeight
                                                  .bold), //textMedium.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        if (depositType == "DPS")
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Amount Per Month',
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                              Text(
                                                amountPerMonth
                                                    .getCurrencyFormatedText(),
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                            ],
                                          ),
                                        if (depositType == "DPS")
                                          const Divider(
                                            color: Colors.grey,
                                          ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Tenor',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            Text(
                                              '${tenor.toString()} $yearStr',
                                              //tenor.toString() + 'year',
                                              // ref.watch(fdrTenor).toString(),
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            (ref.read(depositBankingType) ==
                                                    'ICBS')
                                                ? Text(
                                                    'Rate of Profit',
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  )
                                                : Text(
                                                    'Rate of Interest',
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                            Text(
                                              '${rateOfInterest.toStringAsFixed(2)}%',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Deposited Amount',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            Text(
                                              double.parse(widget
                                                          .selectedFdrData
                                                          .item4
                                                          .depositAmount ??
                                                      "0")
                                                  .getCurrencyFormatedText(),
                                              //ref.read(totalFdrOpeningAmount),
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Maturity Amount',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            Text(
                                              maturityAmount
                                                  .getCurrencyFormatedText(),
                                              //ref.read(maturityAmount),
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 0.0,
                                ),
                                Column(
                                  children: [
                                    SizedBox(
                                      height: minHeight,
                                    ),
                                    FdrSourceAccInfoWidget(
                                      fdrSourceAccInfoSelectionCallbacks: this,
                                      accList: sourceAccInfoList,
                                      showNomineeInfo: false,
                                    )
                                  ],
                                ),
                                if (depositType == "DPS")
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Container(
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion(),
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            S.of(context).note,
                                            style: textBody.copyWith(
                                                fontWeight: FontWeight
                                                    .bold), //textMedium.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          const Divider(
                                            color: Colors.grey,
                                          ),
                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "1. Your DPS installment amount will be collected on the DPS opening date (i.e., today's date) every month. Please keep enough balance in your link account.",
                                                  style: textBody.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '1. Your DPS installment will be collected on 20th day of each month. Please keep enough balance in your link account.',
                                                  style: textBody.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding:
                                                  0.0), //.copyWith(fontWeight: FontWeight.bold)

                                          // const SizedBox(
                                          //   height: 8.0,
                                          // ),
                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "2. Users must visit the branch for DPS closure request",
                                                  style: textBody.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '2. Users must visit the branch for DPS closure request',
                                                  style: textBody.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding: 0.0),
                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "3.	Nominee of the DPS will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.",
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '3. Nominee of the DPS will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context).colorScheme.primary),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding: 0.0),

                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "4.	Beneficiary name in the DPS shall be same as the respective link account.",
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '4. Beneficiary name in DPS shall be same as respective link account.',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context).colorScheme.primary),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding: 0.0),

                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "5.	The tentative maturity amount is for reference purpose only. As the distributable income earned by MTB YAQEEN varies each month, the ultimate maturity amount may differ from the tentative one.",
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '5. The maturity amount mentioned for the DPS account shall be paid subject to payment of all installments on time and the deduction of tax, excise duty etc. imposed by the Government from time to time.',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context).colorScheme.primary),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding: 0.0),

                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "6.	The ultimate maturity amount for the DPS account shall be paid subject to payment of all installments on time and the deduction of tax, excise duty etc. imposed by the Government from time to time. ",
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                  textAlign: TextAlign.justify)
                                              : Text(
                                                  '6. It is only applicable for Individual Customer maintaining individual account with MTB.',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context).colorScheme.primary),
                                                  textAlign: TextAlign.justify),
                                          CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              verticalPadding: 5.0,
                                              horizontalPadding: 0.0),

                                          (ref.read(depositBankingType) ==
                                                  'ICBS')
                                              ? Text(
                                                  "7. It is only applicable for Individual Customers maintaining individual accounts with MTB YAQEEN",
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                  textAlign: TextAlign.justify)
                                              :  Text('', style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: S.of(context).back_arrow,
                            isDefault: false,
                            color: Theme.of(context).colorScheme.secondary,
                            onPressed: () {
                              ref.read(selectedAccountNoText.notifier).state =
                                  '';
                              selectedAccountAvailableBalance = '';
                              ref
                                  .read(
                                      selectedFdAccountInfoPositionInt.notifier)
                                  .state = -1;
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: selectedAccountNo.isNotEmpty
                                ? () {
                                    if (GlobalConfiguration()
                                            .getValue("NEED_BALANCE_CHECK") &&
                                        sourceAvailableBalance
                                                .toDoubleWithTwoDecimals() <
                                            totalDepositedAmount) {
                                      showCustomSnackBar(
                                          context,
                                          S
                                              .of(context)
                                              .cannot_transfer_more_than_avaibaile_balacne,
                                          isWarning: true);
                                      return;
                                    }

                                    FdrCreationInfo depositCreation =
                                        FdrCreationInfo(
                                            depositCreationTypeStr: depositType,
                                            accountInfoModel: accountInfoObj,
                                            totalDepositOpeningAmount:
                                                totalDepositedAmount.toString(),
                                            depositBankingTypeStr: depositType,
                                            depositTenor: tenor,
                                            accInfoListObj: accInfoObj,
                                            productInfoModelObj: productInfoObj,
                                            tenureType: '',
                                            paymentMethod: '',
                                            transferAccount: '',
                                            accNomineeInfoList: []);

                                    Navigator.of(context).pushNamed(
                                        '/FdrDpsOpeningTermCondition',
                                        arguments: depositCreation);
                                  }
                                : null,
                            text: S.of(context).next_arrow,
                            isDefault: true,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  @override
  void onFdrSourceAccInfoSelection(AccountInfoModel data, String accountNo,
      String availableBalance, bool nomineeInfoIsFound) {
    //tumpa
    // TODO: implement onFdrSourceAccInfoSelection
    print('selected accountNo is: $accountNo');
    sourceAvailableBalance = availableBalance.replaceCommasBdt();
    accountInfoObj = data;
    setState(() {
      selectedAccountNo = accountNo;
    });
  }
}
