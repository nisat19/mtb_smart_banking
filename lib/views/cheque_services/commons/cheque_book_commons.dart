import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:tuple/tuple.dart';

final selectedAccountNumPositionInt = StateProvider<int>((ref) => -1);
final selectedAccountNumberText = StateProvider<String>((ref) => '');

class ChequebookAccountSelectionWidget extends ConsumerStatefulWidget {
  List<Accounts> accountList;
  ChequebookAccountSelectionCallbacks chequebookAccountSelectionCallbacks;
  final selectedBankingType = StateProvider<String>((ref) => '');

  ChequebookAccountSelectionWidget(
      {super.key,
      required this.chequebookAccountSelectionCallbacks,
      required this.accountList});

  @override
  ConsumerState<ChequebookAccountSelectionWidget> createState() =>
      _ChequebookAccountSelectionWidget();
}

class _ChequebookAccountSelectionWidget
    extends ConsumerState<ChequebookAccountSelectionWidget> {
  @override
  Widget build(BuildContext context) {
    String accountNumberTxt = ref.watch(selectedAccountNumberText);
    // ref.watch(bankingTypeDataState).cbsTypeName ??''; //ref.watch(selectedaccountNumberTxt);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(
            context,
            S.of(context).select_account,
          ),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () => {
                selectChequeBookAccountFromBottomSheet(
                    context, ref, widget.accountList)
              },
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      accountNumberTxt.isEmpty
                          ? S.of(context).select_account
                          : accountNumberTxt,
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
        ],
      ),
    );
  }

  Future<void> selectChequeBookAccountFromBottomSheet(
      context, WidgetRef ref, List<Accounts> accountList) async {
    //tumpa new

    List<Accounts> list = accountList;
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          print("account list length is: ${accountList.length}");
          return Column(
            children: [
              BottomSheetTitle(titleString: S.of(context).select_account),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      Accounts singleData = list[index];
                      return ListTile(
                        leading: Image.asset(
                          'assets/png/ic_mtb_logo_red.png',
                          width: 48,
                        ),
                        trailing: Radio(
                            value: index,
                            groupValue:
                                ref.watch(selectedAccountNumPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              singleData.accountNumber ?? '',
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            Text(
                              singleData.accountType ?? '',
                              style: textBody.copyWith(color: AppColor.gray),
                            ),
                          ],
                        ),
                        onTap: () {
                          ref
                              .read(selectedAccountNumPositionInt.notifier)
                              .state = index;
                          ref.read(selectedAccountNumberText.notifier).state =
                              singleData.accountNumber!;
                          widget.chequebookAccountSelectionCallbacks
                              .onChequebookAccountSelection(
                                  singleData, singleData.accountNumber!);
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }
}

//Banking type selection Delegate method
mixin ChequebookAccountSelectionCallbacks {
  void onChequebookAccountSelection(Accounts data, String accountNo) {}
}

//?Global State Variable that hold state for app life cycle for this widget
final selectedValueStr = StateProvider<String>((ref) => '');
final selectedIntValuePosition = StateProvider<int>((ref) => -1);

//ignore: must_be_immutable
class IntValueSelectionBottomSheet extends ConsumerWidget {
  String title;
  List<int> valueList;
  IntValueSelectionBottomSheetCallback callback;
  IntValueSelectionBottomSheet(
      {super.key,
      required this.title,
      required this.valueList,
      required this.callback});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widgetTitle(
          context,
          'Select $title',
        ),
        Container(
          decoration: CustomStyle.of(context).getCBoxdecortion(),
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => {selectValueFromBottomSheet(context, ref)},
            child: Row(
              children: [
                Expanded(
                  child: Text(
                      ref.watch(selectedValueStr).isEmpty
                          ? title
                          : ref.watch(selectedValueStr),
                      style: textSmall),
                ),
                const TrailingDownArrorWidget()
              ],
            ),
          ),
        ),
      ],
    );
  }

  //?Bottom Sheet for Selection Value
  //Source & Destination Type Selection Bottom Sheet
  Future<void> selectValueFromBottomSheet(context, WidgetRef ref) async {
    List<int> list = valueList;
    final selectedRadio = ref.read(selectedIntValuePosition);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return ListView.separated(
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                if (index == 0) {
                  return BottomSheetTitle(titleString: 'Select $title');
                } else {
                  return ListTile(
                      title: Text(
                        list[index - 1].toString(),
                        style: textTitleGray14.copyWith(
                                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                      trailing: Radio(
                          value: index - 1,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        ref.read(selectedIntValuePosition.notifier).state =
                            index - 1;
                        ref.read(selectedValueStr.notifier).state =
                            list[index - 1].toString();
                        callback.onValueSelected(
                            list[index - 1].toString(), list[index - 1]);
                        Navigator.pop(context);
                      });
                }
              },
              separatorBuilder: (context, index) => CustomDivider(
                    dividerColor: Colors.grey.shade300,
                    horizontalPadding: 0,
                  ),
              itemCount: list.length + 1);
        });
  }
}

