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
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/beneficiary_type_selection_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

//Global Riverpod Variable for  OtherMTBAccountCardTransferViewModel
final selectedAccountBenPositionInt = StateProvider((ref) => -1);
final selectedBeneficiary = StateProvider<String>((ref) => '');

class BeneficiarySelection extends ConsumerStatefulWidget {
  const BeneficiarySelection(this.beneficiarySelectionCallback, {super.key});
  final BeneficiarySelectionCallback beneficiarySelectionCallback;

  @override
  ConsumerState<BeneficiarySelection> createState() =>
      _BeneficiarySelectionState();
}

class _BeneficiarySelectionState extends ConsumerState<BeneficiarySelection> {
  //Riverpod  Variables
  final selectedBeneficiaryName = StateProvider<String>((ref) => '');
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select Beneficiary Type');
  final selectedSourceTypeInt = StateProvider((ref) => -1);
  final isBeneficiaryEditEnable = StateProvider<bool>((ref) => false);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Wrap(
        children: [
          Text(
            'Select Beneficiary',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          SizedBox(
            height: minHeight * 2,
          ),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: Column(
              children: [
                BeneficiaryTypeSelectionWidget(
                    ref: ref,
                    selectedBeneficiaryType: selectedBeneficiaryType,
                    selectedBeneficiaryPosi: selectedSourceTypeInt,
                    isEditEnable: isBeneficiaryEditEnable,
                    beneficiarySelectionCallback:
                        widget.beneficiarySelectionCallback),
                if (ref.read(selectedSourceTypeInt) != -1)
                  Column(
                    children: [
                      SizedBox(
                        height: minHeight,
                      ),
                      CustomDivider(
                          dividerColor: Colors.grey.shade300,
                          horizontalPadding: 8),
                      GestureDetector(
                        onTap: () => {
                          ref.read(selectedSourceTypeInt) == 0
                              ? getMTBAccountBeneficiary(context, "MTBACCOUNT")
                              : getMTBAccountBeneficiary(
                                  context, "MTBPREPAIDCARD")
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: ref.watch(selectedBeneficiary).isEmpty
                                    ? Text(
                                        S.of(context).select_beneficiary,
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      )
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Text(
                                            ref.watch(selectedBeneficiary),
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
                                            ref.watch(selectedBeneficiaryName),
                                            style: textBody.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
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
                  )
              ],
            ),
          )
        ],
      ),
    );
  }

  //Source & Destination Account Or Card Selection Bottom Sheet
  Future<void> getMTBAccountBeneficiary(context, String beneficiaryFor) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    final selectedRadio = ref.read(selectedAccountBenPositionInt);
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
                          leading: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: AppHelper.of(context).getNetworkImageWithSize(
                                  singleData.beneficiaryImage ?? ""),
                              ),
                            
                              Text(
                                beneficiaryFor == 'MTBACCOUNT'
                                    ? 'Account'
                                    : 'Prepaid Card',
                                style: textBody.copyWith(
                                    fontSize: 10,
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              )
                            ],
                          ),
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
                          subtitle: Row(
                            children: [
                              Text(
                                singleData.nickName ?? '',
                                style: textTitleGray14.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                              SizedBox(
                                width: minHeight / 2,
                              ),
                              AppHelper.of(context).getNetworkImageWithSize(
                                  singleData.bankImage ?? '',
                                  height: 20,
                                  width: 20),
                              // AppHelper.of(context).getNetworkImageWithSize(
                              //     ref.read(selectedBenImageUrl) != ""
                              //         ? ref.read(selectedBenImageUrl)
                              //         : ref.read(mfsDataState).image ?? '',
                              //     height: 20,
                              //     width: 20),
                            ],
                          ),
                          onTap: () {
                            ref.read(selectedBeneficiary.notifier).state =
                                singleData.beneficiaryAccountNo ?? '';
                            ref.read(selectedBeneficiaryName.notifier).state =
                                singleData.nickName ?? '';
                            ref
                                .read(selectedAccountBenPositionInt.notifier)
                                .state = index;
                            widget.beneficiarySelectionCallback
                                .onBeneficiarySelectOrInput(
                                    singleData.beneficiaryAccountNo ?? "",
                                    singleData.beneficiaryId.toString(),
                                    ref.read(selectedSourceTypeInt) == 0
                                        ? 'ACCOUNT'
                                        : 'CARD');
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
}
