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
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class OtherBankBeneficiarySelectionWidget extends ConsumerStatefulWidget {
  final OtherBeneficiarySelectionCallback beneficiarySelectionCallback;

  const OtherBankBeneficiarySelectionWidget(
      {super.key, required this.beneficiarySelectionCallback});

  @override
  ConsumerState<OtherBankBeneficiarySelectionWidget> createState() =>
      _OtherBankBeneficiarySelectionWidgetState();
}

class _OtherBankBeneficiarySelectionWidgetState
    extends ConsumerState<OtherBankBeneficiarySelectionWidget> {
  final selectedBeneficiary =
      StateProvider<String>((ref) => 'Select Beneficiary');

  final selectedBeneficiaryName = StateProvider<String>((ref) => '');

  final selectedAccountBenPositionInt = StateProvider((ref) => -1);

  final selectedDistrictPosi = StateProvider((ref) => -1);

  final selectedDistrict = StateProvider((ref) => 'Select District');

  final selectedBranchPosi = StateProvider((ref) => -1);

  final selectedBranch = StateProvider((ref) => 'Select Branch');

  final isBranchShow = StateProvider((ref) => false);

  int selectedDistrictId = 0;

  var selectedBankId;

  var selectedBankCode;

  @override
  Widget build(BuildContext context) {
    final beneficiaryNo = ref.watch(selectedBeneficiary);
    final beneficiaryName = ref.watch(selectedBeneficiaryName);
    final beneficiaryPosi = ref.watch(selectedAccountBenPositionInt);

    final isBranchSelectionNeed = ref.watch(isBranchShow);
    final districtPosi = ref.watch(selectedDistrictPosi);
    final district = ref.watch(selectedDistrict);
    final branch = ref.watch(selectedBranch);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(
            children: [
              widgetTitle(context, 'Beneficiary'),
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: CustomStyle.of(context).getCBoxdecortion(),
                child: InkWell(
                  onTap: () => {
                    getOtherBankAccountBeneficiary(context, "OTHERBANKACCOUNT")
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            beneficiaryPosi == -1
                                ? Text(
                                    beneficiaryNo,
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
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        beneficiaryName,
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      Text(
                                        beneficiaryNo,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                      ),
                      const TrailingDownArrorWidget()
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        Visibility(
          visible: isBranchSelectionNeed,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Visibility(
                  visible: false,
                  child: Column(
                    children: [
                      Text(
                        S.of(context).receiver_bank_district,
                        style: textBody.copyWith(
                            fontSize: 14.0, color: AppColor.gray),
                      ),
                      InkWell(
                        onTap: () => {getDistrictList(context, ref)},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  district,
                                  style: textSmall.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              ),
                              const TrailingDownArrorWidget()
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).receiver_branch_name,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                    SizedBox(
                      height: minHeight / 2,
                    ),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: InkWell(
                        onTap: () => {getBranchtList(context, ref)},
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  branch,
                                  style: textSmall.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              ),
                              const TrailingDownArrorWidget()
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: minHeight / 2,
                    ),
                    Text(S.of(context).branch_selection_note,
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textAccent ??
                                Theme.of(context).colorScheme.primary,
                            fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  int getDistrictIndex(List<DistrictResponseData> items) {
    int position = 0;
    for (int i = 0; i < items.length; i++) {
      if (items[i].iD == selectedDistrictId) {
        position = i;
        continue;
      }
    }

    return position;
  }

  //? Get Bank District List api calling
  Future<void> getDistrictList(context, WidgetRef ref) async {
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
    DistrictResponseDOM data =
        await ref.read(getDistrictListProvider('BEFTN').future);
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
                const BottomSheetTitle(titleString: 'Select District'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      // physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        final selectedRadio = getDistrictIndex(data.data!);
                        DistrictResponseData dis = data.data![index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            dis.districtName ?? '',
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref.read(selectedDistrict.notifier).state =
                                dis.districtName ?? '';
                            ref.read(selectedDistrictPosi.notifier).state =
                                index;
                            selectedDistrictId = dis.iD ?? 0;

                            ref.read(selectedBranchPosi.notifier).state = -1;
                            ref.read(selectedBranch.notifier).state =
                                'Select Branch';
                            // widget.otherBankInfoCallback
                            //     .onOtherBankSelection('', '', '', '', '');
                            Navigator.pop(context);
                          },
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

  final TextEditingController _searchController = TextEditingController();
  List<BranchResponseData> _items = [];
  List<BranchResponseData> _filteredItems = [];
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _filteredItems = _items; // Start with the full list
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _filterList(String query) {
    setState(() {
      _filteredItems = _items
          .where((item) =>
              item.branchName!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  //? Get Bank Branch List api calling
  Future<void> getBranchtList(context, WidgetRef ref) async {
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
    final selectedRadio = ref.read(selectedBranchPosi);
    BranchResponseDOM data = await ref.read(getBranchListProvider(Tuple3(
            'BEFTN',
            selectedDistrictId.toString(),
            selectedBankCode.toString()))
        .future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      _items = data.data!;
      _filteredItems = data.data!;
      showModalBottomSheet(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          context: context,
          isScrollControlled: true,
          builder: (BuildContext bc) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.backgroundColor ??
                    Colors.white,
                height: MediaQuery.of(context).size.height / 1.2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BottomSheetTitle(titleString: S.of(context).select_branch),
                    TextFormField(
                      focusNode: _focusNode,
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(8.0),
                        hintText: S.of(context).select_branch,
                        suffixIcon: InkWell(
                          child: Icon(Icons.search,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary),
                          onTap: () {
                            _focusNode.unfocus();
                            // _filterList(_searchController.text.trim());
                          },
                        ),
                      ),
                      onChanged: (text) {
                        _filterList(text.trim());
                      },
                      onEditingComplete: () {
                        _filterList(_searchController.text.trim());
                      },
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.separated(
                          separatorBuilder: (context, index) => const Divider(
                                color: AppColor.lightGray,
                              ),
                          shrinkWrap: true,
                          // physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(bottom: 44),
                          itemCount: _filteredItems.isNotEmpty
                              ? _filteredItems.length
                              : _items.length,
                          itemBuilder: (BuildContext context, int index) {
                            BranchResponseData branchData =
                                _filteredItems.isNotEmpty
                                    ? _filteredItems[index]
                                    : _items[index];
                            return ListTile(
                              trailing: Radio(
                                  value: index,
                                  groupValue: selectedRadio,
                                  activeColor:
                                      Theme.of(context).colorScheme.primary,
                                  hoverColor: AppColor.gray,
                                  onChanged: null),
                              title: Text(
                                branchData.branchName ?? '',
                                style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                              onTap: () {
                                ref.read(selectedBranch.notifier).state =
                                    branchData.branchName ?? '';
                                ref.read(selectedBranchPosi.notifier).state =
                                    index;

                                widget.beneficiarySelectionCallback
                                    .onOtherBankBranchSelection(
                                        selectedBankId.toString(),
                                        selectedBankCode.toString(),
                                        branchData.iD.toString(),
                                        branchData.branchCode.toString(),
                                        branchData.routingNo.toString());

                                Navigator.pop(context);
                              },
                            );
                          }),
                    ),
                  ],
                ),
              ),
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }

  //Get Other Bank Account Beneficiary & Selection Bottom Sheet
  Future<void> getOtherBankAccountBeneficiary(
      context, String beneficiaryFor) async {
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
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: AppHelper.of(context)
                                .getNetworkImageWithSize(
                                    singleData.beneficiaryImage ?? ''),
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
                              Text(singleData.nickName ?? '',
                                  style: textTitleGray14.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary)),
                              SizedBox(
                                width: minHeight / 2,
                              ),
                              AppHelper.of(context).getNetworkImageWithSize(
                                singleData.bankImage ?? '',
                                width: 20,
                              ),
                            ],
                          ),
                          onTap: () async {
                            ref.read(selectedBeneficiary.notifier).state =
                                singleData.beneficiaryAccountNo ?? '';

                            ref.read(selectedBeneficiaryName.notifier).state =
                                singleData.nickName ?? '';
                            ref
                                .read(selectedAccountBenPositionInt.notifier)
                                .state = index;
                            selectedBankCode = singleData.bankCode ?? '';
                            selectedBankId = singleData.bankId ?? '';
                            widget.beneficiarySelectionCallback
                                .onBeneficiarySelect(singleData);

                            if (singleData.branchId == null ||
                                singleData.branchId == 0) {
                              ref.read(isBranchShow.notifier).state = true;
                            } else {
                              ref.read(isBranchShow.notifier).state = false;
                            }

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

  Future<String> getPlainBenAccNo(String encAccNo) async {
    return encAccNo.decrypted();
  }
}

mixin OtherBeneficiarySelectionCallback {
  void onBeneficiarySelect(MTBOtherAccountBeneficiaryResponseData selectedBene);
  void onOtherBankBranchSelection(String bankId, String bankCode,
      String branchId, String branchCode, String routingNo);
}
