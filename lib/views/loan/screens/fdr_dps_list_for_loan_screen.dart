// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/loan/commons/loan_commons.dart';
import 'package:mtb_smart_banking/views/loan/dom/eligible_fdr_dps_account_response_dom.dart';
import 'package:mtb_smart_banking/views/loan/viewmodels/loan_fdr_dps_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class FdrDpsListForLoan extends ConsumerStatefulWidget {
  const FdrDpsListForLoan({super.key});

  @override
  ConsumerState<FdrDpsListForLoan> createState() => _FdrDpsListForLoanState();
}

class _FdrDpsListForLoanState extends ConsumerState<FdrDpsListForLoan>
    implements StringItemSelectionBottomSheetCallback {
  final selectedAccountListProvider = StateProvider<List<int>>((ref) => []);
  final accountList =
      StateProvider<List<EligibleFdrDpsAccountResponseData>>((ref) => []);
  final totalLoanAmount = StateProvider((ref) => 0.0);
  final selectedAccountType = StateProvider((ref) => '');

  @override
  void onStringValueSelected(String value, int intPosition) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    final accountResponse = await ref.read(getFdrDpsListProvider(value).future);
    AppHelper.hideLoader(loader);
    if (accountResponse.globalResponse!.isValid!) {
      ref.read(accountList.notifier).state = accountResponse.data!;
      ref.read(selectedAccountType.notifier).state = value;
      ref.read(totalLoanAmount.notifier).state = 0.0;
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, accountResponse.globalResponse!.executionMessage!);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final accountData = ref.watch(accountList);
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
              extendedAppbar(
                  context, S.of(context).loan_againts_fdr_dps, false),
              Expanded(
                child: Column(
                  children: [
                    StringItemSelectionBottomSheet(
                        title: 'Account Type',
                        valueList: const [
                          'FDR',
                          'DPS',
                        ],
                        callback: this),
                    const SizedBox(
                      height: 8,
                    ),
                    Expanded(
                      child: ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: accountData.length,
                          itemBuilder: (context, index) {
                            return accountTile(context, accountData[index], [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary
                            ], () {
                              final selectedPositionList =
                                  ref.read(selectedAccountListProvider);
                              if (selectedPositionList.contains(index)) {
                                selectedPositionList.remove(index);
                                ref.read(accountList)[index].isSelected = false;
                              } else {
                                selectedPositionList.add(index);
                                ref.read(accountList)[index].isSelected = true;
                              }
                              ref
                                  .read(selectedAccountListProvider.notifier)
                                  .state = selectedPositionList;

                              setState(() {});
                              double total = 0;
                              for (var value
                                  in ref.read(selectedAccountListProvider)) {
                                total = total +
                                    double.parse(ref
                                            .read(accountList)[value]
                                            .availableBalance ??
                                        '0.0');
                              }
                              ref.read(totalLoanAmount.notifier).state = total;
                            }, index);
                          }),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Available Amount'),
                          Text(
                            double.parse(ref.watch(totalLoanAmount).toString())
                                .getCurrencyFormatedText(),
                            style: textBody.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary),
                          )
                        ],
                      ),
                    ),
                    CustomButton(
                      onPressed: (ref.watch(selectedAccountType).isEmpty ||
                              ref.watch(totalLoanAmount) <= 0.0)
                          ? null
                          : () {
                              String selectedAccountList = '';
                              for (var value
                                  in ref.read(selectedAccountListProvider)) {
                                if (selectedAccountList.isEmpty) {
                                  selectedAccountList =
                                      accountData[value].accountNumber ?? '';
                                } else {
                                  selectedAccountList =
                                      '$selectedAccountList,${accountData[value].accountNumber ?? ''}';
                                }
                              }

                              Navigator.of(context).pushNamed(
                                  '/FdrDpsLoanCalculatorScreen',
                                  arguments: Tuple3(
                                      ref.read(selectedAccountType),
                                      ref.read(totalLoanAmount),
                                      selectedAccountList));
                            },
                      text: S.of(context).next,
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget accountTile(
      BuildContext context,
      EligibleFdrDpsAccountResponseData data,
      List<Color> colors,
      VoidCallback callbacks,
      int index) {
    return GestureDetector(
      onTap: callbacks,
      child: Padding(
          padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 8.0),
          child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(
                      8))), // Adds a gradient background and rounded corners to the container
              child: IntrinsicHeight(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('A/C No : ${data.accountNumber}',
                      style: textSmall.copyWith(color: Colors.white)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('A/c Name : ${data.accountType}',
                          style: textBody.copyWith(
                              fontSize: 12, color: Colors.white)),
                      IconButton(
                          onPressed: callbacks,
                          icon: Icon(
                            data.isSelected
                                ? Icons.check_box
                                : Icons.check_box_outline_blank,
                            color: data.isSelected
                                ? Colors.white
                                : AppColor.platinumGray,
                          ))
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Open Date : ${data.openDate}',
                        style: textBody.copyWith(
                            fontSize: 12, color: Colors.white),
                      ),
                      Text(
                        'Balance : ${data.availableBalance}',
                        style: textBody.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  )
                ],
              )))),
    );
  }
}
