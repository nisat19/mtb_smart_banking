/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
/*Created by Md Arifur Rahaman on 28th Dec 2023*/

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/dom/get_card_service_charge_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

import '../../../generated/l10n.dart';
import '../../model/source_account_model.dart';
import '../../model/source_card_model.dart';
import '../transfer_providers.dart';

const double titleFontSize = 14.0;
const double valueFontSize = 16.0;

/*List with bottomSheet common widget for select source/destination Account/Card*/
// ignore: must_be_immutable
class SourceDestinationAccountCardSelectionWidget
    extends ConsumerStatefulWidget {
  late SourceOrDestination sourceOrDestination;
  late SourceDestinationCallbacks sourceDestinationCallbacks;
  late String transactionType;
  List<Values>? values;
  int? index;

  SourceDestinationAccountCardSelectionWidget(
      {super.key,
      required this.sourceOrDestination,
      required this.sourceDestinationCallbacks,
      required this.transactionType,
      this.values,
      this.index});

  @override
  ConsumerState<SourceDestinationAccountCardSelectionWidget> createState() =>
      _SourceDestinationAccountCardSelectionWidgetState();
}

class _SourceDestinationAccountCardSelectionWidgetState
    extends ConsumerState<SourceDestinationAccountCardSelectionWidget> {
  final selectedSourceType = StateProvider<String>((ref) => '');
  final selectedAccountCardLbl = StateProvider<String>((ref) => '');
  final selectedSourceTypeInt = StateProvider<int>((ref) => -1);
  final selectedAccountCardPositionInt = StateProvider<int>((ref) => -1);
  final selectedAccountCard = StateProvider<String>((ref) => '');
  final selectedAccountCardBalance = StateProvider<String>((ref) => '');

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context,widget.sourceOrDestination == SourceOrDestination.source
              ? S.of(context).source_selection_level
              : S.of(context).destination_selection_level),
          InkWell(
            onTap: () => {_settingModalBottomSheet(context)},
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        (ref.watch(selectedSourceType).isEmpty)
                            ? (widget.sourceOrDestination ==
                                    SourceOrDestination.source)
                                ? S.of(context).source_type
                                : S.of(context).destination_type
                            : ref.watch(selectedSourceType).capitalize(),
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    const TrailingDownArrorWidget()
                  ],
                ),
              ),
            ),
          ),

          if (ref.watch(selectedSourceTypeInt) != -1)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                onTap: () => {
                  if (ref.read(selectedSourceType) ==
                      SourceType.account.name.toUpperCase())
                    {
                      _sourceAccountCardBottomSheet(
                          context,
                          SourceType.account,
                          widget.values != null && widget.values!.isNotEmpty
                              ? widget.values!.first.serviceType!
                              : widget.sourceOrDestination.name.toUpperCase())
                    }
                  else
                    {
                      _sourceAccountCardBottomSheet(
                          context,
                          SourceType.card,
                          widget.values != null && widget.values!.isNotEmpty
                              ? widget.values!.last.serviceType!
                              : widget.sourceOrDestination ==
                                      SourceOrDestination.source
                                  ? "fast_fund_new"
                                  : "fast_fund_prepaid")
                    }
                },
                child: Container(
                  decoration: CustomStyle.of(context).getCBoxdecortion(),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: ref.watch(selectedAccountCardLbl).isEmpty
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Select ${ref.watch(selectedSourceType).capitalize()}',
                                      style: textSmall.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    ),
                                    const TrailingDownArrorWidget()
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                                ref
                                                    .watch(
                                                        selectedAccountCardLbl)
                                                    .capitalize(),
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary)),
                                            Text(
                                              ref.watch(
                                                selectedAccountCard,
                                              ),
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                          ],
                                        ),
                                        const TrailingDownArrorWidget()
                                      ],
                                    ),
                                    if (ref.watch(
                                                selectedAccountCardPositionInt) !=
                                            -1 &&
                                        widget.sourceOrDestination ==
                                            SourceOrDestination.source)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              'Available Balance',
                                              style: textSmall.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            Text(
                                                '৳ ${(ref.watch(selectedAccountCardBalance).toDoubleWithTwoDecimals()).formatWithCommasAndTwoDecimals()}',
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          // if (ref.watch(selectedAccountCardPositionInt) != -1 &&
          //     widget.sourceOrDestination == SourceOrDestination.source)
          //   SizedBox(
          //     height: minHeight,
          //   ),
          // if (ref.watch(selectedAccountCardPositionInt) != -1)
          //   Padding(
          //     padding: const EdgeInsets.symmetric(vertical: 8),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.stretch,
          //       children: [
          //         Text(
          //           'Selected Account/Card Number',
          //           style: textSmall.copyWith(
                                // color: Theme.of(context)
                                //         .extension<CustomThemes>()
                                //         ?.textPrimary ??
                                //     Theme.of(context).colorScheme.primary),
          //         ),
          //         Text(
          //           ref.watch(selectedAccountCard),
          //           style: textSemiLarge,
          //         )
          //       ],
          //     ),
          //   ),
          // if (ref.watch(selectedAccountCardPositionInt) != -1 &&
          //     widget.sourceOrDestination == SourceOrDestination.source)
          //   Padding(
          //     padding: const EdgeInsets.symmetric(vertical: 0),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.stretch,
          //       children: [
          //          Text(
          //           'Available Balance',
          //           style: textSmall.copyWith(
          //                       color: Theme.of(context)
          //                               .extension<CustomThemes>()
          //                               ?.textPrimary ??
          //                           Theme.of(context).colorScheme.primary),
          // //         ),
          //         Text(
          //           '৳ ${(ref.watch(selectedAccountCardBalance).toDoubleWithTwoDecimals()).formatWithCommasAndTwoDecimals()}',
          //           style: textSemiLarge
          //         ),
          //       ],
          //     ),
          //   ),
        ],
      ),
    );
  }

  //Source & Destination Type Selection Bottom Sheet
  Future<void> _settingModalBottomSheet(context) async {
    List<CommonModel> response = await ref.read(transferTypeProvider.future);
    final selectedRadio = ref.read(selectedSourceTypeInt);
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
            child: Padding(
              padding: Platform.isAndroid
                  ? const EdgeInsets.only(bottom: 44)
                  : const EdgeInsets.only(bottom: 44),
              child: Container(
                // clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16))),
                child: Wrap(
                  children: <Widget>[
                    Container(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.backgroundColor ??
                          Colors.white,
                      child: const BottomSheetTitle(
                        titleString: 'Select Type',
                      ),
                    ),
                    ListTile(
                        leading: Icon(
                          Icons.account_balance,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(
                          response[0].name,
                          style: textTitleGray14.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary),
                        ),
                        trailing: Radio(
                            value: 0,
                            groupValue: selectedRadio,
                            activeColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        onTap: () {
                          Navigator.pop(context);
                          ref.read(selectedSourceTypeInt.notifier).state = 0;
                          ref
                              .read(selectedAccountCardLbl.notifier)
                              .update((state) => "");
                          ref
                              .read(selectedAccountCardPositionInt.notifier)
                              .state = -1;
                          ref.read(selectedSourceType.notifier).state =
                              SourceType.account.name.toUpperCase();
                          if (widget.sourceOrDestination ==
                              SourceOrDestination.source) {
                            ref.read(isCardChargeDisplay.notifier).state =
                                false;
                          }
                          ref.read(selectedSourceTypeInt.notifier).state = 0;
                          widget.sourceDestinationCallbacks
                              .onSourceDestinationAccCardSelect(
                                  SourceType.account,
                                  widget.sourceOrDestination,
                                  '',
                                  '',
                                  "",
                                  widget.index ?? 0);
                          ref.read(globalSelectedSourceType.notifier).state =
                              'ACCOUNT';
                        }),
                    CustomDivider(
                      dividerColor: Colors.grey.shade300,
                      horizontalPadding: 16.0,
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.credit_card,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
                        response[1].name,
                        style: textTitleGray14.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary),
                      ),
                      trailing: Radio(
                          value: 1,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        Navigator.pop(context);
                        ref.read(selectedSourceTypeInt.notifier).state = 1;
                        ref
                            .read(selectedAccountCardPositionInt.notifier)
                            .state = -1;
                        ref
                            .read(selectedAccountCardLbl.notifier)
                            .update((state) => "");
                        ref.read(selectedSourceType.notifier).state =
                            SourceType.card.name.toUpperCase();
                        ref.read(selectedSourceTypeInt.notifier).state = 1;

                        widget.sourceDestinationCallbacks
                            .onSourceDestinationAccCardSelect(
                                SourceType.card,
                                widget.sourceOrDestination,
                                '',
                                '',
                                "",
                                widget.index ?? 0);
                        ref.read(globalSelectedSourceType.notifier).state =
                            'CARD';
                      },
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  //Source & Destination Account Or Card Selection Bottom Sheet
  Future<void> _sourceAccountCardBottomSheet(
      context, SourceType sourceType, String serviceType) async {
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
    final selectedRadio = ref.read(selectedAccountCardPositionInt);
    Tuple2<dynamic, String> data;
    if (sourceType == SourceType.account) {
      data = await ref.read(mtbSourceAccountsProvider(serviceType).future);
    } else {
      data = await ref
          .read(destinationTransferrableCardsProvider(serviceType).future);
    }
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
                  sourceType == SourceType.account
                      ? const BottomSheetTitle(titleString: 'Select Account')
                      : const BottomSheetTitle(titleString: 'Select Card'),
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
                          if (sourceType == SourceType.account) {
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
                                      Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                                  hoverColor: AppColor.gray,
                                  onChanged: null),
                              title: Text(
                                singleData.accountProductName ?? '',
                                style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary),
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
                                Navigator.pop(context);
                                ref
                                    .read(
                                        selectedAccountCardPositionInt.notifier)
                                    .state = index;
                                ref.read(selectedAccountCard.notifier).state =
                                    singleData.accountNo ?? '';
                                ref
                                    .read(selectedAccountCardBalance.notifier)
                                    .state = singleData.balance ?? '';
                                ref
                                        .read(selectedAccountCardLbl.notifier)
                                        .state =
                                    singleData.accountProductName ?? '';
                                widget.sourceDestinationCallbacks
                                    .onSourceDestinationAccCardSelect(
                                        SourceType.account,
                                        widget.sourceOrDestination,
                                        singleData.accountNo ?? '',
                                        singleData.balance ?? '',
                                        "",
                                        widget.index ?? 0);
                              },
                            );
                          } else {
                            SourceCardData singleData = data.item1[index];
                            return ListTile(
                              leading: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppHelper.getOrgIcon(
                                      context, singleData.cardVendor ?? ""),
                                  Text(
                                    singleData.cardType ?? '',
                                    style: textBody.copyWith(
                                        fontSize: 10,
                                        color: AppColor.prepardCard),
                                  )
                                ],
                              ),
                              trailing: Radio(
                                  value: index,
                                  groupValue: selectedRadio,
                                  activeColor:
                                      Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                                  hoverColor: AppColor.gray,
                                  onChanged: null),
                              title: Text(
                                singleData.maskedCard ?? '',
                                style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                              subtitle: Text(singleData.accountType ?? '',
                                  style: text12Gray.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                              onTap: () async {
                                Navigator.pop(context);
                                ref
                                    .read(
                                        selectedAccountCardPositionInt.notifier)
                                    .state = index;
                                ref.read(selectedAccountCard.notifier).state =
                                    singleData.maskedCard ?? '';
                                ref
                                    .read(selectedAccountCardLbl.notifier)
                                    .state = singleData.accountType ?? '';

                                if (widget.sourceOrDestination ==
                                        SourceOrDestination.source &&
                                    widget.transactionType.isNotEmpty) {
                                  _sourceCardBalance(context, singleData);
                                } else {
                                  widget.sourceDestinationCallbacks
                                      .onSourceDestinationAccCardSelect(
                                          SourceType.card,
                                          widget.sourceOrDestination,
                                          await singleData.accountNumber
                                              .toString()
                                              .decrypted(),
                                          '',
                                          "",
                                          widget.index ?? 0);
                                }
                              },
                            );
                          }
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

  //get source selected card balance when neededwha
  Future<void> _sourceCardBalance(
      BuildContext context, SourceCardData selectedSourceCard) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    if (context.mounted) {
      loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
    }

    GetCardServiceChargeRequestData requestData =
        GetCardServiceChargeRequestData(
            transactionType: widget.transactionType, //'FAST_FUND',
            maskedCard: selectedSourceCard.maskedCard ?? '',
            productBin: selectedSourceCard.productBin ?? '',
            cardAccountNumber: selectedSourceCard.cardAccountNum ?? '',
            amount: '100');
    GetCardServiceChargeResponseDOM getCardServiceChargeResponseDOM =
        await ref.read(getCardServiceCharge(requestData).future);

    if (getCardServiceChargeResponseDOM.globalResponse.isValid ?? false) {
      ref.read(selectedAccountCardBalance.notifier).state =
          getCardServiceChargeResponseDOM.data?.availableBalance ?? '';
      widget.sourceDestinationCallbacks.onSourceDestinationAccCardSelect(
          SourceType.card,
          widget.sourceOrDestination,
          await selectedSourceCard.accountNumber.toString().decrypted(),
          getCardServiceChargeResponseDOM.data?.availableBalance ?? '',
          selectedSourceCard.customerCode,
          widget.index ?? 0);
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
    } else {
      ref.read(isCardChargeDisplay.notifier).state = false;
      ref.read(selectedAccountCardPositionInt.notifier).state = -1;
      if (context.mounted) {
        AppHelper.handleExecutionFailed(
            context, getCardServiceChargeResponseDOM.globalResponse);
      }
    }

    AppHelper.hideLoader(loader);
  }
}

//Source Destination Account selection Delegate method
mixin SourceDestinationCallbacks {
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index);
}

class CustomDivider extends StatelessWidget {
  final Color dividerColor;
  final double horizontalPadding;
  final double verticalPadding;
  const CustomDivider(
      {super.key,
      required this.dividerColor,
      required this.horizontalPadding,
      this.verticalPadding = 0.0});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding, vertical: verticalPadding),
      child: Container(
        color: dividerColor,
        height: 1,
      ),
    );
  }
}

class BottomSheetTitle extends StatelessWidget {
  final String titleString;
  const BottomSheetTitle({super.key, required this.titleString});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 16,
      ),
      color: Theme.of(context).extension<CustomThemes>()!.primary ??
          Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
      child: Center(
          child: Text(titleString,
              style: text14GrayBold.copyWith(
                  color: Colors.white, fontWeight: FontWeight.w500))),
    );
  }
}

mixin BeneficiarySelectionCallback {
  void onBeneficiarySelectOrInput(
      String beneficiaryNo, String beneficiaryId, String beneficiaryType);
}
