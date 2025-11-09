// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:mtb_smart_banking/generated/l10n.dart';
// import 'package:mtb_smart_banking/res/color/app_color.dart';
// import 'package:mtb_smart_banking/res/extentions/extentions.dart';
// import 'package:mtb_smart_banking/res/string/text_styles.dart';
// import 'package:mtb_smart_banking/res/util/app_helper.dart';
// import 'package:mtb_smart_banking/res/widget/button_primary.dart';
// import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_dropdown_selection_commons%20.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
// import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
// import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
// import 'package:tuple/tuple.dart';

// TextEditingController amountController = TextEditingController();
// final loanAmountTotalPayPercentage = StateProvider((ref) => 0.0);

// final totalFdrOpeningAmount = StateProvider((ref) => "");
// final maturityAmount = StateProvider((ref) => "");
// final fdrInterestAmount = StateProvider((ref) => 0.0);
// final fdrTenor = StateProvider((ref) => 0);
// final interestRate = StateProvider((ref) => 0.0);
// List<AccountInfoModel> accountInfoList = [];
// ProductInfoModel productInfoModel = ProductInfoModel();
// AccInfoList accInfoObject = AccInfoList();
// String depositType = 'FDR';

// class FdrSelectionWidget extends ConsumerStatefulWidget {
//   const FdrSelectionWidget({super.key});

//   @override
//   ConsumerState<FdrSelectionWidget> createState() => _FdrSelectionWidget();
// }

// class _FdrSelectionWidget extends ConsumerState<FdrSelectionWidget>
//     implements
//         StringValueSelectionBottomSheetCallback,
//         BankingTypeSelectionCallbacks,
//         FdrProductTypeSelectionCallbacks,
//         FdrProductInfoSelectionCallbacks,
//         FdrSourceAccInfoSelectionCallbacks {
//   @override
//   Widget build(BuildContext context) {
//     double screenHeight = MediaQuery.of(context).size.height;
//     double oneThirdHeight = screenHeight / 4;
//     // TODO: implement build
//     return SafeArea(

//         child: Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(S.of(context).opening_fdr),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween, 
//         crossAxisAlignment: CrossAxisAlignment.start, 
//         mainAxisSize: MainAxisSize.min, 

