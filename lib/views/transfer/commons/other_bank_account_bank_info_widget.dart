/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/commons/shared_providers/other_bank_transfer_shared_providers.dart';
import 'package:mtb_smart_banking/views/transfer/dom/bank_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class OtherBankAccountBankInfoWidget extends ConsumerStatefulWidget {
  OtherBankInfoCallback otherBankInfoCallback;
  bool isSaveAsShow;
  OtherBankAccountBankInfoWidget(
      {super.key,
      required this.otherBankInfoCallback,
      this.isSaveAsShow = true});

  @override
  ConsumerState<OtherBankAccountBankInfoWidget> createState() =>
      _OtherBankAccountBankInfoWidgetState();
}

class _OtherBankAccountBankInfoWidgetState
    extends ConsumerState<OtherBankAccountBankInfoWidget> {
  final selectedDistrictPosi = StateProvider((ref) => -1);

  final selectedDistrict = StateProvider((ref) => 'Select District');

  final selectedBankPosi = StateProvider((ref) => -1);

  final selectedBank = StateProvider((ref) => 'Select Bank');

  final selectedBranchPosi = StateProvider((ref) => -1);

  final selectedBranch = StateProvider((ref) => 'Select Branch');

  final branchRoutingNo = StateProvider((ref) => '');

  final isSaveAsBeneficiaryChecked = StateProvider((ref) => false);

  var selectedDistrictId = -1;

  var selectedBankId;

  var selectedBankCode;

  final inputNickNameController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    inputNickNameController.addListener(() {
      widget.otherBankInfoCallback.onSaveAsBeneficiary(
        true,
        inputNickNameController.text.trim(),
      );
    });
    super.initState();
    _filteredbankDataItems = _bankDataItems;
  }

  @override
  Widget build(BuildContext context) {
    final districtPosi = ref.watch(selectedDistrictPosi);
    final district = ref.watch(selectedDistrict);
    final bankPosi = ref.watch(selectedBankPosi);
    final bank = ref.watch(selectedBank);
    final branchPosi = ref.watch(selectedBranchPosi);
    final branch = ref.watch(selectedBranch);
    final routingNo = ref.watch(branchRoutingNo);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: false,
                child: Column(
                  children: [
                    widgetTitle(context, S.of(context).receiver_bank_district),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: InkWell(
                        onTap: () => {getDistrictList(context, ref)},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 8.0),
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
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: true, //districtPosi != -1,
                child: Padding(
                  padding: EdgeInsets.only(top: minHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      widgetTitle(context, S.of(context).receiver_bank_name),
                      Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        child: InkWell(
                          onTap: () => {getBankList(context, ref)},
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    bank,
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
                    ],
                  ),
                ),
              ),
              Visibility(
                  visible: bankPosi != -1,
                  child: Padding(
                    padding: EdgeInsets.only(top: minHeight),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        widgetTitle(
                            context, S.of(context).receiver_branch_name),
                        Container(
                          decoration:
                              CustomStyle.of(context).getCBoxdecortion(),
                          child: InkWell(
                            onTap: () => {getBranchtList(context, ref)},
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 8.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              branch,
                                              style: textSmall.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            const TrailingDownArrorWidget()
                                          ],
                                        ),
                                        if (branchPosi != -1)
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height: minHeight,
                                              ),
                                              Text(
                                                S.of(context).routing_no,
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
                                                routingNo,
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
                                      ],
                                    ),
                                  ),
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
                    ),
                  ))
            ],
          ),
        ),
        Visibility(
          visible: branchPosi != -1 && widget.isSaveAsShow,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    value: ref.watch(isSaveAsBeneficiaryChecked),
                    activeColor: Theme.of(context)
                        .colorScheme
                        .primary, // Color when checked
                    checkColor: Colors.white,
                    onChanged: (value) {
                      ref.read(isSaveAsBeneficiaryChecked.notifier).state =
                          value!;
                      if (!value) {
                        widget.otherBankInfoCallback
                            .onSaveAsBeneficiary(false, '');
                      } else {
                        widget.otherBankInfoCallback.onSaveAsBeneficiary(
                            true, inputNickNameController.text.trim());
                      }
                    },
                  ), //'Save as Beneficiary'
                  Text('Save as Beneficiary',
                      style: textSmall.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              Visibility(
                visible: ref.watch(isSaveAsBeneficiaryChecked),
                child: TextFormField(
                  textAlign: TextAlign.center,
                  textAlignVertical: TextAlignVertical.center,
                  controller: inputNickNameController,
                  keyboardType: TextInputType.text,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 ]')),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nick name required for save';
                    } else if (!value.contains(RegExp(r'^[a-zA-Z0-9\s]+$'))) {
                      return 'Invalid Name';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: S.of(context).enter_nick_name,
                    hintStyle:
                        textBody.copyWith(color: AppColor.gray, fontSize: 14),
                    border: InputBorder.none,
                  ),
                  style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                      fontSize: 14),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _bankSearchController.dispose();
    super.dispose();
  }

  //? Get Bank District List api calling
  Future<void> getDistrictList(context, WidgetRef ref) async {
    AppHelper.unfocus();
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
      districtItems = data.data!;
      final selectedRadio = getDistrictIndex();
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  const BottomSheetTitle(titleString: 'Select District'),
                  TextField(
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                    controller: searchController,
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        districtItems = search(value);
                      } else {
                        districtItems = data.data!;
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      hintStyle: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                      fillColor: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 16.0),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.search,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary),
                        onPressed: () {
                          _focusNode.unfocus();
                          if (searchController.text.isNotEmpty) {
                            districtItems = search(searchController.text);
                          } else {
                            districtItems = data.data!;
                          }
                        },
                      ),
                    ),
                    onSubmitted: (value) {
                      _focusNode.unfocus();
                    },
                  ),
                  Expanded(
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        // physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: districtItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          DistrictResponseData dis = districtItems[index];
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
                                  fontSize: 16,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            onTap: () {
                              searchController.text = '';
                              ref.read(selectedDistrict.notifier).state =
                                  dis.districtName ?? '';
                              ref.read(selectedDistrictPosi.notifier).state =
                                  index;
                              selectedDistrictId = dis.iD ?? 0;

                              ref.read(selectedBranchPosi.notifier).state = -1;
                              ref.read(selectedBranch.notifier).state =
                                  'Select Branch';
                              widget.otherBankInfoCallback
                                  .onOtherBankSelection('', '', '', '', '');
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
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }

  final TextEditingController _bankSearchController = TextEditingController();
  List<BankData> _bankDataItems = [];
  List<BankData> _filteredbankDataItems = [];

  final TextEditingController _searchController = TextEditingController();
  List<BranchResponseData> _items = [];
  List<BranchResponseData> _filteredItems = [];

  void _filterBankList(String query) {
    setState(() {
      _filteredbankDataItems = _bankDataItems
          .where((item) =>
              item.bankName!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _filterList(String query) {
    setState(() {
      _filteredItems = _items
          .where((item) =>
              item.branchName!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  //? Get Bank List api calling
  Future<void> getBankList(context, WidgetRef ref) async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    final selectedRadio = ref.read(selectedBankPosi);
    final transferType = ref.read(globalSelectedTransferTypeProvider);
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    BankResponseDOM data =
        await ref.read(getBankListProvider(transferType).future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      _bankDataItems = data.data!;
      _filteredbankDataItems = data.data!;
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          isScrollControlled: true,
          builder: (BuildContext bc) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                color: Colors.transparent,
                height: MediaQuery.of(context).size.height / 1.2,
                child: Column(
                  children: [
                    BottomSheetTitle(titleString: S.of(context).select_bank),
                    TextFormField(
                      focusNode: _focusNode,
                      controller: _bankSearchController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 8.0),
                        
                        hintText: S.of(context).select_bank,
                        hintStyle: TextStyle(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context)
                                  .colorScheme
                                  .primary, // Change color as needed
                        ),
                        suffixIcon: InkWell(
                          child: Icon(Icons.search,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary),
                          onTap: () {
                            _focusNode.unfocus();
                          },
                        ),
                      ),
                      onChanged: (text) {
                        _filterBankList(text.trim());
                      },
                      onEditingComplete: () {
                        _filterBankList(_bankSearchController.text.trim());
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
                          itemCount: _filteredbankDataItems.length,
                          itemBuilder: (BuildContext context, int index) {
                            BankData bankData = _filteredbankDataItems[index];
                            return ListTile(
                              trailing: Radio(
                                  value: index,
                                  groupValue: -1,
                                  activeColor:
                                      Theme.of(context).colorScheme.primary,
                                  hoverColor: AppColor.gray,
                                  onChanged: null),
                              leading: AppHelper.of(context)
                                  .getNetworkImageWithSize(
                                      bankData.image ?? ''),
                              title: Text(
                                bankData.bankName ?? '',
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                              onTap: () {
                                ref.read(selectedBank.notifier).state =
                                    bankData.bankName ?? '';
                                ref.read(selectedBankPosi.notifier).state =
                                    index;
                                selectedBankId = bankData.iD;
                                selectedBankCode = bankData.bankCode;
                                ref.read(selectedBranchPosi.notifier).state =
                                    -1;
                                ref.read(selectedBranch.notifier).state =
                                    S.of(context).select_branch;

                                widget.otherBankInfoCallback
                                    .onOtherBankSelection('', '', '', '', '');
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

  //? Get Bank Branch List api calling
  Future<void> getBranchtList(context, WidgetRef ref) async {
    AppHelper.unfocus();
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
    BranchResponseDOM data = await ref.read(getBranchListProvider(
            Tuple3('BEFTN', '0'.toString(), selectedBankCode.toString()))
        .future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      _items = data.data!;
      _filteredItems = data.data!;
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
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
                  children: [
                    BottomSheetTitle(titleString: S.of(context).select_branch),
                    TextFormField(
                      focusNode: _focusNode,
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(8.0),
                        hintText: S.of(context).select_branch,
                        hintStyle: TextStyle(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context)
                                  .colorScheme
                                  .primary, // Change color as needed
                        ),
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
                          itemCount: _filteredItems.length,
                          itemBuilder: (BuildContext context, int index) {
                            BranchResponseData branchData =
                                _filteredItems[index];
                            return ListTile(
                              trailing: Radio(
                                  value: index,
                                  groupValue: -1,
                                  activeColor:
                                      Theme.of(context).colorScheme.primary,
                                  hoverColor: AppColor.gray,
                                  onChanged: null),
                              title: Text(
                                branchData.branchName ?? '',
                                style: textBody.copyWith(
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
                                ref.read(branchRoutingNo.notifier).state =
                                    branchData.routingNo ?? '';

                                widget.otherBankInfoCallback
                                    .onOtherBankSelection(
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

  List<DistrictResponseData> districtItems = [];
  TextEditingController searchController = TextEditingController();
  List<DistrictResponseData> search(String query) {
    return districtItems
        .where(
          (item) => item.districtName!.toLowerCase().contains(
                query.toLowerCase(),
              ),
        )
        .toList();
  }

  int getDistrictIndex() {
    int position = -1;
    for (int i = 0; i < districtItems.length; i++) {
      if (districtItems[i].iD == selectedDistrictId) {
        position = i;
        continue;
      }
    }

    return position;
  }
}

mixin OtherBankInfoCallback {
  void onOtherBankSelection(String bankId, String bankCode, String branchId,
      String branchCode, String routingNo);
  void onSaveAsBeneficiary(bool isSaveAsBeneficiary, String nickName);
}