//? Bottom Sheet value selection call back mixin
mixin IntValueSelectionBottomSheetCallback {
  void onValueSelected(String value, int intValue);
}

// mtb branch selection widget

class MtbBranchSelectionWidget extends ConsumerStatefulWidget {
  MtbBrancheSelectionCallbacks mtbBrancheSelectionCallbacks;
  final selectedBankingType = StateProvider<String>((ref) => '');

  MtbBranchSelectionWidget(
      {super.key, required this.mtbBrancheSelectionCallbacks});

  @override
  ConsumerState<MtbBranchSelectionWidget> createState() =>
      _MtbBranchSelectionWidget();
}

class _MtbBranchSelectionWidget
    extends ConsumerState<MtbBranchSelectionWidget> {
  String selectedBankingTypeStr = '';
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();
  List<BranchResponseData> _items = [];
  List<BranchResponseData> _filteredItems = [];
  final selectedBranchPosi = StateProvider((ref) => -1);
  final selectedBranch = StateProvider((ref) => 'Select Branch');
  @override
  Widget build(BuildContext context) {
    String bankingTypeText = selectedBankingTypeStr;
    // ref.watch(bankingTypeDataState).cbsTypeName ??''; //ref.watch(selectedBankingTypeText);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(
            context,
            S.of(context).select_branch,
          ),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () => {getMTBBranchtList(context, ref)},
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      bankingTypeText.isEmpty
                          ? S.of(context).select_branch
                          : bankingTypeText,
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
        ],
      ),
    );
  }

//? Get Mtb Bank Branch List api calling
  Future<void> getMTBBranchtList(context, WidgetRef ref) async {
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
    BranchResponseDOM data = await ref
        .read(getMtbBranchListProvider(const Tuple4("", "", "", 'OWN')).future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      _items = data.data!;
      _filteredItems = data.data!;
      //_filteredItems = List.from(_items);
      showModalBottomSheet(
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
                        hintText: 'Search Branch',
                        hintStyle: textBody.copyWith(
                                          color: Colors.grey.shade400),
                        suffixIcon: InkWell(
                          child: Icon(Icons.search,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary),
                          onTap: () {
                            _focusNode.unfocus();
                            _filterList(_searchController.text.trim());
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
                    const SizedBox(height: 16),
                    Expanded(
                      child: _filteredItems.isEmpty
                          ? Center(
                              child: Text(
                                'No branches found.',
                                style: textBody.copyWith(color: Colors.grey),
                              ),
                            )
                          : ListView.separated(
                              separatorBuilder: (context, index) =>
                                  const Divider(color: AppColor.lightGray),
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(bottom: 44),
                              itemCount: _filteredItems.length,
                              itemBuilder: (BuildContext context, int index) {
                                BranchResponseData branchData =
                                    _filteredItems[index];
                                final selectedRadio =
                                    ref.read(selectedBranchPosi);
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
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                  onTap: () {
                                    selectedBankingTypeStr =
                                        branchData.branchName ?? '';
                                    ref.read(selectedBranch.notifier).state =
                                        selectedBankingTypeStr;

                                    ref
                                        .read(selectedBranchPosi.notifier)
                                        .state = index;

                                    widget.mtbBrancheSelectionCallbacks
                                        .onMtbBranchSelected(branchData, index);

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
      showCustomSnackBar(context, data.globalResponse!.executionMessage!,
          isError: true);
    }
  }

  void _filterList(String query) {
    _filteredItems = _items
        .where((item) =>
            item.branchName != null &&
            item.branchName!.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {});
  }
}

//? Bottom Sheet value selection call back mixin
mixin MtbBrancheSelectionCallbacks {
  void onMtbBranchSelected(BranchResponseData data, int intPosition);
}
