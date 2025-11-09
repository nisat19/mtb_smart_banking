// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/loan_info/model/loan_model.dart';
import 'package:mtb_smart_banking/views/loan_info/view_model/fund_txn_view_model.dart';
import 'package:mtb_smart_banking/views/otp/otp_bottom_sheet.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final loanAmountState = StateProvider<double>((ref) => 0);

// ignore: must_be_immutable
class LoanRequest extends ConsumerStatefulWidget {
  const LoanRequest({
    super.key,
  });

  @override
  ConsumerState<LoanRequest> createState() => _LoanRequestState();
}

class _LoanRequestState extends ConsumerState<LoanRequest>
    implements OTPCallback {
  TextEditingController dateInput = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  int step = 7;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    double loanAmount = ref.watch(loanAmountState);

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
            extendedAppbar(context, S.of(context).title, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Form(
                      key: _formKey,
                      onChanged: () => setState(() => _enableSubmit =
                          _formKey.currentState != null &&
                              _formKey.currentState!.validate()),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(S.of(context).req_new_loan,
                                  style: textSemiLarge),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Divider(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      thickness: 2,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Divider(
                                      color: Colors.redAccent.shade400,
                                      thickness: 2,
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        loanInfo(
                                            S.of(context).name,
                                            ref
                                                    .read(txnAccountInfoState)
                                                    .data!
                                                    .accName ??
                                                "-"),
                                        loanInfo(
                                            S.of(context).loan_ac_no,
                                            ref
                                                    .read(txnAccountInfoState)
                                                    .data!
                                                    .accNo ??
                                                "-"),
                                        loanInfo(
                                            S.of(context).expired_date,
                                            ref
                                                    .read(txnAccountInfoState)
                                                    .data!
                                                    .expDate ??
                                                '-'),
                                        loanInfo(
                                            S.of(context).available_limit,
                                            AppHelper.getCurrencyFormatedText(
                                                double.parse((ref
                                                            .read(
                                                                txnAccountInfoState)
                                                            .data!
                                                            .availableBalance ??
                                                        "0")
                                                    .replaceAll("-", "")),
                                                "BDT")),
                                        loanInfo(
                                            S.of(context).limit_amt,
                                            AppHelper.getCurrencyFormatedText(
                                                double.parse(ref
                                                        .read(
                                                            txnAccountInfoState)
                                                        .data!
                                                        .limitAmt ??
                                                    "0"),
                                                "BDT")),
                                        // loanInfo(
                                        //     S.of(context).total_limit, "BDT 90,000"),
                                        // loanInfo(
                                        //     S.of(context).due_amount, "BDT 10,000"),
                                        SizedBox(
                                          height: minHeight * 2,
                                        ),
                                        FormFieldStyle(
                                          label: S.of(context).required_amt,
                                          hint: "",
                                          textInputType: TextInputType.number,
                                          hasBottomBorder: true,
                                          contentPadding: 0,
                                          validator: (input) {
                                            if (input!.isEmpty) {
                                              return S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty;
                                            } else if (!input.contains(
                                                RegExp(r'^[\.0-9]+$'))) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else if (input.contains('..')) {
                                              return S
                                                  .of(context)
                                                  .invalidNumber;
                                            } else {
                                              double value = double.parse(
                                                      input) +
                                                  double.parse(ref
                                                          .read(
                                                              txnAccountInfoState)
                                                          .info!
                                                          .chargeAmount ??
                                                      '0') +
                                                  double.parse(ref
                                                          .read(
                                                              txnAccountInfoState)
                                                          .info!
                                                          .vatAmount ??
                                                      '0');
                                              if (value >
                                                  double.parse((ref
                                                              .read(
                                                                  txnAccountInfoState)
                                                              .data!
                                                              .availableBalance ??
                                                          "0")
                                                      .replaceAll("-", ""))) {
                                                return S
                                                    .of(context)
                                                    .amount_over_limit;
                                              } else {
                                                return null;
                                              }
                                            }
                                          },
                                          onChanged: (value) {
                                            if (value.isNotEmpty) {
                                              ref
                                                  .read(
                                                      loanAmountState.notifier)
                                                  .state = double
                                                      .parse(value) +
                                                  double.parse(ref
                                                          .read(
                                                              txnAccountInfoState)
                                                          .info!
                                                          .chargeAmount ??
                                                      '0') +
                                                  double.parse(ref
                                                          .read(
                                                              txnAccountInfoState)
                                                          .info!
                                                          .vatAmount ??
                                                      '0');
                                            } else {
                                              ref
                                                  .read(
                                                      loanAmountState.notifier)
                                                  .state = 0;
                                            }
                                          },
                                        ),
                                        SizedBox(
                                          height: minHeight * 3,
                                        ),
                                        loanInfo(S.of(context).service_charge,
                                            "BDT ${ref.read(txnAccountInfoState).info!.chargeAmount!}"),
                                        loanInfo(
                                            S.of(context).vat,
                                            ref
                                                .read(txnAccountInfoState)
                                                .info!
                                                .vatAmount!),
                                        loanInfo(S.of(context).total_withdrawn,
                                            "BDT ${AppHelper.formateCurrency(loanAmount.toString())}"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: minHeight,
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
                          text: S.of(context).cancel,
                          isDefault: false,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      Expanded(
                        child: CustomButton(
                          onPressed: _enableSubmit &&
                                  ref.watch(loanAmountState) <=
                                      double.parse((ref
                                                  .read(txnAccountInfoState)
                                                  .data!
                                                  .availableBalance ??
                                              "0")
                                          .replaceAll("-", ""))
                              ? () async {
                                  showCupertinoDialog(
                                      context: context,
                                      barrierDismissible: true,
                                      builder: (buildContext) {
                                        return AlertDialog(
                                          title:
                                              Text(S.of(context).req_new_loan),
                                          content: Text(
                                              "${S.of(context).sure_fund_transfer} ${ref.read(loanAmountState)}"),
                                          actions: [
                                            TextButton(
                                              child: Text(S.of(context).no,
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Colors.black)),
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                            ),
                                            TextButton(
                                              child: Text(S.of(context).yes,
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Colors.black)),
                                              onPressed: () async {
                                                AppHelper.showLoader(
                                                    context, loader);
                                                FundTxnDisburseRes response =
                                                    await ref.read(
                                                        fundTxnDisbursProvider(
                                                            DisburseReqData(
                                                  drAcc: ref
                                                          .read(
                                                              txnAccountInfoState)
                                                          .data!
                                                          .accNo ??
                                                      '0',
                                                  txnAmount:
                                                      '${ref.read(loanAmountState)}',
                                                )).future);
                                                AppHelper.hideLoader(loader);
                                                if (response.globalResponse!
                                                        .isValid! &&
                                                    response.data != null) {
                                                  // ignore: use_build_context_synchronously
                                                  Navigator.of(buildContext)
                                                      .pop(); // close the dialog
                                                  Navigator.of(context).pop();
                                                } else {
                                                  // ignore: use_build_context_synchronously
                                                  AppHelper
                                                      .handleExecutionFailed(
                                                          context,
                                                          response
                                                              .globalResponse!);
                                                }
                                              },
                                            )
                                          ],
                                        );
                                      });
                                }
                              : null,
                          text: S.of(context).submit,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget loanInfo(String txtLeft, String txtRight) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        children: [
          Expanded(
              child: Text(
            txtLeft,
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          )),
          Expanded(
              child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              txtRight,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
          ))
        ],
      ),
    );
  }

  void showMessageDialog() {
    showDialog<String>(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) => AlertDialog(
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5.0))),
              contentPadding: const EdgeInsets.all(8.0),
              titlePadding: const EdgeInsets.all(8.0),
              title: Center(
                  child: Text(
                S.of(context).congratulation,
                style: textMedium.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              )),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: Image.asset(
                              "assets/png/success.png",
                              fit: BoxFit.contain,
                              height: 100,
                            )),
                        SizedBox(height: minHeight * 2),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            S.of(context).loan_request_placed,
                            textAlign: TextAlign.center,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: S.of(context).close,
                          isDefault: false,
                          onPressed: () {
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                '/Products', (Route<dynamic> route) => false);
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ));
  }

  @override
  void onSubmitOTP(String value) {
    Navigator.of(context).pop();
    showMessageDialog();
  }
}

enum PhotoType { profile, nidFront, nidBack }
