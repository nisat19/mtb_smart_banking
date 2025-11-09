import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/get_card_service_charge_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/transfer_providers.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class FastFundTransfer extends ConsumerStatefulWidget {
  const FastFundTransfer({super.key});

  @override
  ConsumerState<FastFundTransfer> createState() => _FastFundTransferState();
}

class _FastFundTransferState extends ConsumerState<FastFundTransfer>
    with
        CardSelectionCallback,
        AmountCallbacks,
        WidgetsBindingObserver,
        OTPInputWidgetCallback {
  int selectedCardPosition = -1;
  CardSummaryData? cardInfo;
  String? selectedBalance;
  AccountInfoData? singleData;

  double transferAmount = 0;
  String remarks = '';
  double serviceCharge = 0;
  double vat = 0;

  var userOtpValue = '';
  var userOtpRefCode = '';
  int selectedRadio = -1;
  int _selectedOption = 0;
  late OverlayEntry loader;
  String appSignature = '';

  PaymentResult paymentResult = PaymentResult();
  String beneficiaryId = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    loader = AppHelper.overlayLoader(context);
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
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
            extendedAppbar(context, "Fast Fund (Card to A/C)", false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Transfer From',
                                style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            Column(
                              children: [
                                InkWell(
                                  onTap: () => {
                                    getCardList(
                                        context, 'card_credit_prepaid', ref)
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion(),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: cardInfo == null
                                                ? Text(
                                                    'Select',
                                                    style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  )
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                          cardInfo!
                                                                  .accountType ??
                                                              "",
                                                          style: textSmall.copyWith(
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary)),
                                                      Text(
                                                          cardInfo!
                                                                  .maskedCard ??
                                                              "",
                                                          style: textSmall.copyWith(
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary)),
                                                      SizedBox(
                                                        height: minHeight / 2,
                                                      ),
                                                      Text("Available Balance",
                                                          style: textSmall.copyWith(
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary)),
                                                      Text(
                                                          AppHelper.getCurrencyFormatedText(
                                                              double.parse(
                                                                  selectedBalance!),
                                                              S
                                                                  .of(context)
                                                                  .currency_bdt),
                                                          style: textBodyBold.copyWith(
                                                              color: Theme.of(
                                                                          context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .primary)),
                                                    ],
                                                  ),
                                          ),
                                          const TrailingDownArrorWidget()
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Transfer Type',
                                style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            Column(
                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: _selectedOption == 0
                                                ? Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary
                                                : Colors.grey)),
                                    child: Row(
                                      children: [
                                        Radio<int>(
                                          value: 0,
                                          groupValue: _selectedOption,
                                          onChanged: (value) {
                                            setState(() {
                                              singleData = null;
                                              _selectedOption = value!;
                                            });
                                          },
                                        ),
                                        const Text('Own Account'),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: _selectedOption == 1
                                                ? Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary
                                                : Colors.grey)),
                                    child: Row(
                                      children: [
                                        Radio<int>(
                                          value: 1,
                                          groupValue: _selectedOption,
                                          onChanged: (value) {
                                            setState(() {
                                              singleData = null;
                                              _selectedOption = value!;
                                            });
                                          },
                                        ),
                                        const Text('MTB Other Account'),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: _selectedOption == 2
                                                ? Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary
                                                : Colors.grey)),
                                    child: Row(
                                      children: [
                                        Radio<int>(
                                          value: 2,
                                          groupValue: _selectedOption,
                                          onChanged: (value) {
                                            setState(() {
                                              singleData = null;
                                              _selectedOption = value!;
                                            });
                                          },
                                        ),
                                        const Text('Other Bank Account'),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Transfer To',
                                    style: textSmall.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () {
                                      if (cardInfo != null) {
                                        _selectedOption == 0
                                            ? _sourceAccountCardBottomSheet(
                                                context)
                                            : getOtherBankAccountBeneficiary(
                                                context,
                                                _selectedOption == 1
                                                    ? "MTBACCOUNT"
                                                    : "OTHERBANKACCOUNT");
                                      } else {
                                        showCustomSnackBar(context,
                                            "Please choose source card",
                                            isError: true);
                                      }
                                    },
                                    child: Container(
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion(),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                singleData == null
                                                    ? Text(
                                                        'Select Account',
                                                        style: textSmall.copyWith(
                                                            color: Theme.of(
                                                                        context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(
                                                                        context)
                                                                    .colorScheme
                                                                    .primary),
                                                      )
                                                    : Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            singleData!
                                                                .accountName!,
                                                            style: textSmall.copyWith(
                                                                color: Theme.of(
                                                                            context)
                                                                        .extension<
                                                                            CustomThemes>()
                                                                        ?.textPrimary ??
                                                                    Theme.of(
                                                                            context)
                                                                        .colorScheme
                                                                        .primary),
                                                          ),
                                                          Text(
                                                              singleData!
                                                                  .accountNo!,
                                                              style: textBodyBold.copyWith(
                                                                  color: Theme.of(
                                                                              context)
                                                                          .extension<
                                                                              CustomThemes>()
                                                                          ?.textPrimary ??
                                                                      Theme.of(
                                                                              context)
                                                                          .colorScheme
                                                                          .primary)),
                                                        ],
                                                      ),
                                                const TrailingDownArrorWidget()
                                              ],
                                            )),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            AmountPickerWidget(
                              amountCallbacks: this,
                              showAmount: true,
                              showRemarks: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  CustomButton(
                    text: S.of(context).submit,
                    onPressed: cardInfo != null &&
                            singleData != null &&
                            transferAmount != 0
                        ? () {
                            submitForm(false);
                          }
                        : null,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadCardBalance(CardSummaryData cardInfo, int index) async {
    GetCardServiceChargeRequestData requestData =
        GetCardServiceChargeRequestData(
            transactionType: 'FAST_FUND',
            maskedCard: cardInfo.maskedCard ?? '',
            productBin: cardInfo.productBin ?? '',
            cardAccountNumber: cardInfo.cardAccountNum ?? '',
            amount: '100');
    GetCardServiceChargeResponseDOM getCardServiceChargeResponseDOM =
        await ref.read(getCardServiceCharge(requestData).future);
    if (getCardServiceChargeResponseDOM.globalResponse.isValid!) {
      ref.read(isCardChargeDisplay.notifier).state =
          getCardServiceChargeResponseDOM.data?.isChargeAllowed ?? false;
      ref.read(cardTransferCharge.notifier).state =
          getCardServiceChargeResponseDOM.data?.chargePercentage
                  ?.toDoubleWithTwoDecimals() ??
              0.0;
      ref.read(cardTransferVat.notifier).state = getCardServiceChargeResponseDOM
              .data?.vatPercentage
              ?.toDoubleWithTwoDecimals() ??
          0.0;
      ref.read(cardTransferMinimumCharge.notifier).state =
          getCardServiceChargeResponseDOM.data?.minChargeAmount
                  ?.toDoubleWithTwoDecimals() ??
              0.0;
      setState(() {
        selectedCardPosition = index;
        this.cardInfo = cardInfo;
        selectedBalance =
            getCardServiceChargeResponseDOM.data!.availableBalance ?? "";
      });
    } else {
      AppHelper.handleExecutionFailed(
          context, getCardServiceChargeResponseDOM.globalResponse);
    }
  }

  @override
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index) {}

  @override
  void onPaymentSelected(String paymentStandard) {}

  Future<void> getCardList(context, String cardType, WidgetRef ref) async {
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
    final cardListResponse = await ref.read(cardListProvider(cardType).future);

    AppHelper.hideLoader(loader);
    if (cardListResponse!.globalResponse!.isValid! &&
        cardListResponse.data != null &&
        cardListResponse.data!.isNotEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            return ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BottomSheetTitle(titleString: 'Select Card'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: cardListResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          CardSummaryData singleCard =
                              cardListResponse.data![index];
                          return ListTile(
                            leading: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppHelper.getOrgIcon(
                                    context, singleCard.cardVendor ?? ""),
                                Text(singleCard.cardType ?? "",
                                    style: textSmall.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary))
                              ],
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedCardPosition,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleCard.maskedCard ?? '',
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleCard.accountType ?? '',
                              style: textBody.copyWith(
                                  fontSize: 14, color: AppColor.gray),
                            ),
                            onTap: () {
                              loadCardBalance(singleCard, index);
                              Navigator.pop(context);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, cardListResponse.globalResponse);
    }
  }

  @override
  void onAmountListen(String amount) {
    setState(() {
      transferAmount =
          amount.isEmpty ? 0 : double.parse(amount.replaceCommasBdt());
    });
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    this.vat = double.parse(vat);
    serviceCharge = double.parse(charge);
  }

  @override
  void onRemarksListen(String value) {
    remarks = value;
  }

  Future<void> _sourceAccountCardBottomSheet(context) async {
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
    const selectedRadio = -1;
    Tuple2<dynamic, String> data =
        await ref.read(mtbSourceAccountsProvider("SOURCE").future);
    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(bottomSheetCornerRadiusSize),
              topRight: Radius.circular(bottomSheetCornerRadiusSize),
            ),
          ),
          builder: (BuildContext bc) {
            return ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                  topRight: Radius.circular(bottomSheetCornerRadiusSize)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BottomSheetTitle(titleString: 'Select Account'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: data.item1.length,
                        itemBuilder: (BuildContext context, int index) {
                          AccountInfoData singleData = data.item1[index];
                          return ListTile(
                            leading: Image.asset(
                              'assets/png/ic_mtb_logo_red.png',
                              width: 48,
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.accountProductName ?? '',
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleData.accountNo ?? '',
                              style: textMedium.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            onTap: () {
                              setState(() {
                                this.singleData = singleData;
                              });
                              Navigator.pop(context);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  Future<void> getOtherBankAccountBeneficiary(
      context, String beneficiaryFor) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    Tuple2<dynamic, String> data =
        await ref.read(mtbAccountBenProvider(beneficiaryFor).future);
    AppHelper.hideLoader(loader);

    if (data.item1.isNotEmpty) {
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
                const BottomSheetTitle(titleString: 'Select Beneficiary'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.item1.length,
                      itemBuilder: (BuildContext context, int index) {
                        MTBOtherAccountBeneficiaryResponseData singleData =
                            data.item1[index];
                        return ListTile(
                          leading: AppHelper.of(context)
                              .getNetworkImageWithSize(
                                  singleData.bankImage ?? ''),
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleData.beneficiaryAccountNo ?? '',
                            style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          subtitle: Text(singleData.nickName ?? '',
                              style: textTitleGray14.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                          onTap: () async {
                            AccountInfoData data = AccountInfoData();
                            beneficiaryId = '${singleData.beneficiaryId!}';
                            data.accountName = singleData.nickName;
                            data.accountNo = singleData.beneficiaryAccountNo;
                            data.accountType = singleData.beneficiaryType;
                            setState(() {
                              this.singleData = data;
                            });
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(
          context,
          data.item2.toUpperCase() == "SUCCESS"
              ? S.of(context).no_beneficiary
              : data.item2,
          isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  Future<void> submitForm(bool isResent) async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (cardInfo == null) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_source_acc_card,
            isWarning: true);
      }
      return;
    }
    if (singleData == null) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_destination_acc_card,
            isWarning: true);
      }
      return;
    }

    if (transferAmount <= 0) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).zero_balance_warning_msg,
            isWarning: true);
      }
      return;
    }

    if (selectedBalance != null &&
        selectedBalance!.toDoubleWithTwoDecimals() <
            (transferAmount + serviceCharge + vat)) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
            isWarning: true);
      }
      return;
    }

    var transactionType = TransactionsType.FASTFUND.name;
    if (selectedRadio == 2) {
      transactionType = TransactionsType.BEFTN.name;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await OTPPurposeTypeIdConstants.ownTransferPurpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.ownTransferTypeID
            .toString()
            .encrypted(),
        isOTPForCardMobile: false,
        isResent: isResent,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: cardInfo!.accountNumber!,
            drAccountType: await cardInfo!.accountType!.encrypted(),
            crAccountNo: await singleData!.accountNo!.encrypted(),
            amount: await transferAmount.toString().encrypted(),
            txnType: await transactionType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (!isResent && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From', value: cardInfo!.maskedCard!),
          NameValuePairModel(
              name: 'Transfer To', value: singleData!.accountNo!),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(transferAmount + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(
            context,
            (await response?.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    mtbTransferRequest();
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  Future<void> mtbTransferRequest() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    /*Transaction Type Identification*/
    var transactionType = TransactionsType.FASTFUND.name;
    if (_selectedOption == 2) {
      transactionType = TransactionsType.BEFTN.name;
    }

    if (transactionType.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).transaction_not_possible,
            isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose:
            await OTPPurposeTypeIdConstants.ownTransferPurpose.encrypted());

    OwnTransferRequestData requestData = OwnTransferRequestData(
        beneficiaryId: beneficiaryId.isEmpty ? "0" : beneficiaryId,
        beneficiaryName: "",
        beneficiaryNickName: '',
        isSavedAsBeneficiary: false,
        drAccountNo: await cardInfo!.accountNumber!.decrypted(),
        drAccountType: "CARD",
        crAccountNo:
            singleData!.accountNo != null ? singleData!.accountNo! : "",
        crAccountType: "ACCOUNT",
        transferAmount: transferAmount.toString(),
        vat: '$vat',
        serviceCharge: '$serviceCharge',
        remarks: remarks,
        currency: "",
        clientID: cardInfo!.customerCode!,
        otpServiceVerification: otpData);
    OwnTransferResponseDOM? response = await ref.read(
        ownAccountCardTransferResponse(Tuple2(requestData, transactionType))
            .future);
    AppHelper.hideLoader(loader);

    paymentResult.source = cardInfo!.maskedCard!;
    paymentResult.destination = singleData!.accountNo!;

    paymentResult.amount = '${transferAmount + serviceCharge + vat}';

    paymentResult.balance = (selectedBalance!.toDoubleWithTwoDecimals() -
            transferAmount.toString().toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'Fast Fund Transfer is Successful';

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'Bill', transactionId: response.data!.trxnId ?? '0'))
                .future);

        if (downloadRes != null) {
          AppHelper.launchURL(downloadRes.data!.sourceUrl!);
        } else {
// ignore: use_build_context_synchronously
          showCustomSnackBar(context, S.of(context).failed_report_download);
        }
        //showCustomSnackBar(context, S.of(context).not_available);
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (response != null && !response.globalResponse!.isValid!) {
      paymentResult.success = false;
      paymentResult.title = 'Fast Fund Transfer Failed';

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'Fast Fund Transfer Failed';

      paymentResult.subTitle = "";
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () async {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };
    if (context.mounted) {
      Navigator.of(context).pushNamed('/SchoolSuccessFailed');
    }
  }
}