//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   BankingTypeSelectionWidget(
//                     bankingTypeSelectionCallbacks: this,
//                     depositTypeStr: 'FDR',
//                   ),
//                   FdrLoadLinkAccountWidget(
//                     fdrProductTypeSelectionCallbacks: this,
//                     depositType: 'FDR',
//                   ),
//                   FdrProductInfoWidget(
//                     fdrProductInfoSelectionCallbacks: this,
//                   ),
//                   if (accountInfoList.isNotEmpty)
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Expanded(
//                             //flex: 2,
//                             child: Padding(
//                               padding: EdgeInsets.only(right: 8.0),
//                               child: Text(
//                                 'Amount:',
//                                 textAlign: TextAlign.end,
//                                 style: TextStyle(fontSize: 16.0),
//                               ),
//                             ),
//                           ),
//                           Expanded(
//                             flex: 3,
//                             child: TextField(
//                               controller: amountController,
//                               onChanged: (text) {
//                                 String amountTxt = text.trim();
//                                 ref.read(totalFdrOpeningAmount.notifier).state =
//                                     amountTxt;
//                                 calculateFdrAmountWithInterest(ref);

//                                 setState(() {});
//                               },
//                               decoration: const InputDecoration(
//                                 hintText: 'Enter Amount',
//                                 border: OutlineInputBorder(),
//                                 contentPadding: EdgeInsets.symmetric(
//                                     vertical: 12.0, horizontal: 16.0),
//                               ),
//                               keyboardType:
//                                   const TextInputType.numberWithOptions(
//                                       decimal: true),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   if (accountInfoList.isNotEmpty)
//                     FDRCalculation(oneThirdHeight: oneThirdHeight, ref: ref),
//                   Wrap(
//                     children: [
//                       FdrSourceAccInfoWidget(
//                           fdrSourceAccInfoSelectionCallbacks: this,
//                           accList: accountInfoList)
//                     ],
//                   ),
//                   Wrap(
//                     children: [
//                       StringValueSelectionBottomSheet(
//                           title: 'Select a Renewal Type',
//                           valueList: const [
//                             'Renewal principal and interest',
//                             'Renewal principal and credit interest to link account',
//                           ],
//                           callback: this),
//                       SizedBox(
//                         height: minHeight * 2,
//                       ),
//                     ],
//                   ),
//                    Card(
//                             child: Padding(
//                               padding: const EdgeInsets.all(16.0),
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     S.of(context).note,
//                                     style: textBody.copyWith(
//                                         fontWeight: FontWeight
//                                             .bold), //textMedium.copyWith(fontWeight: FontWeight.bold),
//                                   ),
//                                   const Divider(
//                                     color: Colors.grey,
//                                   ),
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "1. Your DPS installment amount will be collected on the DPS opening date (i.e., today\'s date) every month. Please keep enough balance in your link account.",
//                                           maxLines: 3,
//                                           style: textBody.copyWith(
//                                               fontWeight: FontWeight.bold))
//                                       : Text(
//                                           '1. Your DPS installment will be collected on 20th day of each month. Please keep enough balance in your link account.',
//                                           maxLines: 3,
//                                           style: textBody.copyWith(
//                                               fontWeight: FontWeight.bold)),
//                                   CustomDivider(
//                                       dividerColor: Colors.grey.shade300,
//                                       verticalPadding: 5.0,
//                                       horizontalPadding:
//                                           0.0), //.copyWith(fontWeight: FontWeight.bold)

//                                   // const SizedBox(
//                                   //   height: 8.0,
//                                   // ),
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "2.	Nominee of the DPS will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.",
//                                           maxLines: 3,
//                                           style: textBody)
//                                       : Text(
//                                           '2. Nominee of the DPS will be same as the respective link (current/savings) account. To change the nominee, please visit the branch where your link account was opened.',
//                                           maxLines: 3,
//                                           style: textBody),
//                                           CustomDivider(
//                                       dividerColor: Colors.grey.shade300,
//                                       verticalPadding: 5.0,
//                                       horizontalPadding:
//                                           0.0),

                                
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "3.	Beneficiary name in the DPS shall be same as the respective link account.",
//                                           maxLines: 3,
//                                           style: textBody)
//                                       : Text(
//                                           '3. Beneficiary name in DPS shall be same as respective link account.',
//                                           maxLines: 3,
//                                           style: textBody),
//                                           CustomDivider(
//                                       dividerColor: Colors.grey.shade300,
//                                       verticalPadding: 5.0,
//                                       horizontalPadding:
//                                           0.0),
                                 
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "4.	The tentative maturity amount is for reference purpose only. As the distributable income earned by MTB YAQEEN varies each month, the ultimate maturity amount may differ from the tentative one.",
//                                           maxLines: 3,
//                                           style: textBody)
//                                       : Text(
//                                           '4. The maturity amount mentioned for the DPS account shall be paid subject to payment of all installments on time and the deduction of tax, excise duty etc. imposed by the Government from time to time.',
//                                           maxLines: 3,
//                                           style: textBody),
//                                           CustomDivider(
//                                       dividerColor: Colors.grey.shade300,
//                                       verticalPadding: 5.0,
//                                       horizontalPadding:
//                                           0.0),
                                 
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "5.	The ultimate maturity amount for the DPS account shall be paid subject to payment of all installments on time and the deduction of tax, excise duty etc. imposed by the Government from time to time. ",
//                                           maxLines: 3,
//                                           style: textBody)
//                                       : Text('5. It is only applicable for Individual Customer maintaining individual account with MTB.',
//                                           maxLines: 3, style: textBody),
//                                           CustomDivider(
//                                       dividerColor: Colors.grey.shade300,
//                                       verticalPadding: 5.0,
//                                       horizontalPadding:
//                                           0.0),
                                  
//                                   (ref.read(depositBankingType) == 'ICBS')
//                                       ? Text(
//                                           "6. It is only applicable for Individual Customers maintaining individual accounts with MTB YAQEEN",
//                                           maxLines: 3,
//                                           style: textBody)
//                                       : Text('',
//                                           maxLines: 3, style: textBody),
                                
//                                 ],
//                               ),
//                             ),
//                           ),
//                 ],
//               ),
//             ),
//           ),
//           Row(
//             children: [
//               Expanded(
//                 child: CustomButton(
//                   text: S.of(context).transfer,
//                   isDefault: false,
//                   onPressed: accountInfoList.isNotEmpty
//                       ? () {
//                           //onPressed: () {
//                           AppHelper.unfocus(); //(accountInfoList.isNotEmpty)
//                           print(
//                               'nadia maturity amount: ${ref.read(maturityAmount).toDoubleWithTwoDecimals()}');
//                           Navigator.of(context).pushNamed('/FdrProductDetails',
//                               arguments: Tuple7(
//                                   'FDR',
//                                   ref
//                                       .read(maturityAmount)
//                                       .toDoubleWithTwoDecimals(), //maturity amount
//                                   ref.read(fdrTenor),
//                                   accInfoObject,
//                                   ref
//                                       .watch(totalFdrOpeningAmount)
//                                       .toDoubleWithTwoDecimals(),
//                                   accountInfoList,
//                                   productInfoModel));
//                         }
//                       : null,
//                 ),
//               ),
//             ],
//           )
//         ],
//       ),
//     ));
//   }

//   @override
//   void onStringValueSelected(String value, int intPosition) {
//     // TODO: implement onStringValueSelected
//     //getDepositInfo();
//   }

//   @override
//   void onBankingTypeSelection(
//       LoadAccountProductBankingResponseData data, String cbsType) {
//     // TODO: implement onBankingTypeSelection
//     ref.read(depositBankingType.notifier).state = cbsType;
//     print('banking type is: cbsType');
//     setState(() {
//       accountInfoList.clear();
//     });
//     ref.read(selectedFdrProductTypeText.notifier).state = '';
//     ref.read(selectedFdrProductTypePositionInt.notifier).state = -1;
//     ref.read(selectedTenoText.notifier).state = '';
//     ref.read(selectedFdrProductInfoPositionInt.notifier).state = -1;
//   }

//   @override
//   void onFdrProductTypeSelection(List<AccountInfoModel> accList,
//       ProductInfoModel data, String productName) {
//     // TODO: implement onFdrProductTypeSelection
//     // accountInfoList = accList;
//     accountInfoList.addAll(accList);
//     print('nadia akbar accountInfoList length is: ${accountInfoList.length}');
//     productInfoModel = data;
//   }

//   @override
//   void onFdrProductInfoSelection(AccInfoList data, String tenor) {
//     // TODO: implement onFdrProductInfoSelection
//     print('fdr tenor is: $tenor');
//     print('fdr tenor is: ${tenor.toDoubleWithTwoDecimals()}');
//     accInfoObject = data;
//     ref.read(fdrTenor.notifier).state =
//         int.parse(tenor); //tenor.toDoubleWithTwoDecimals();
//     ref.read(interestRate.notifier).state =
//         data.interestRate!.toDoubleWithTwoDecimals();
//     calculateFdrAmountWithInterest(ref);
//     setState(() {});
//   }

//   double calculateAccumulatedAmount(double principal, double rate, int time,
//       {int compoundsPerYear = 1}) {
//     //tumpa
//     // Calculate accumulated amount using the formula A = P(1 + r/n)^(nt)
//     double n = compoundsPerYear.toDouble();
//     double amount = principal *
//         pow((1 + (rate / 100)),
//             time); //principal * pow(1 + rate / (100 * n), n * time);
//     return amount; // Return the total accumulated amount including principal
//   }

//   void calculateFdrAmountWithInterest(WidgetRef ref) {
//     //tumpa
//     double principal = double.tryParse(amountController.text) ?? 0.0;
//     print('principal Amount: $principal');

//     //double principal = amountController.text as double;//100000; // Principal amount
//     double rate =
//         ref.watch(interestRate); //7; // Annual interest rate (in percentage)
//     int time = 3; // Time period (in years)
//     int compoundsPerYear =
//         12; // Compounding frequency (number of times interest is compounded per year)

//     // Calculate accumulated amount with compound interest
//     double accumulatedAmount = calculateAccumulatedAmount(principal, rate, time,
//         compoundsPerYear: compoundsPerYear);

//     ref.read(maturityAmount.notifier).state = accumulatedAmount
//         .toStringAsFixed(2); //;accumulatedAmount.getCurrencyFormatedText();

//     double interestAmount = accumulatedAmount - principal;
//     ref.read(fdrInterestAmount.notifier).state = interestAmount;

//     double depositPercentage = (principal / accumulatedAmount) * 100;

//     if (depositPercentage > 0) {
//       ref.read(loanAmountTotalPayPercentage.notifier).state =
//           depositPercentage / 100;
//       print('depositPercentage is: $depositPercentage');
//     }

//     print('Accumulated Amount: $accumulatedAmount');
//   }

//   void calculateFdrInterest(WidgetRef ref) {
//     double principal = 1000; // Principal amount
//     double rate = 5; // Annual interest rate (in percentage)
//     int time = 2; // Time period (in years)
//     int compoundsPerYear =
//         12; // Compounding frequency (number of times interest is compounded per year)

//     // Calculate compound interest
//     double interest = calculateCompoundInterest(principal, rate, time,
//         compoundsPerYear: compoundsPerYear);
//     ref.read(loanAmountTotalPayPercentage.notifier).state = interest;

//     print(
//         'Compound Interest: $interest'); // Print the calculated compound interest
//   }

//   double calculateCompoundInterest(double principal, double rate, int time,
//       {int compoundsPerYear = 1}) {
//     // Calculate compound interest using the formula A = P(1 + r/n)^(nt)
//     double n = compoundsPerYear.toDouble();
//     double amount = principal * pow(1 + rate / (100 * n), n * time);
//     return amount - principal; // Return the interest earned
//   }

//   @override
//   void onFdrSourceAccInfoSelection(
//       AccountInfoModel data, String accountNo, String availableBalance) {
//     // TODO: implement onFdrSourceAccInfoSelection
//   }
// }

// class FDRCalculation extends StatefulWidget {
//   const FDRCalculation({
//     super.key,
//     required this.oneThirdHeight,
//     required this.ref,
//   });

//   final double oneThirdHeight;
//   final WidgetRef ref;

//   @override
//   State<FDRCalculation> createState() => _FDRCalculationState();
// }

// class _FDRCalculationState extends State<FDRCalculation> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Container(
//         width: double.infinity,
//         height: widget.oneThirdHeight,
//         decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: AppColor.lightGray, width: 1)),
//         child: Stack(
//           children: [
//             // Top Left
//             Positioned(
//               top: 0,
//               left: 0,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 16,
//                       height: 16,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle, color: Theme.of(context).colorScheme.primary),
//                     ),
//                     const SizedBox(
//                       width: 8,
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           widget.ref
//                               .watch(fdrInterestAmount)
//                               .getCurrencyFormatedText(),
//                           style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         (widget.ref.read(depositBankingType) == 'ICBS')
//                             ? Text(
//                                 S.of(context).total_profit,
//                                 style: TextStyle(
//                                     color: AppColor.gray, fontSize: 12),
//                               )
//                             : Text(
//                                 S.of(context).total_interest,
//                                 style: TextStyle(
//                                     color: AppColor.gray, fontSize: 12),
//                               ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             //? Top Right
//             Positioned(
//               top: 0,
//               right: 0,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 16,
//                       height: 16,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle, color: Colors.redAccent),
//                     ),
//                     const SizedBox(
//                       width: 8,
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           widget.ref
//                               .watch(totalFdrOpeningAmount)
//                               .toDoubleWithTwoDecimals()
//                               .getCurrencyFormatedText(),
//                           style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           S.of(context).deposit_amount,
//                           style: TextStyle(
//                               color: AppColor.gray, fontSize: 12),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             // Bottom Left
//             Positioned(
//               bottom: 0,
//               left: 0,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 16,
//                       height: 16,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: AppColor.cardTwoGrStart),
//                     ),
//                     const SizedBox(
//                       width: 8,
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${widget.ref.watch(interestRate).getCurrencyFormatedText()}%',
//                           style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         (widget.ref.read(depositBankingType) == 'ICBS')
//                             ? Text(
//                                 S.of(context).profit_rate,
//                                 style: TextStyle(
//                                     color: AppColor.gray, fontSize: 12),
//                               )
//                             : Text(
//                                 S.of(context).interest_rate,
//                                 style: TextStyle(
//                                     color: AppColor.gray, fontSize: 12),
//                               ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             // Bottom Right
//             Positioned(
//               bottom: 0,
//               right: 0,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 16,
//                       height: 16,
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: AppColor.cardThreeGrStart),
//                     ),
//                     const SizedBox(
//                       width: 8,
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           widget.ref.watch(fdrTenor).toString(),
//                           style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           S.of(context).tenor,
//                           style: TextStyle(
//                               color: AppColor.gray, fontSize: 12),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             // Center

