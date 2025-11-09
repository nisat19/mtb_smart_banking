/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_list_response_dom.dart';
import 'package:mtb_smart_banking/views/transaction_limits/viewmodels/transaction_limit_viewmodel.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class TransactionTypeSelectionWidget extends ConsumerStatefulWidget {
  late TransactoinTypeSelectionCallback transactoinTypeSelectionCallback;
  TransactionTypeSelectionWidget(
      {super.key, required this.transactoinTypeSelectionCallback});

  @override
  ConsumerState<TransactionTypeSelectionWidget> createState() =>
      _TransactionTypeSelectionWidgetState();
}

class _TransactionTypeSelectionWidgetState
    extends ConsumerState<TransactionTypeSelectionWidget> {
  final selectedTransactionTypePosiProvider = StateProvider<int>((ref) => -1);

  final selectedTransactionTypeProvider = StateProvider((ref) => 'Select');

  @override
  Widget build(BuildContext context) {
    final transactionType = ref.watch(selectedTransactionTypeProvider);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          widgetTitle(context,"Transaction Type"),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: GestureDetector(
              onTap: () => transactionTypeSelection(context, ref),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        transactionType,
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
          ),
        ],
      ),
    );
  }

  void transactionTypeSelection(context, WidgetRef ref) async {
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

    final getTransactionTypeListRes =
        await ref.read(transactionTypeListProvider.future);
    AppHelper.hideLoader(loader);

    if (getTransactionTypeListRes.globalResponse!.isValid! &&
        getTransactionTypeListRes.data != null) {
      final selectedRadio = ref.read(selectedTransactionTypePosiProvider);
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
                  const BottomSheetTitle(
                      titleString: 'Select Transaction Type'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: getTransactionTypeListRes.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          TransactionListResponseData data =
                              getTransactionTypeListRes.data![index];
                          return ListTile(
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              data.profileName!,
                              style:textBody,
                            ),
                            onTap: () {
                              ref
                                  .read(selectedTransactionTypePosiProvider
                                      .notifier)
                                  .state = index;
                              ref
                                  .read(
                                      selectedTransactionTypeProvider.notifier)
                                  .state = data.profileName!;
                              widget.transactoinTypeSelectionCallback
                                  .onTransactionSelected(
                                      data.profileId!, data.profileName!);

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
      AppHelper.showSnackbar(
          context,
          await getTransactionTypeListRes.globalResponse!.executionMessage!
              .decrypted());
    }
  }
}

// Card Payment Selection Callback
mixin TransactoinTypeSelectionCallback {
  void onTransactionSelected(String selectedTypeId, selectedTypeName);
}
