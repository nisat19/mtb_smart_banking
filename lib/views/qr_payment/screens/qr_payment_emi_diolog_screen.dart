import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/dropdown_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_status_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/viewmodels/qr_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class QrPaymentEmiDiologScreen extends ConsumerStatefulWidget {
  final String selectedCardNo;
  final String qrAmountToPay;
  final String merchantId;
  final QrPaymentEmiDiologScreenCallback callback;
  const QrPaymentEmiDiologScreen(
      {super.key,
      required this.selectedCardNo,
      required this.qrAmountToPay,
      required this.merchantId,
      required this.callback});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _QrPaymentEmiDiologScreenState();
}

class _QrPaymentEmiDiologScreenState
    extends ConsumerState<QrPaymentEmiDiologScreen> {
  // Riverpod providers for Yes and No states
  final emiYesCheckedProvider = StateProvider<bool>((ref) => false);
  final emiNoCheckedProvider = StateProvider<bool>((ref) => false);
  final selectedEmiTenorProvider = StateProvider<int>((ref) => -1);
  final selectedEmiInterestRateProvider = StateProvider<String>((ref) => '');
  final selectedEmiAmountProvider = StateProvider<String>((ref) => '');

  QrEmiStatusResData? merchantData;
  String selectedTenor = '';

  @override
  Widget build(BuildContext context) {
    // Watch the state of Yes and No checkboxes
    final isYesChecked = ref.watch(emiYesCheckedProvider);
    final isNoChecked = ref.watch(emiNoCheckedProvider);
    final selectedEmiTenor = ref.watch(selectedEmiTenorProvider);
    final selectedEmiInterestRate = ref.watch(selectedEmiInterestRateProvider);
    final selectedEmiAmount = ref.watch(selectedEmiAmountProvider);

    final qrEmiStatusResDOM = ref.watch(qrMerchantEmiStatusProvider(
        Tuple2(widget.merchantId, widget.qrAmountToPay)));

    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Wrap(
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white, // Container background color
                borderRadius:
                    BorderRadius.circular(8.0), // Set the corner radius
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/png/ic_mtb_logo_red.png',
                    width: 80,
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    child: Padding(
                      padding: EdgeInsets.all(minHeight / 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            S.of(context).select_card,
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          Text(
                            widget.selectedCardNo,
                            style: textBodyBold,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Container(
                    decoration: CustomStyle.of(context).getCBoxdecortion(),
                    child: Padding(
                      padding: EdgeInsets.all(minHeight / 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Total Payable Amount',
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          Text(
                            widget.qrAmountToPay,
                            style: textBodyBold,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Do you want to pay with EMI ?',
                        style: textSmall.copyWith(
                            color: Theme.of(context).colorScheme.primary),
                        textAlign: TextAlign.start,
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: isYesChecked,
                            onChanged: (bool? value) {
                              ref.read(emiYesCheckedProvider.notifier).state =
                                  value ?? false;
                              if (value == true) {
                                ref.read(emiNoCheckedProvider.notifier).state =
                                    false;
                              }
                            },
                          ),
                          Text(S.of(context).yes),
                          // No Checkbox
                          Checkbox(
                            value: isNoChecked,
                            onChanged: (bool? value) {
                              ref.read(emiNoCheckedProvider.notifier).state =
                                  value ?? false;
                              if (value == true) {
                                ref.read(emiYesCheckedProvider.notifier).state =
                                    false;
                              }
                            },
                          ),
                          Text(S.of(context).no)
                        ],
                      )
                    ],
                  ),
                  if (isYesChecked)
                    qrEmiStatusResDOM.when(data: (data) {
                      if (data.globalResponse != null &&
                          data.globalResponse!.isValid! &&
                          data.data != null &&
                          data.data!.emiStatus == '1') {
                        merchantData = data.data;
                        List<DropdownMenuItem<int>> dataItme = [];
                        for (var i = 0; i < data.data!.emiTenure!.length; i++) {
                          dataItme.add(DropdownMenuItem<int>(
                            value: i,
                            child: Text(data.data!.emiTenure!
                                    .elementAt(i)
                                    .emiDuration ??
                                ''),
                          ));
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: DropdownSelector(
                                  labelText: "Select",
                                  selectedIndex: null,
                                  items: mergeSelector(dataItme,
                                      title: "Select EMI Tenor", value: -1),
                                  onChanged: (newValue) {
                                    ref
                                        .read(selectedEmiTenorProvider.notifier)
                                        .state = newValue;
                                    if (newValue != -1) {
                                      EmiTenure tenure = data.data!.emiTenure!
                                          .elementAt(newValue);
                                      ref
                                          .read(selectedEmiInterestRateProvider
                                              .notifier)
                                          .state = tenure.interestRate ?? '';
                                      ref
                                          .read(selectedEmiAmountProvider
                                              .notifier)
                                          .state = tenure.emiSize ?? '';
                                      selectedTenor = tenure.emiDuration ?? '';
                                    } else {
                                      ref
                                          .read(selectedEmiInterestRateProvider
                                              .notifier)
                                          .state = '';
                                      ref
                                          .read(selectedEmiAmountProvider
                                              .notifier)
                                          .state = '';
                                      selectedTenor = '';
                                    }
                                  },
                                )),
                            SizedBox(
                              height: minHeight,
                            ),
                            Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(minHeight),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: Text(
                                    'EMI Interest Rate $selectedEmiInterestRate %')),
                            SizedBox(
                              height: minHeight,
                            ),
                            Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(minHeight),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: Text(
                                    'EMI Installment Amount $selectedEmiAmount Tk')),
                          ],
                        );
                      } else {
                        return Text(
                          data.globalResponse?.executionMessage ??
                              S.of(context).failed_load_info,
                          style: textBody,
                        );
                      }
                    }, error: (Object error, StackTrace stackTrace) {
                      return Text(S.of(context).failed_load_info);
                    }, loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    }),
                  SizedBox(
                    height: minHeight * 2,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MiniButton(
                          onPressed: () async {
                            Navigator.of(context).pop();
                          },
                          text: S.of(context).cancel,
                          isDefault: false,
                        ),
                      ),
                      Expanded(
                        child: MiniButton(
                          onPressed: () {
                            if (isYesChecked) {
                              if (selectedEmiTenor != -1) {
                                Navigator.of(context).pop();
                                widget.callback.onQRPaymentEmiSubmit(
                                    isYesChecked,
                                    selectedTenor,
                                    selectedEmiInterestRate,
                                    selectedEmiAmount,
                                    merchantData);
                              } else {
                                AppHelper.showSnackbar(
                                  context,
                                  'Select EMI Tenor',
                                );
                              }
                            } else {
                              Navigator.of(context).pop();
                              widget.callback.onQRPaymentEmiSubmit(
                                  isYesChecked,
                                  selectedTenor,
                                  selectedEmiInterestRate,
                                  selectedEmiAmount,
                                  merchantData);
                            }
                          },
                          text: S.of(context).confirm_payment,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: minHeight,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//QR EMI Screen Callback
mixin QrPaymentEmiDiologScreenCallback {
  void onQRPaymentEmiSubmit(bool isEmi, String tenor, String interestRate,
      String installmentAmount, QrEmiStatusResData? qrEmiStatusResData);
}