//             Positioned.fill(
//               child: Center(
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     SizedBox(
//                       height: 140,
//                       width: 140,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 12,
//                         value: widget.ref.watch(
//                             loanAmountTotalPayPercentage), // Primary progress value (0.0 to 1.0)
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                             Theme.of(context).colorScheme.primary),
//                         backgroundColor: Colors.redAccent,
//                       ),
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Text(widget.ref.watch(maturityAmount),
//                             style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.black)),
//                         Text(
//                           S.of(context).maturity_amount,
//                           style: TextStyle(
//                               color: AppColor.gray, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Function to calculate compound interest
//   double calculateCompoundInterest(double principal, double rate, int time,
//       {int compoundsPerYear = 1}) {
//     // Calculate compound interest using the formula A = P(1 + r/n)^(nt)
//     double n = compoundsPerYear.toDouble();
//     double amount = principal * pow(1 + rate / (100 * n), n * time);
//     return amount - principal; // Return the interest earned
//   }

// // Function to calculate accumulated amount with compound interest
//   double calculateAccumulatedAmount(double principal, double rate, int time,
//       {int compoundsPerYear = 1}) {
//     // Calculate accumulated amount using the formula A = P(1 + r/n)^(nt)
//     double n = compoundsPerYear.toDouble();
//     double amount = principal * pow(1 + rate / (100 * n), n * time);
//     return amount; // Return the total accumulated amount including principal
//   }

//   void calculateFdrInterest(WidgetRef ref) {
//     double principal = 1000; // Principal amount
//     double rate = 5; // Annual interest rate (in percentage)
//     int time = 2; // Time period (in years)
//     int compoundsPerYear =
//         12; // Compounding frequency (number of times interest is compounded per year)

//     // Calculate compound interest
//     double interest = calculateCompoundInterest(principal, rate, time,
//         compoundsPerYear: compoundsPerYear);
//     ref.read(loanAmountTotalPayPercentage.notifier).state = interest;

//     print(
//         'Compound Interest: $interest'); // Print the calculated compound interest
//   }

//   void calCulateFdrDetails(WidgetRef ref) {
//     /*final loanBalance = amountController.text; //ref.read(selectedLoanAmount);
//     final tenor = ref.read(selectedTenor);

//     double monthlyInterestRate = interestRate / (12 * 100);
//     int numberOfPayments = tenor.toInt() * 12;

//     double emi = (loanBalance * monthlyInterestRate) /
//         (1 - (pow(1 + monthlyInterestRate, -numberOfPayments)));

//     double totalPayment = emi * numberOfPayments;
//     double totalInterest = totalPayment - loanBalance;

//     double loanPercentage = 0;
//     if (loanBalance != 0 || loanBalance > 0) {
//       loanPercentage = ((loanBalance * 100) / totalPayment) / 100;
//     }

//     ref.read(loanAmount.notifier).state = loanBalance;
//     ref.read(interestAmount.notifier).state = totalInterest;
//     ref.read(totalPayAmount.notifier).state = totalPayment;
//     ref.read(emiSize.notifier).state = emi;
//     ref.read(loanAmountTotalPayPercentage.notifier).state = loanPercentage;*/
//   }
// }
