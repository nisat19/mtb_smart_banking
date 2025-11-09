import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/fdr/fdr_calculation.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_interest_transfer_source_acc_info.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_dropdown_selection_commons%20.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/view_model/fdr_opening_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

final amountInterestPercentage = StateProvider((ref) => 0.0);
final fdrTenor = StateProvider((ref) => 0);
final fdrAccInfoProvider = StateProvider<AccInfoList?>((ref) => null);
final fdrInterestAmount = StateProvider((ref) => 0.0);

class FdrSelectionWidget extends ConsumerStatefulWidget {
  const FdrSelectionWidget({super.key});

  @override
  ConsumerState<FdrSelectionWidget> createState() => _FdrSelectionWidget();
}

class _FdrSelectionWidget extends ConsumerState<FdrSelectionWidget>
    implements
        StringValueSelectionBottomSheetCallback,
        BankingTypeSelectionCallbacks,
        FdrProductTypeSelectionCallbacks,
        FdrProductInfoSelectionCallbacks,
        FdrSourceAccInfoSelectionCallbacks,
        FdrInterestSourceSelectionCallbacks {
  final FocusNode _focusNode = FocusNode();
  TextEditingController amountController = TextEditingController();
  final loanAmountTotalPayPercentage = StateProvider((ref) => 0.0);
  final totalFdrOpeningAmount = StateProvider((ref) => "");
  final interestRate = StateProvider((ref) => 0.0);
  List<AccountInfoModel> accountInfoList = [];
  List<ProductInfoModel> productInfoList = [];
  List<AmountVsTenureModel> amountVsTenorList = [];
  String tenorType = '';
  ProductInfoModel productInfoModel = ProductInfoModel();
  AccInfoList accInfoObject = AccInfoList();
  AmountVsTenureModel amountTenorObject = AmountVsTenureModel();
  AccountInfoModel accountInfoObj = AccountInfoModel();
  String selectedAccountNo = '';
  String depositBankingTypeStr = "";
  bool nomineeInfoHasFound = false;
  String tenureTypeStr = "";
  String selectedTenor = "";
  String fdrInterestTransferAccount = "";
  String sourceAvailableBalance = '';
  String errorTextForAmount = '';
  final selectedPaymentTypeMethod = StateProvider<String>((ref) => '');
  final showCalculatorProvider = StateProvider<bool>((ref) => false);
  late double minAmount;
  late double maxAmount;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });
    // _focusNode.addListener(_onFocusChange);

    _focusNode.addListener(() {
      print("HasFocus: ${_focusNode.hasFocus}");
      if (!_focusNode.hasFocus) {
        ref.read(showCalculatorProvider.notifier).state =
            amountController.text.isNotEmpty ? true : false;
        getInterestMaturityAmount(context, amountController.text.trim());
      } else {
        ref.read(showCalculatorProvider.notifier).state = false;
      }
    });
    super.initState();
  }

  void initializeData() {
    if (accountInfoList.isNotEmpty) {
      accountInfoList.clear();
    }
    ref.read(selectedBankingTypePositionInt.notifier).state = -1;
    ref.read(selectedBankingTypeText.notifier).state = '';
    ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
    ref.read(selectedFdrProductTypeText.notifier).state = '';
    //for account selection
    ref.read(selectedFdAccountInfoPositionInt.notifier).state = -1;
    ref.read(selectedAccountNoText.notifier).state = '';
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;
    selectedAccountAvailableBalance = '';

    ref.read(selectedValue.notifier).state = '';
    ref.read(selectedValuePosition.notifier).state = -1;

    ref.read(selectedInterestAccountNoText.notifier).state = '';
    ref.read(selectedFdrInterestAccountPositionInt.notifier).state = -1;
    ref.read(fdrAccInfoProvider.notifier).state = null;
  }

  @override
  void dispose() {
    _focusNode.dispose(); // Dispose the focus node when the widget is destroyed
    super.dispose();
  }

  Future<void> getInterestMaturityAmount(context, String amount) async {
    // ProductInfoModel productInfoModel = ref.watch(fdrProductTypeDataState);
    //min amount max amount check
    selectedAccountNo = '';
    ref.read(selectedPaymentTypeMethod.notifier).state = '';
    nomineeInfoHasFound = false;

    ref.read(showCalculatorProvider.notifier).state = false;
    if (amount == '') {
      showCustomSnackBar(context, S.of(context).enter_amount, isError: true);
      return;
    }
    if (tenureTypeStr == '') {
      showCustomSnackBar(context, 'Please select FDR type', isError: true);
      return;
    }
//double
    minAmount = double.parse(
        productInfoModel.minDepositAmount!); // Minimum allowed amount
    maxAmount = double.parse(productInfoModel.maxDepositAmount!);
    // Maximum allowed amount
    double inputAmount = double.parse(amount);

    // Check if input amount is within the range
    if (inputAmount >= minAmount && inputAmount <= maxAmount) {
      print("Input amount is within the allowed range.");
    } else {
      String alertTxt =
          '- FDR opening minimum amount is: ${productInfoModel.minDepositAmount != null ? AppHelper.getCurrencyFormatedText(double.parse(productInfoModel.minDepositAmount!), S.of(context).currency_bdt) : "৳ 0"} \n- Maximum amount is: ${productInfoModel.maxDepositAmount != null ? AppHelper.getCurrencyFormatedText(double.parse(productInfoModel.maxDepositAmount!), S.of(context).currency_bdt) : "৳ 0"}.\n- Please enter allowed amount.';
      setState(() {
        errorTextForAmount = alertTxt;
      });

      //showCustomSnackBar(context, alertTxt, isError: true);
      return;
    }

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
    /*
     "ProdType": "yIVAEs3yPoXwg8tEUrfL9A==",
        "CbsType": "3oeFN+nNZ40Ukk+pGV7xyA==",
        "ProductCode": "2boShnllwQvmarKF1qOeyQ==",
        "SubProductCode": "7O2C5nyolhiMn2ym9UO/Qw==",
        "Amount": "100000",
        "Tenure": "91",
        "TenureType": "D"

    */

    DepositAccountProductInfoV2Response data = await ref.read(
        accountProductInfoProvider(DepositProductInfoRequestData(
                prodType: await 'FDR'.encrypted(),
                productCode: await productInfoModel.productCode!.encrypted(),
                subProductCode:
                    await productInfoModel.productSubCode!.encrypted(),
                cbsType: await depositBankingTypeStr.encrypted(),
                amount: amount,
                tenure: selectedTenor,
                tenureType: tenureTypeStr))
            .future);

    AppHelper.hideLoader(loader);
    if (data.globalResponse != null &&
        data.globalResponse!.isValid! &&
        data.data != null) {
      if (data.data!.accountInfoList!.isNotEmpty) {
        ref.read(showCalculatorProvider.notifier).state = true;
        AccInfoList maturityInterestObj = data.data!.accountInfoList![0];
        ref.read(fdrAccInfoProvider.notifier).state = maturityInterestObj;
        ref.read(interestRate.notifier).state =
            double.parse(maturityInterestObj.interestRate!);

        if (ref.read(fdrAccInfoProvider) != null &&
            ref.read(fdrAccInfoProvider)!.maturityAmount == null) {
          showCustomSnackBar(
              context, 'Fdr product maturity amount is getting null',
              isError: true);
          return;
        }
        double depositValue = double.parse(amount);
        double matureAmountValue =
            double.parse(ref.read(fdrAccInfoProvider)!.maturityAmount!);
        double interestAmount = matureAmountValue - depositValue;
        ref.read(fdrInterestAmount.notifier).state = interestAmount;
        double depositPercantage = (depositValue / matureAmountValue);
        ref.read(amountInterestPercentage.notifier).state = depositPercantage;
        ref.read(selectedPaymentTypeMethod.notifier).state = '';
        ref.read(selectedValue.notifier).state = '';
        ref.read(selectedValuePosition.notifier).state = -1;
        ref.read(selectedInterestAccountNoText.notifier).state = '';
        ref.read(selectedFdrInterestAccountPositionInt.notifier).state = -1;
      }
    } else {
      ref.read(showCalculatorProvider.notifier).state = false;

      showCustomSnackBar(
          context, await data.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  // void getInterestMaturityAmountTest(String amount) {
  //   print("Nadia Calling API with amount: $amount");
  // }

  @override
  Widget build(BuildContext context) {
    final fdrAccInfoState = ref.watch(fdrAccInfoProvider);
    final fdrInterestAmountState = ref.watch(fdrInterestAmount);
    final fdrInterestPercState = ref.watch(amountInterestPercentage);
    final showCalculatorState = ref.watch(showCalculatorProvider);
    final paymentTypeForFdr = ref.watch(selectedPaymentTypeMethod);

    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;
    return GestureDetector(
      onTap: () {
        AppHelper.hideKeyboard(context);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
              extendedAppbar(context, S.of(context).opening_fdr, false),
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
                        child: Column(
                          children: [
                            BankingTypeSelectionWidget(
                              bankingTypeSelectionCallbacks: this,
                              depositTypeStr: 'FDR',
                            ),
                            FdrLoadLinkAccountWidget(
                              fdrProductTypeSelectionCallbacks: this,
                              depositType: 'FDR',
                            ),
                            // if (accountInfoList.isEmpty){

                            // }
                            FdrProductInfoWidget(
                                fdrProductInfoSelectionCallbacks: this,
                                amountVsTenorList: amountVsTenorList),
                            if (selectedTenor.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: Text(
                                          'Amount:',
                                          textAlign: TextAlign.start,
                                          style: textBody.copyWith(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          // color:
                                          //     Colors.white, // Background color
                                          borderRadius: BorderRadius.circular(
                                              8.0), // Rounded corners
                                          // boxShadow: [
                                          //   BoxShadow(
                                          //     color: Colors.grey.withOpacity(
                                          //         0.3), // Shadow color
                                          //     spreadRadius: 2,
                                          //     blurRadius: 4,
                                          //     offset: const Offset(
                                          //         0, 3), // Shadow position
                                          //   ),
                                          // ],
                                        ),
                                        child: TextField(
                                          controller: amountController,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                          autofocus: true,
                                          cursorColor: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                          textInputAction: TextInputAction.done,
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(
                                                10),
                                          ],
                                          focusNode:
                                              _focusNode, // Assign the focus node to the TextField
                                          onChanged: (text) {
                                            String amountTxt = text.trim();
                                            ref
                                                .read(totalFdrOpeningAmount
                                                    .notifier)
                                                .state = amountTxt;

                                            setState(() {});
                                          },
                                          decoration: InputDecoration(
                                            fillColor: Colors.transparent,
                                            filled: true,
                                            hintText: 'Enter amount',
                                            hintStyle: textBody.copyWith(
                                                fontSize: 13,
                                                color: Colors.grey),
                                            border: const OutlineInputBorder(),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 12.0,
                                                    horizontal: 16.0),
                                          ),
                                          maxLines: 1,
                                          keyboardType: TextInputType.number,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ), //                  if (accountInfoList.isNotEmpty)
                            showCalculatorState &&
                                    accountInfoList.isNotEmpty &&
                                    fdrAccInfoState != null &&
                                    fdrAccInfoState.maturityAmount != null
                                ? Column(
                                    children: [
                                      FDRCalculation(
                                        oneThirdHeight: oneThirdHeight,
                                        interestAmount: fdrInterestAmountState,
                                        openingAmount: amountController.text,
                                        interestPercentage:
                                            fdrInterestPercState,
                                        maturityAmount:
                                            fdrAccInfoState.maturityAmount!,
                                        fdrTenorAmt: amountTenorObject
                                            .tenureDescription!, //selectedTenor,
                                        interestRate:
                                            fdrAccInfoState.interestRate!,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Wrap(
                                          children: [
                                            FdrSourceAccInfoWidget(
                                              fdrSourceAccInfoSelectionCallbacks:
                                                  this,
                                              accList: accountInfoList,
                                              showNomineeInfo: true,
                                            )
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Wrap(
                                          children: [
                                            StringValueSelectionBottomSheet(
                                                title: 'a Renewal Type',
                                                valueList: [
                                                  'Renewal principal and ${ref.read(depositBankingType) == 'ICBS' ? 'profit' : 'interest'}',
                                                  'Renewal principal and credit ${ref.read(depositBankingType) == 'ICBS' ? 'profit' : 'interest'} to link account',
                                                ],
                                                callback: this),
                                            SizedBox(
                                              height: minHeight * 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (paymentTypeForFdr == 'T')
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Wrap(
                                            children: [
                                              FdrInterestTransferSourceAccInfo(
                                                  fdrInterestSourceSelectionCallbacks:
                                                      this,
                                                  accList: accountInfoList)
                                            ],
                                          ),
                                        ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          decoration: CustomStyle.of(context)
                                              .getCBoxdecortion(),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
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
                                                        "1.	It is only applicable for Individual Customers maintaining individual accounts with MTB YAQEEN.",
                                                        style: textBody
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                        textAlign:
                                                            TextAlign.justify)
                                                    : Text(
                                                        '1.	It is only applicable for Individual Customer maintaining individual account with MTB.',
                                                        style:
                                                            textBody.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                        textAlign:
                                                            TextAlign.justify),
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
                                                        "2.	The ultimate maturity amount for the TD account shall be paid subject to the deduction of tax, excise duty etc. imposed by the Government from time to time. ",
                                                        style: textBody
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                        textAlign:
                                                            TextAlign.justify)
                                                    : Text(
                                                        '2. The FDR will be auto-renewal, and users must visit the branch for closure requests.',
                                                        style:
                                                            textBody.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                        textAlign:
                                                            TextAlign.justify),
                                                CustomDivider(
                                                    dividerColor:
                                                        Colors.grey.shade300,
                                                    verticalPadding: 5.0,
                                                    horizontalPadding: 0.0),

                                                (ref.read(depositBankingType) == 'ICBS')
                                                    ? Text("3.	Nominee of the TD account will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.",
                                                        style: textBody.copyWith(
                                                            color: Theme.of(context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(context)
                                                                    .colorScheme
                                                                    .primary),
                                                        textAlign:
                                                            TextAlign.justify)
                                                    : Text('3.	Nominee of the FDR will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.',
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
                                                (ref.read(depositBankingType) == 'ICBS')
                                                    ? Text("4.	Beneficiary name in TD account shall be same as respective link account.",
                                                        style: textBody.copyWith(
                                                            color: Theme.of(context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(context)
                                                                    .colorScheme
                                                                    .primary),
                                                        textAlign:
                                                            TextAlign.justify)
                                                    : Text('4.	Beneficiary name in FDR shall be same as respective link account.',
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
                                                (ref.read(depositBankingType) == 'ICBS')
                                                    ? Text("5.	The maximum account opening balance for a Term Deposit (TD) account will be the same as the maximum allowable fund transfer limit through the MTB Neo app, while the minimum account opening balance will be BDT 10,000.",
                                                        style: textBody.copyWith(
                                                            color: Theme.of(context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(context)
                                                                    .colorScheme
                                                                    .primary),
                                                        textAlign:
                                                            TextAlign.justify)
                                                    : Text('5.	Maximum limit of FD booking will be maximum allowable fund transfer limit through MTB Neo App and Minimum would be BDT 50,000.',
                                                        style: textBody.copyWith(
                                                            color: Theme.of(context)
                                                                    .extension<CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(context).colorScheme.primary),
                                                        textAlign: TextAlign.justify),

                                                /* if (ref.read(depositBankingType) !=
                                                    'ICBS')
                                                  Column(
                                                    children: [
                                                      CustomDivider(
                                                          dividerColor:
                                                              Colors.grey.shade300,
                                                          verticalPadding: 5.0,
                                                          horizontalPadding: 0.0),
                                                      Text(
                                                          '4.	Beneficiary name in FDR shall be same as respective link account.',
                                                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                          textAlign:
                                                              TextAlign.justify),
                                                      CustomDivider(
                                                          dividerColor:
                                                              Colors.grey.shade300,
                                                          verticalPadding: 5.0,
                                                          horizontalPadding: 0.0),
                                                      Text(
                                                          '5. The FDR will be auto-renewal, and users must visit the branch for closure requests.',
                                                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                          textAlign:
                                                              TextAlign.justify),
                                                    ],
                                                  ), */

                                                // CustomDivider(
                                                //     dividerColor:
                                                //         Colors.grey.shade300,
                                                //     verticalPadding: 5.0,
                                                //     horizontalPadding: 0.0),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : errorTextForAmount.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text("Note",
                                                style: textBodyBold.copyWith(
                                                  color: Colors.redAccent,
                                                )),
                                            Text(errorTextForAmount,
                                                style: textSmall.copyWith(
                                                  color: Colors.redAccent,
                                                )),
                                          ],
                                        ),
                                      )
                                    : Container()
                          ],
                        ),
                      ),
                    ),
                    CustomButton(
                      onPressed: (accountInfoList.isNotEmpty &&
                              selectedAccountNo.isNotEmpty &&
                              paymentTypeForFdr.isNotEmpty &&
                              nomineeInfoHasFound &&
                              (amountController.text != '' &&
                                  (double.parse(amountController.text)) >=
                                      minAmount &&
                                  (amountController.text != '' &&
                                      double.parse(amountController.text) <=
                                          maxAmount)))
                          ? () {
                              if (GlobalConfiguration()
                                      .getValue("NEED_BALANCE_CHECK") &&
                                  sourceAvailableBalance
                                          .toDoubleWithTwoDecimals() <
                                      (double.parse(amountController.text))) {
                                showCustomSnackBar(
                                    context,
                                    S
                                        .of(context)
                                        .cannot_transfer_more_than_avaibaile_balacne,
                                    isWarning: true);
                                return;
                              }

                              if (paymentTypeForFdr == 'T' &&
                                  fdrInterestTransferAccount == '') {
                                showCustomSnackBar(
                                    context,
                                    S
                                        .of(context)
                                        .select_interest_transfer_account,
                                    isWarning: true);
                                return;
                              }

                              AppHelper.unfocus();
                              FdrCreationInfo depositCreation = FdrCreationInfo(
                                  depositCreationTypeStr: 'FDR',
                                  accountInfoModel: accountInfoObj,
                                  totalDepositOpeningAmount:
                                      ref.read(totalFdrOpeningAmount),
                                  depositBankingTypeStr: depositBankingTypeStr,
                                  depositTenor: ref.read(fdrTenor),
                                  accInfoListObj: accInfoObject,
                                  productInfoModelObj: productInfoModel,
                                  fdrInterestRate:
                                      ref.read(interestRate).toString(),
                                  fdrMaturityAmount: fdrAccInfoState != null &&
                                          fdrAccInfoState.maturityAmount != null
                                      ? fdrAccInfoState.maturityAmount
                                      : "0",
                                  tenureType: tenorType,
                                  paymentMethod: paymentTypeForFdr,
                                  transferAccount: fdrInterestTransferAccount,
                                  accNomineeInfoList: []);

                              Navigator.of(context).pushNamed(
                                '/FdrDpsOpeningTermCondition',
                                arguments: depositCreation,
                              );
                            }
                          : null,
                      text: S.of(context).next_arrow,
                      isDefault: true,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<AmountVsTenureModel> getAmountVsTenureByProductName(String productName) {
    // Iterate through the productList to find the product by name
    for (var product in productInfoList) {
      if (product.productName == productName) {
        return product.amountVsTenureList!;
      }
    }
    // Return an empty list if the product name is not found
    return [];
  }

  @override
  void onStringValueSelected(String value, int intPosition) {
    // TODO: implement onStringValueSelected
    //'Renewal principal and interest',
    //'Renewal principal and credit interest to link account',
    String paymentMethodType = '';
    if (value ==
        'Renewal principal and ${ref.read(depositBankingType) == 'ICBS' ? 'profit' : 'interest'}') {
      paymentMethodType = 'R';
      fdrInterestTransferAccount = '';
      ref.read(selectedInterestAccountNoText.notifier).state = '';
      ref.read(selectedFdrInterestAccountPositionInt.notifier).state = -1;
    } else {
      paymentMethodType = 'T';
    }
    ref.read(selectedPaymentTypeMethod.notifier).state = paymentMethodType;

    // setState(() {
    //   //selectedRenewal = value;
    //   paymentMethod = paymentMethodType;
    // });
  }

  @override
  void onBankingTypeSelection(
      LoadAccountProductBankingResponseData data, String cbsType) {
    // TODO: implement onBankingTypeSelection
    selectedTenor = '';
    tenureTypeStr = '';
    amountController.text = '';
    errorTextForAmount = '';
    ref.read(depositBankingType.notifier).state = cbsType;
    print('banking type is: $cbsType');
    depositBankingTypeStr = cbsType;

    ref.read(selectedFdrProductTypeText.notifier).state = '';
    ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;
    setState(() {
      accountInfoList.clear();
    });
  }

  @override
  void onFdrProductTypeSelection(
      //tumpa
      List<AccountInfoModel> accList,
      ProductInfoModel data,
      String productName,
      List<ProductInfoModel> productList) {
    // TODO: implement onFdrProductTypeSelection

    // accountInfoList = accList;
    if (accountInfoList.isNotEmpty) {
      accountInfoList.clear();
    }
    if (productInfoList.isNotEmpty) {
      productInfoList.clear();
    }
    //paymentMethod = '';
    ref.read(selectedPaymentTypeMethod.notifier).state = '';
    selectedTenor = '';
    amountController.text = '';
    errorTextForAmount = '';
    ref.read(fdrAccInfoProvider.notifier).state = null;
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;

    accountInfoList.addAll(accList);
    productInfoList.addAll(productList);
    productInfoModel = data;
    amountVsTenorList.clear();
    String selectedProductName = productInfoModel.productName!;
    tenureTypeStr = productInfoModel.tenureType!;
    List<AmountVsTenureModel> result =
        getAmountVsTenureByProductName(selectedProductName);
    amountVsTenorList.addAll(result);
    ref.read(selectedTenoText.notifier).state = '';
    ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;

    setState(() {
      tenorType = data.tenureType!;
    });
  }

  @override
  void onFdrSourceAccInfoSelection(AccountInfoModel data, String accountNo,
      String availableBalance, bool nomineeInfoIsFound) {
    nomineeInfoHasFound = nomineeInfoIsFound;
    AppHelper.unfocus();
    accountInfoObj = data;
    sourceAvailableBalance = availableBalance;
    setState(() {
      selectedAccountNo = accountNo;
    });
    if (!nomineeInfoHasFound) {
      showCustomSnackBar(context, S.of(context).nominee_info_found,
          isError: true);
      return;
    }
  }

  @override
  void onFdrProductTenorSelection(AmountVsTenureModel data, String tenor) {
    // TODO: implement onFdrProductTenorSelection
    print('fdr tenor is: $tenor');
    print('fdr tenor is: ${tenor.toDoubleWithTwoDecimals()}');
// if (accountInfoList.isNotEmpty) {
//       accountInfoList.clear();
//     }
//data.tenureDescription
    ref.read(selectedPaymentTypeMethod.notifier).state = '';
    amountController.text = '';
    errorTextForAmount = '';
    ref.read(fdrAccInfoProvider.notifier).state = null;
    ref.read(fdrTenor.notifier).state = int.parse(tenor);
    setState(() {
      amountTenorObject = data;
      selectedTenor = tenor;
      //'$tenor ${data.tenureDescription!}';
    });
  }

  @override
  void onFdrInterestTransferSourceAccSelection(
      AccountInfoModel data, String accountNo) {
    //tumpa new
    // TODO: implement onFdrInterestTransferSourceAccSelection
    print('nadia interest transfer account no is: $accountNo');
    fdrInterestTransferAccount = accountNo;
  }

  // @override
  // void onFdrProductInfoSelection(AccInfoList data, String tenor) {
  //   //unused
  //   // TODO: implement onFdrProductInfoSelection
  //   print('fdr tenor is: $tenor');
  //   print('fdr tenor is: ${tenor.toDoubleWithTwoDecimals()}');
  //   accInfoObject = data;
  //   ref.read(fdrTenor.notifier).state =
  //       int.parse(tenor); //tenor.toDoubleWithTwoDecimals();
  //   ref.read(interestRate.notifier).state =
  //       data.interestRate!.toDoubleWithTwoDecimals();
  //   //calculateFdrAmountWithInterest(ref);
  //   setState(() {});
  // }
}

/*
class FDRCalculation extends StatefulWidget {
  const FDRCalculation({
    super.key,
    required this.oneThirdHeight,
    required this.ref,
  });

  final double oneThirdHeight;
  final WidgetRef ref;

  @override
  State<FDRCalculation> createState() => _FDRCalculationState();
}

class _FDRCalculationState extends State<FDRCalculation> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        width: double.infinity,
        height: widget.oneThirdHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColor.lightGray, width: 1),
        ),
        child: Stack(
          children: [
            // Top Left
            Positioned(
              top: 0,
              left: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                          maxWidth: 100), // Constrain text width
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.ref
                                .watch(fdrInterestAmount)
                                .getCurrencyFormatedText(),
                            style: textSmall.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Text(
                            widget.ref.read(depositBankingType) == 'ICBS'
                                ? S.of(context).total_profit
                                : S.of(context).total_interest,
                            maxLines: 2,
                            style: textSmall.copyWith(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Top Right
            Positioned(
              top: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                          maxWidth: 100), // Constrain text width
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.ref
                                .watch(totalFdrOpeningAmount)
                                .toDoubleWithTwoDecimals()
                                .getCurrencyFormatedText(),
                            style: textSmall.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Text(
                            S.of(context).deposit_amount,
                            maxLines: 2,
                            style: textSmall.copyWith(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Left
            Positioned(
              bottom: 0,
              left: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.cardTwoGrStart,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.ref.watch(interestRate).getCurrencyFormatedText()}%',
                          style: textSmall.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.ref.read(depositBankingType) == 'ICBS'
                              ? S.of(context).profit_rate
                              : S.of(context).interest_rate,
                          style: textSmall.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Right
            Positioned(
              bottom: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.cardThreeGrStart,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.ref.watch(fdrTenor).toString(),
                          style: textSmall.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          S.of(context).tenor,
                          style: textSmall.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Center
            Positioned.fill(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 140,
                      width: 140,
                      child: CircularProgressIndicator(
                        strokeWidth: 12,
                        value: widget.ref.watch(loanAmountTotalPayPercentage),
                        valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).colorScheme.primary),
                        backgroundColor: Colors.redAccent,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          widget.ref.watch(fdrMaturityAmount),
                          style: textSmall.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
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
              ),
            ),
          ],
        ),
      ),
    );
  }



*/
