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
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class OtherBankTransferTypeWidget extends ConsumerStatefulWidget {
  late TransferTypeSelectionCallback transferTypeSelectionCallback;
  TransferType transferType = TransferType.saveBeneficiary;

  OtherBankTransferTypeWidget(
      {super.key,
      required this.transferTypeSelectionCallback,
      this.transferType = TransferType.saveBeneficiary});

  @override
  ConsumerState<OtherBankTransferTypeWidget> createState() =>
      _OtherBankTransferTypeWidgetState();
}

class _OtherBankTransferTypeWidgetState
    extends ConsumerState<OtherBankTransferTypeWidget> {
  //Riverpod Variable Decleration
  final selectedTransferType = StateProvider((ref) => 'Select Transfer Type');
  final selectTransferTypePosi = StateProvider((ref) => -1);
  @override
  Widget build(BuildContext context) {
    final transferType = ref.watch(selectedTransferType);
    ref.watch(selectTransferTypePosi);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context,S.of(context).transfer_type),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: InkWell(
              onTap: () => {getOtherBankTransferType(context, ref)},
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        transferType,
                        style: textSmall.copyWith(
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

  //? Get Transfer Type List api calling
  Future<void> getOtherBankTransferType(context, WidgetRef ref) async {
    final beneficiaryId = ref.read(selectedBeneficiaryID);
    final bankCode = ref.read(selectedBankCode);
    if (widget.transferType == TransferType.saveBeneficiary &&
        beneficiaryId.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_beneficiary,
            isError: true);
      }
      return;
    }
    if (widget.transferType == TransferType.oneTime && bankCode.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).select_receiver_bank,
            isError: true);
      }
      return;
    }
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
    final selectedRadio = ref.read(selectTransferTypePosi);
    TransferTypeResponseDOM data = await ref.read(getTransferTypeListProvider(
            Tuple4('OTHER_BANK', beneficiaryId, bankCode,
                ref.read(globalSelectedSourceType)))
        .future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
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
                const BottomSheetTitle(titleString: 'Select Transfer Type'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => CustomDivider(
                            dividerColor: Colors.grey.shade300,
                            horizontalPadding: 16.0,
                          ),
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        TransferTypeResponseData typeResponseData =
                            data.data![index];
                        return Container(
                          margin: const EdgeInsets.all(8.0),
                          // decoration: BoxDecoration(
                          //   color: selectedRadio == index ? AppColor.primary1 : Colors.transparent,
                          //   borderRadius: BorderRadius.circular(15.0),
                          //   border: Border.all(
                          //     color: Theme.of(context).colorScheme.primary,
                          //     width: 1.0
                          //   )
                          // ),
                          child: ListTile(
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              typeResponseData.name ?? '',
                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: typeResponseData.serviceNote!.isNotEmpty
                                ? Text(
                                    typeResponseData.serviceNote ?? '',
                                    style: textBody.copyWith(
                                        fontSize: 10,
                                        color: AppColor.cardFiveGrStart),
                                  )
                                : null,
                            onTap: typeResponseData.isEnabled ?? false
                                ? () {
                                    ref
                                        .read(globalSelectedTransferTypeProvider
                                            .notifier)
                                        .state = typeResponseData.serviceType!;
                                    ref
                                        .read(selectedTransferType.notifier)
                                        .state = typeResponseData.name!;
                                    ref
                                        .read(selectTransferTypePosi.notifier)
                                        .state = index;
                                    widget.transferTypeSelectionCallback
                                        .onTransferTypeSelection(
                                            typeResponseData.serviceType ?? '',
                                            typeResponseData.purpose ?? '',
                                            typeResponseData.oTPId ?? 0,
                                            typeResponseData.chargeType ??
                                                'N/A',
                                            typeResponseData.chargeAmount ??
                                                '0');
                                    Navigator.pop(context);
                                  }
                                : null,
                          ),
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }
}

//Source Destination Account selection Delegate method
mixin TransferTypeSelectionCallback {
  void onTransferTypeSelection(String serviceType, String purpose, int otpID,
      String platformChargeType, String platformChargeAmount);
}

enum TransferType { oneTime, saveBeneficiary }

//Transfer Type State
class TransferTypeState extends StateNotifier<TransferType> {
  TransferTypeState() : super(TransferType.saveBeneficiary);

  void setTransferType(TransferType type) {
    state = type;
  }
}

final transferTypeProvider =
    StateNotifierProvider<TransferTypeState, TransferType>((ref) {
  return TransferTypeState();
});
