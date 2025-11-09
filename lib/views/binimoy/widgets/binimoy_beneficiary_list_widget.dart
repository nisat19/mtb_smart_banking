/*
 * Created on Sun Jan 12 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/mtb_otherbank_credit_card_beneficiary_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

// ignore: must_be_immutable
class BeneficiaryListWidget extends ConsumerStatefulWidget {
  String beneficiaryFor;
  BeneficiarySelectionCallback beneficiarySelectionCallback;
  String title;
  BeneficiaryListWidget(
      {super.key,
      required this.beneficiaryFor,
      required this.beneficiarySelectionCallback,
      required this.title});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BinimoyBeneficiaryListWidgetState();
}

class _BinimoyBeneficiaryListWidgetState
    extends ConsumerState<BeneficiaryListWidget> {
  final selectedBenePosiProvider = StateProvider<int>((ref) => -1);
  final selectedBeneTitleProvider = StateProvider<String>((ref) => '');
  final selectedBeneBankLogoProvider = StateProvider<String>((ref) => '');
  final selectedBeneNumbereProvider = StateProvider<String>((ref) => '');
  @override
  Widget build(BuildContext context) {
    //River Pod Variable Listening
    final selectedTitle = ref.watch(selectedBeneTitleProvider);
    final selectedPosition = ref.watch(selectedBenePosiProvider);
    final selectedBen = ref.watch(selectedBeneNumbereProvider);
    final selectedBenBankLogo = ref.watch(selectedBeneBankLogoProvider);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          widgetTitle(context,widget.title),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () =>
                        {getBeneficiary(context, widget.beneficiaryFor, ref)},
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            selectedTitle.isEmpty
                                ? 'Select ${widget.title}'
                                : selectedTitle,
                            style: selectedTitle.isEmpty ? textSmall : textBody,
                          ),
                        ),
                        const TrailingDownArrorWidget()
                      ],
                    ),
                  ),
                  Visibility(
                      visible: selectedPosition != -1,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 72,
                                    width: 72,
                                    child: Card(
                                      child: ImageFromUrl(
                                          selectedCardBankLogo:
                                              selectedBenBankLogo),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Selected ${widget.title} VID',
                                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          selectedBen,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              fontSize: titleFontSize,
                                              fontWeight: FontWeight.bold),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //Get Beneficiary List
  //Get Credit Card List MTB & Other Bank
  Future<void> getBeneficiary(
      context, String beneficiaryFor, WidgetRef ref) async {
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
    final selectedRadio = ref.read(selectedBenePosiProvider);
    final cardBenefiListResponse =
        await ref.read(binimoyBeneficiaryListProvider(beneficiaryFor).future);

    AppHelper.hideLoader(loader);
    if (cardBenefiListResponse.globalResponse.isValid! &&
        cardBenefiListResponse.data != null &&
        cardBenefiListResponse.data!.isNotEmpty) {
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
                  BottomSheetTitle(titleString: 'Select ${widget.title}'),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: cardBenefiListResponse.data!.length,
                        itemBuilder: (BuildContext context, int index) {
                          MTBOtherAccountBeneficiaryResponseData
                              singleCardBeneficiary =
                              cardBenefiListResponse.data![index];
                          return ListTile(
                            leading: ImageFromUrl(
                                selectedCardBankLogo:
                                    singleCardBeneficiary.bankImage ?? ''),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleCardBeneficiary.beneficiaryAccountNo ?? '',
                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleCardBeneficiary.nickName ?? '',
                              style: textSmall.copyWith(
                                  fontSize: 14, color: AppColor.gray),
                            ),
                            onTap: () {
                              ref
                                  .read(selectedBenePosiProvider.notifier)
                                  .state = index;
                              ref
                                  .read(selectedBeneNumbereProvider.notifier)
                                  .state = singleCardBeneficiary
                                      .beneficiaryAccountNo ??
                                  '';

                              ref
                                  .read(selectedBeneTitleProvider.notifier)
                                  .state = singleCardBeneficiary.nickName ?? '';
                              ref
                                  .read(selectedBeneBankLogoProvider.notifier)
                                  .state = singleCardBeneficiary
                                      .bankImage ??
                                  '';

                              widget.beneficiarySelectionCallback
                                  .onBeneficiarySelect(singleCardBeneficiary);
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
      AppHelper.handleExecutionFailed(
          context, cardBenefiListResponse.globalResponse);
    }
  }
}

//Benefificiary Selection Callback
mixin BeneficiarySelectionCallback {
  void onBeneficiarySelect(MTBOtherAccountBeneficiaryResponseData beneficiary);
}
