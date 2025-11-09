/*
 * Created on Sun Oct 06 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/profiders/cheque_service_provider.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
final selectedChequeTitle = StateProvider<String>((ref) => '');
final selectedChequePosition = StateProvider<int>((ref) => -1);

class AccountChequeBookSelectionWidget extends ConsumerStatefulWidget {
  late AccountCardChequeSelectionCallback callback;

  AccountChequeBookSelectionWidget({super.key, required this.callback});

  @override
  ConsumerState<AccountChequeBookSelectionWidget> createState() =>
      _AccountChequeBookSelectionWidgetState();
}

class _AccountChequeBookSelectionWidgetState
    extends ConsumerState<AccountChequeBookSelectionWidget> {
  @override
  Widget build(BuildContext context) {
    final typeLbl = ref.watch(selectedChequeTitle);

    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context,'Select Cheque Book'),
          InkWell(
            onTap: () => {
              if (ref.read(selectedAccountCardForChequebook).isEmpty)
                {showCustomSnackBar(context, 'Select Acc/Card', isError: true)}
              else
                {
                  getAccountCardChebook(
                      context, ref.read(selectedAccountCardForChequebook))
                }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              decoration: CustomStyle.of(context).getCBoxdecortion(),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        typeLbl.isEmpty ? 'Select Cheque' : typeLbl,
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
        ],
      ),
    );
  }

  //Get Chequebooks List
  Future<void> getAccountCardChebook(context, String accountCardNo) async {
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
    final selectedRadio = ref.read(selectedChequePosition);
    final chequeResponse =
        await ref.read(accountChequeListProvider(accountCardNo).future);
    AppHelper.hideLoader(loader);
    if (chequeResponse.globalResponse!.isValid! &&
        chequeResponse.data != null) {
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
                  const BottomSheetTitle(titleString: 'Select Cheque Book'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: chequeResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          ChequeBookSummaryResponseData singleCheque =
                              chequeResponse.data![index];
                          return ListTile(
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              'Cheque Book ${singleCheque.chequeBookNo} (${singleCheque.chequeLeaveStart}-${singleCheque.chequeLeaveEnd})',
                              style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleCheque.chequeStatus ?? '',
                              style: textMedium.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            onTap: () {
                              Navigator.pop(context);
                              ref.read(selectedChequeTitle.notifier).state =
                                  'Cheque Book ${singleCheque.chequeBookNo} (${singleCheque.chequeLeaveStart}-${singleCheque.chequeLeaveEnd})';
                              ref.read(selectedChequePosition.notifier).state =
                                  index;
                              ref
                                  .read(selectedAccountCardChequebook.notifier)
                                  .state = singleCheque.chequeBookNo ?? '';

                              widget.callback.onAccountCardChequeSelection(
                                  singleCheque.chequeBookNo ?? '');
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else {
      showCustomSnackBar(context,
          await chequeResponse.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }
}

mixin AccountCardChequeSelectionCallback {
  void onAccountCardChequeSelection(String accountCardChequeNo);
}
