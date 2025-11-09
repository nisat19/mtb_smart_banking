/*
 * Created on Thu Sep 26 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable  as
class SourceAccountSelectionWidget extends ConsumerStatefulWidget {
  late AccountSelectionCallback accountSelectionCallback;
  SourceOrDestination sourceOrDestination = SourceOrDestination.source;
  String? sourceType;
  bool? showBalance;
  String? title;
  int? index;

  SourceAccountSelectionWidget(
      {super.key,
      required this.accountSelectionCallback,
      required this.sourceOrDestination,
      this.sourceType,
      this.showBalance,
      this.title,
      this.index});

  @override
  ConsumerState<SourceAccountSelectionWidget> createState() =>
      _SourceAccountSelectionWidgetState();
}

class _SourceAccountSelectionWidgetState
    extends ConsumerState<SourceAccountSelectionWidget> {
  final selectedAccountTitleProvider = StateProvider<String>((ref) => '');

  final selectedAccountPositionProvider = StateProvider<int>((ref) => -1);

  final selectedAccountProvider = StateProvider<String>((ref) => '');

  final selectedAccountBalanceProvider = StateProvider<String>((ref) => '');

  @override
  Widget build(BuildContext context) {
    //River Pod Variable Listening
    final selectedAccountTitle = ref.watch(selectedAccountTitleProvider);
    final selectedAccountPosition = ref.watch(selectedAccountPositionProvider);
    final selectedAccount = ref.watch(selectedAccountProvider);
    final selectedAccountBalance = ref.watch(selectedAccountBalanceProvider);

    return Container(
      padding: const EdgeInsets.all(8),
      child: Wrap(
        children: [
          widgetTitle(context,(widget.sourceOrDestination == SourceOrDestination.source)
              ? widget.title ?? S.of(context).source_account_selection
              : S.of(context).destination_account_selection),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: InkWell(
              onTap: () => {
                _sourceAccountBottomSheet(
                    context,
                    widget.sourceType ??
                        widget.sourceOrDestination.name.toUpperCase(),
                    ref)
              },
              child: Row(
                children: [
                  Expanded(
                    child: selectedAccountPosition == -1
                        ? Text(
                            selectedAccountTitle.isEmpty
                                ? 'Select Account'
                                : selectedAccountTitle,
                            style: textSmall.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                            ))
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
                                        'Selected Account Number'.capitalize(),
                                        style: textSmall.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                      ),
                                      Text(
                                        selectedAccount,
                                        style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              if (widget.sourceOrDestination ==
                                          SourceOrDestination.source &&
                                      widget.showBalance == null
                                  ? true
                                  : widget.showBalance!)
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
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                      ),
                                      Text(
                                        '৳ ${selectedAccountBalance.toDoubleWithTwoDecimals().formatWithCommasAndTwoDecimals()}',
                                        style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //Source & Destination Account
  Future<void> _sourceAccountBottomSheet(
      context, String sourceType, WidgetRef ref) async {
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
    final selectedRadio = ref.read(selectedAccountPositionProvider);
    Tuple2<dynamic, String> data =
        await ref.read(mtbSourceAccountsProvider(sourceType).future);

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
                              singleData.accountNo ?? '',
                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleData.accountProductName ?? '',
                              style: textSmall.copyWith(color: AppColor.gray),
                            ),
                            onTap: () {
                              ref
                                  .read(
                                      selectedAccountPositionProvider.notifier)
                                  .state = index;
                              ref.read(selectedAccountProvider.notifier).state =
                                  singleData.accountNo ?? '';
                              ref
                                  .read(selectedAccountBalanceProvider.notifier)
                                  .state = singleData.balance ?? '';
                              ref
                                  .read(selectedAccountTitleProvider.notifier)
                                  .state = singleData.accountProductName ?? '';
                              widget.accountSelectionCallback.onAccountSelect(
                                widget.sourceOrDestination,
                                singleData.accountNo ?? '',
                                singleData.balance ?? '',
                                widget.index ?? 0,
                              );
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
}

//Source Destination Account selection Delegate method
mixin AccountSelectionCallback {
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index);
}
