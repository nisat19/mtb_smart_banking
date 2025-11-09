/*
 * Created on Tue Oct 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/positive_pay_screen.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/stop_cheque_screen.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/account_cheque_book_selection_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

import '../../../generated/l10n.dart';
import '../../model/source_card_model.dart';
import '../viewodels/cheque_sevice_viewmodel.dart';

// ignore: must_be_immutable
class OwnAccountCardSelectionWidget extends ConsumerStatefulWidget {
  late String serviceType;
  late AccountCardSelectionCallback callback;

  OwnAccountCardSelectionWidget(
      {super.key, required this.serviceType, required this.callback});

  @override
  ConsumerState<OwnAccountCardSelectionWidget> createState() =>
      _OwnAccountCardSelectionWidgetState();
}

class _OwnAccountCardSelectionWidgetState
    extends ConsumerState<OwnAccountCardSelectionWidget> {
  final selectTypeLbl = StateProvider<String>((ref) => '');
  final selectTypePosition = StateProvider<int>((ref) => -1);
  final selectAccountCard = StateProvider<String>((ref) => '');
  final selectAccountCardPosition = StateProvider<int>((ref) => -1);

  @override
  Widget build(BuildContext context) {
    final typeLbl = ref.watch(selectTypeLbl);
    final typePosi = ref.watch(selectTypePosition);

    final selectedAccountCard = ref.watch(selectAccountCard);
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context,S.of(context).select_type),
          InkWell(
            onTap: () => {_settingModalBottomSheet(context)},
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        typeLbl.isEmpty ? S.of(context).select_type : typeLbl,
                        style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                    ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            ),
          ),
          if (ref.watch(selectTypePosition) != -1)
            Column(
              children: [
                SizedBox(
                  height: minHeight,
                ),
                widgetTitle(context,'Select ${typePosi == 0 ? 'Account' : 'Card'}'),
                InkWell(
                    onTap: () => {
                          _sourceAccountCardBottomSheet(
                              context,
                              typePosi == 0
                                  ? SourceType.account
                                  : SourceType.card)
                        },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                selectedAccountCard.isEmpty
                                    ? ('Select ${typePosi == 0 ? 'Account' : 'Card'}')
                                    : selectedAccountCard,
                                style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                            ),
                          ),
                          const TrailingDownArrorWidget()
                        ],
                      ),
                    )),
              ],
            ),
        ],
      ),
    );
  }

  //Source & Destination Type Selection Bottom Sheet
  Future<void> _settingModalBottomSheet(context) async {
    List<CommonModel> response = await ref.read(transferTypeProvider.future);
    final selectedRadio = ref.read(selectTypePosition);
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
                  ? const EdgeInsets.only(bottom: 8)
                  : const EdgeInsets.only(bottom: 44),
              child: Container(
                // clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16))),
                child: Wrap(
                  children: <Widget>[
                    const BottomSheetTitle(
                      titleString: 'Select Type',
                    ),
                    ListTile(
                        leading: Icon(
                          Icons.account_balance,
                          color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(
                          response[0].name,
                          style: textTitleGray14.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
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
                          //for positivepay upon selection string will be reset
                          ref.read(selectedChequeTitle.notifier).state = '';
                          ref.read(selectedChequePosition.notifier).state = -1;
                          ref.read(showChequeLefWidget.notifier).state = false;
                          ref.read(showChequeLefReasonWidget.notifier).state =
                              false;

                          ref.read(selectTypePosition.notifier).state = 0;
                          ref
                              .read(selectTypeLbl.notifier)
                              .update((state) => response[0].name);
                          ref.read(selectAccountCard.notifier).state = '';
                          ref.read(selectAccountCardPosition.notifier).state =
                              -1;

                          widget.callback.onAccountCardSelection('', '', '');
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
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
                        response[1].name,
                        style: textTitleGray14.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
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
                        //for positivepay upon selection string will be reset
                        ref.read(selectedChequeTitle.notifier).state = '';
                        ref.read(selectedChequePosition.notifier).state = -1;
                        ref.read(showChequeLefWidget.notifier).state = false;
                        ref.read(showChequeLefReasonWidget.notifier).state =
                            false;

                        ref.read(selectTypePosition.notifier).state = 1;
                        ref
                            .read(selectTypeLbl.notifier)
                            .update((state) => response[1].name);
                        ref.read(selectAccountCard.notifier).state = '';
                        widget.callback.onAccountCardSelection('', '', '');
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
      context, SourceType sourceType) async {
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
    final selectedRadio = ref.read(selectAccountCardPosition);
    Tuple2<dynamic, String> data;
    if (sourceType == SourceType.account) {
      final accountResponse =
          await ref.read(ownAccountSummeryProvider(widget.serviceType).future);

      if (accountResponse != null &&
          accountResponse.globalResponse != null &&
          accountResponse.globalResponse!.isValid! &&
          accountResponse.data != null) {
        data = Tuple2(accountResponse.data!,
            accountResponse.globalResponse!.executionMessage!);
      } else {
        data = Tuple2(
            [],
            await accountResponse!.globalResponse!.executionMessage!
                .decrypted());
      }
    } else {
      data = await ref.read(
          destinationTransferrableCardsProvider(widget.serviceType).future);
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
                            OwnAccountSummeryResponseData singleData =
                                data.item1[index];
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
                                singleData.accountType ?? '',
                                style: textSmall.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,),
                              ),
                              subtitle: Text(
                                singleData.accountNumber ?? '',
                                style: textMedium.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,),
                              ),
                              onTap: () {
                                Navigator.pop(context);
                                ref
                                    .read(selectAccountCardPosition.notifier)
                                    .state = index;
                                ref.read(selectAccountCard.notifier).state =
                                    singleData.accountNumber ?? '';
                                widget.callback.onAccountCardSelection(
                                    singleData.accountNumber ?? '',
                                    sourceType.name,
                                    '');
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
                                    .read(selectAccountCardPosition.notifier)
                                    .state = index;
                                ref.read(selectAccountCard.notifier).state =
                                    singleData.maskedCard ?? '';
                                widget.callback.onAccountCardSelection(
                                    await singleData.accountNumber
                                            ?.decrypted() ??
                                        '',
                                    sourceType.name,
                                    singleData.cardAccountNum);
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
}

mixin AccountCardSelectionCallback {
  void onAccountCardSelection(
      String accountCardNo, String accountCard, String? cardAccountNum);
}
