import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/loan_calculator/loan_calculation.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

/*
Implemented by Nadia Akbar Tumpa 03/03/2025
*/

class LoanCalculatorView extends ConsumerStatefulWidget {
  const LoanCalculatorView({super.key});

  @override
  ConsumerState<LoanCalculatorView> createState() => _LoanCalculatorView();
}

class _LoanCalculatorView extends ConsumerState<LoanCalculatorView> {
  final _loanAmountController = TextEditingController();
  final _monthsController = TextEditingController();
  final _interestRateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = ref.read(loanCalculatorProvider);
    _loanAmountController.text = provider.loanAmount.toString();
    _monthsController.text = provider.months.toString();
    _interestRateController.text = provider.interestRate.toString();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;
    final provider = ref.watch(loanCalculatorProvider);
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
            extendedAppbar(context, 'Loan Calculator', false),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Loan Amount *'),
                              TextField(
                                controller: _loanAmountController,
                                keyboardType: TextInputType.number,
                                onChanged: (value) =>
                                    provider.setLoanAmount(value),
                                decoration: const InputDecoration(
                                    border: OutlineInputBorder()),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('Number of Month*'),
                                        TextField(
                                          controller: _monthsController,
                                          keyboardType: TextInputType.number,
                                          onChanged: (value) =>
                                              provider.setMonths(value),
                                          decoration: const InputDecoration(
                                              border: OutlineInputBorder()),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('Interest Rate(%)'),
                                        TextField(
                                          controller: _interestRateController,
                                          keyboardType: TextInputType.number,
                                          onChanged: (value) =>
                                              provider.setInterestRate(value),
                                          decoration: const InputDecoration(
                                              border: OutlineInputBorder()),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: provider.calculateLoan,
                                    child: const Text('Calculate'),
                                  ),
                                  const SizedBox(width: 16),
                                  ElevatedButton(
                                    onPressed: () {
                                      provider.reset();
                                      _loanAmountController.clear();
                                      _monthsController.clear();
                                      _interestRateController.clear();
                                    },
                                    child: const Text('Reset'),
                                  ),
                                ],
                              ),
                              _loanAmountController.text != '0.0' &&
                                      _monthsController.text != '0' &&
                                      _interestRateController.text != '0.0' && provider.emiAmountStr != ''
                                  ? Column(
                                      children: [
                                        LoanEmiCalculation(
                                            oneThirdHeight: oneThirdHeight,
                                            emiAmount: double.parse(provider.emiAmountStr),
                                            openingAmount:
                                                _loanAmountController.text,
                                            interestPercentage: double.parse(
                                                _interestRateController.text),
                                            maturityAmount: '35000',
                                            fdrTenorAmt: _monthsController.text,
                                            interestRate:
                                                _interestRateController.text)
                                      ],
                                    )
                                  : Container()
                            ],
                          ),
                        ),
                      ),
                    ),
                  ]),
            ),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: accountInfoList.isNotEmpty
                        ? () async {
                            AppHelper.unfocus();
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
    );
  }
}

class LoanCalculatorProvider extends ChangeNotifier {
  double loanAmount = 0;
  int months = 0;
  double interestRate = 0;
  String emiAmountStr = '';

  void setLoanAmount(String value) {
    loanAmount = double.tryParse(value) ?? 0;
    notifyListeners();
  }

  void setMonths(String value) {
    months = int.tryParse(value) ?? 0;
    notifyListeners();
  }

  void setInterestRate(String value) {
    interestRate = double.tryParse(value) ?? 0;
    notifyListeners();
  }

  void calculateLoan() {
    // Loan calculation logic here
    calculateEMI(loanAmount, interestRate, months);
     notifyListeners();
  }

  double calculateEMI(double principal, double annualInterestRate, int months) {
    if (annualInterestRate == 0) {
      return principal / months; // If no interest, simple division
    }

    double monthlyInterestRate = (annualInterestRate / 12) / 100;
    double emi = (principal *
            monthlyInterestRate *
            pow(1 + monthlyInterestRate, months)) /
        (pow(1 + monthlyInterestRate, months) - 1);
    emiAmountStr = emi.toString();
    print("Nadia Monthly EMI: ${emi.toStringAsFixed(2)}");

    return emi;
  }

  void reset() {
    loanAmount = 0;
    months = 0;
    interestRate = 0;
    emiAmountStr = '';
    notifyListeners();
  }
}

final loanCalculatorProvider =
    ChangeNotifierProvider((ref) => LoanCalculatorProvider());
