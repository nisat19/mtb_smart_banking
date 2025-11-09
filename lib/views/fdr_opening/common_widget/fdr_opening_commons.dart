import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/view_model/fdr_opening_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

final selectedBankingTypeText = StateProvider<String>((ref) => '');
final selectedTypePositionInt = StateProvider((ref) => -1);
final selectedBankingTypePositionInt = StateProvider<int>((ref) => -1);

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

class BankingTypeSelectionWidget extends ConsumerStatefulWidget {
  BankingTypeSelectionCallbacks bankingTypeSelectionCallbacks;
  String depositTypeStr;
  final selectedBankingType = StateProvider<String>((ref) => '');

  BankingTypeSelectionWidget(
      {super.key,
      required this.bankingTypeSelectionCallbacks,
      required this.depositTypeStr});

  @override
  ConsumerState<BankingTypeSelectionWidget> createState() =>
      _BankingTypeSelectionWidget();
}

class _BankingTypeSelectionWidget
    extends ConsumerState<BankingTypeSelectionWidget> {
  String selectedBankingTypeStr = '';
  @override
  Widget build(BuildContext context) {
    String bankingTypeText = selectedBankingTypeStr;
    // ref.watch(bankingTypeDataState).cbsTypeName ??''; //ref.watch(selectedBankingTypeText);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: () => {getBankingTypeSelectionList(context)},
          child: Row(
            children: [
              Expanded(
                child: Text(
                  bankingTypeText.isEmpty
                      ? S.of(context).select_banking_type
                      : bankingTypeText,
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
        ),
      ),
    );
  }

  // babking type selection Bottom Sheet
  Future<void> getBankingTypeSelectionList(context) async {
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
    final selectedRadio = ref.read(selectedTypePositionInt);

    AccountProductBankingReqponseModel data = await ref.read(
        loadAccountProductBankingProvider(LoadAccountProductBankingRequestData(
                prodType: await widget.depositTypeStr.encrypted()))
            .future); //'FDR'.encrypted()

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
                const BottomSheetTitle(titleString: 'Select Banking Type'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        LoadAccountProductBankingResponseData singleData =
                            data.data![index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue:
                                  ref.watch(selectedBankingTypePositionInt),
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleData.cbsTypeName ?? '',
                            style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref
                                .read(selectedBankingTypePositionInt.notifier)
                                .state = index;
                            ref.read(selectedBankingTypeText.notifier).state =
                                singleData.cbsType ?? '';
                            selectedBankingTypeStr = singleData.cbsTypeName!;
                            widget.bankingTypeSelectionCallbacks
                                .onBankingTypeSelection(
                                    singleData, singleData.cbsType ?? '');
                            ref.read(bankingTypeDataState.notifier).state =
                                singleData;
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

//Banking type selection Delegate method
mixin BankingTypeSelectionCallbacks {
  void onBankingTypeSelection(
      LoadAccountProductBankingResponseData data, String cbsType) {}
}

//?Global State Variable that hold state for app life cycle for this widget
final selectedValue = StateProvider<String>((ref) => '');
final selectedValuePosition = StateProvider<int>((ref) => -1);

//ignore: must_be_immutable
class StringValueSelectionBottomSheet extends ConsumerWidget {
  String title;
  List<String> valueList;
  StringValueSelectionBottomSheetCallback callback;
  StringValueSelectionBottomSheet(
      {super.key,
      required this.title,
      required this.valueList,
      required this.callback});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () => {selectValueFromBottomSheet(context, ref)},
        child: Row(
          children: [
            Expanded(
              child: Text(
                  ref.watch(selectedValue).isEmpty
                      ? 'Select $title'
                      : ref.watch(selectedValue),
                  style: textBodyBold),
            ),
            const TrailingDownArrorWidget()
          ],
        ),
      ),
    );
  }

  //?Bottom Sheet for Selection Value
  //Source & Destination Type Selection Bottom Sheet
  Future<void> selectValueFromBottomSheet(context, WidgetRef ref) async {
    List<String> list = valueList;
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
          return ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                if (index == 0) {
                  return BottomSheetTitle(titleString: 'Select $title');
                } else {
                  return ListTile(
                      title: Text(
                        list[index - 1],
                        style: textTitleGray14.copyWith(
                                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                      trailing: Radio(
                          value: index - 1,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        ref.read(selectedValuePosition.notifier).state =
                            index - 1;
                        ref.read(selectedValue.notifier).state =
                            list[index - 1];
                        callback.onStringValueSelected(
                            list[index - 1], index - 1);
                        Navigator.pop(context);
                      });
                }
              },
              separatorBuilder: (context, index) => CustomDivider(
                    dividerColor: Colors.grey.shade300,
                    horizontalPadding: 0,
                  ),
              itemCount: list.length + 1);
        });
  }
}

//? Bottom Sheet value selection call back mixin
mixin StringValueSelectionBottomSheetCallback {
  void onStringValueSelected(String value, int intPosition);
}

class FdrOpeningCalculationWidget extends ConsumerStatefulWidget {
  // BankingTypeSelectionCallbacks bankingTypeSelectionCallbacks;
  final selectedBankingType = StateProvider<String>((ref) => '');
  //late Tuple3<String, double, String> selectedLoanData;

  FdrOpeningCalculationWidget(
      {super.key /*, required this.selectedLoanData,*/});

  @override
  ConsumerState<FdrOpeningCalculationWidget> createState() =>
      _FdrOpeningCalculationWidget();
}

class _FdrOpeningCalculationWidget
    extends ConsumerState<FdrOpeningCalculationWidget> {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;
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
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: oneThirdHeight,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: AppColor.lightGray, width: 1)),
                            child: Stack(
                              children: [
                                // Top Left
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '3424',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              S.of(context).total_amount,
                                              style: textBody.copyWith(
                                                  color: AppColor.gray,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                //? Top Right
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.redAccent),
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '232',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              S.of(context).total_interest,
                                              style: textBody.copyWith(
                                                  color: AppColor.gray,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        )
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppColor.cardTwoGrStart),
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'FDR Amount',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              S.of(context).interest_rate,
                                              style: textBody.copyWith(
                                                  color: AppColor.gray,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        )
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppColor.cardThreeGrStart),
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Emi Amount',
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              S.of(context).emi_size,
                                              style: textBody.copyWith(
                                                  color: AppColor.gray,
                                                  fontSize: 12),
                                            ),
                                          ],
                                        )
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
                                            value: ref.watch(
                                                loanAmountTotalPayPercentage), // Primary progress value (0.0 to 1.0)
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                            backgroundColor: Colors.redAccent,
                                          ),
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text('Total Amount',
                                                style: textBody.copyWith(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                            Text(
                                              S.of(context).total_pay,
                                              style: textBody.copyWith(
                                                  color: AppColor.gray,
                                                  fontSize: 12),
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
                          const SizedBox(
                            height: 16,
                          ),
                          Text(S.of(context).loan_amount),
                          const Text('Loan amount : '),
                          CustomDivider(
                            dividerColor: Colors.grey.shade300,
                            horizontalPadding: 0,
                            verticalPadding: 16,
                          ),
                          Text(S.of(context).tenor),
                          const Text('Selected Tenor :  years'),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    )),
                    CustomButton(
                      onPressed: () {},
                      text: S.of(context).next,
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
