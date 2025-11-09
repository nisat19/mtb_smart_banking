import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/beneficiary_mfs_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/donation/donation_view.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_onetime.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:tuple/tuple.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

class MFSSavedBenSelectionWidget extends ConsumerStatefulWidget {
  // List<MTBOtherAccountBeneficiaryResponseData> dataList;
  MFSSaveBenSelectionCallbacks mfsSaveBenSelectionCallbacks;
  final selectedMfsType = StateProvider<String>((ref) => '');

  MFSSavedBenSelectionWidget(
      {super.key,
      required this.mfsSaveBenSelectionCallbacks /*,
      required this.dataList*/
      });

  @override
  ConsumerState<MFSSavedBenSelectionWidget> createState() =>
      _MFSSavedBenSelectionWidget();
}

class _MFSSavedBenSelectionWidget
    extends ConsumerState<MFSSavedBenSelectionWidget> {
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select Beneficiary Type');
  final selectedAccountBenPositionInt = StateProvider((ref) => -1);

  @override
  Widget build(BuildContext context) {
    String mfsText = ref.watch(selectedMfsText);
    String previousSelectedBenName = ref.watch(selectedBenNickName);
    String previousSelectedBenNumber = ref.watch(selectedBenMobNo);
    if (previousSelectedBenName != "") {
      selectedBenName =
          previousSelectedBenName; //ref.read(selectedBenNickName);
    } else {
      selectedBenName = '';
    }
    if (previousSelectedBenNumber != "") {
      selectedBenNumber =
          previousSelectedBenNumber; //ref.read(selectedBenMobNo);
    } else {
      selectedBenNumber = '';
    }
    print("nadia akbar tumpa is in here 4"); //if (ref.read(selectedMfsText) != "") {
    print('nadia mfs text is: $mfsText');
    
    final beneficiaryProvider = ref.watch(mfsSavedBenProvider(mfsText));

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context, 'Beneficiary'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: InkWell(
              onTap: () {
                //_settingSavedBenModalBottomSheet(context);
                if (mfsText.isEmpty) {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return const AlertDialog(
                          content: Text('Please select MFS type first'),
                        );
                      });
                  return;
                }
                beneficiaryProvider.when(data: (data) {
                  if (data.item1.isNotEmpty) {
                    getMfsSavedBeneficiaryList(context, data.item1);
                  } else if (data.item2.isNotEmpty) {
                    showCustomSnackBar(context, data.item2, isError: true);
                  } else {
                    showCustomSnackBar(context, S.of(context).failed_process,
                        isError: true);
                  }
                }, error: (Object error, StackTrace stackTrace) {
                  return Text(S.of(context).failed_load_info);
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //ref.read(selectedBenName);
                          //ref.read(selectedBenMobNo);
                          Text(
                              (selectedBenNumber.isEmpty)
                                  ? 'Select MFS Beneficiary'
                                  : selectedBenNumber, //ref.read(selectedMfsText)
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                          if (selectedBenName.isNotEmpty)
                            Text(selectedBenName, //ref.read(selectedMfsText)
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                        ],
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

  //Saved MFS Ben Selection Bottom Sheet unused
  Future<void> getMfsSavedBeneficiaryList(
      context, List<MTBOtherAccountBeneficiaryResponseData> data) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    for (var i = 0; i < data.length; i++) {
      MTBOtherAccountBeneficiaryResponseData singleData = data[i];
      if (selectedBenName != '' && (selectedBenName == singleData.nickName)) {
        ref.read(selectedAccountBenPositionInt.notifier).state = i;
        break;
      } else {
        ref.read(selectedAccountBenPositionInt.notifier).state = -1;
      }
    }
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
                    itemCount: data.length,
                    itemBuilder: (BuildContext context, int index) {
                      MTBOtherAccountBeneficiaryResponseData singleData =
                          data[index];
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
                          ],
                        ),
                        trailing: Radio(
                            value: index,
                            groupValue: ref.read(selectedAccountBenPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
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
                                        Theme.of(context).colorScheme.primary)),
                            SizedBox(
                              width: minHeight / 2,
                            ),
                            AppHelper.of(context).getNetworkImageWithSize(
                                ref.read(selectedBenImageUrl) != ""
                                    ? ref.read(selectedBenImageUrl)
                                    : ref.read(mfsDataState).image ?? '',
                                height: 20,
                                width: 20),
                          ],
                        ),
                        onTap: () {
                          ref
                              .read(selectedAccountBenPositionInt.notifier)
                              .state = index;
                          ref.read(selectedBeneficiary.notifier).state =
                              singleData.beneficiaryAccountNo ?? '';
                          ref.read(selectedBeneficiaryName.notifier).state =
                              singleData.nickName ?? '';
                          setState(() {
                            //contacts = _contacts;
                            selectedBenName = singleData.nickName ?? ''; //akbar
                            selectedBenNumber =
                                singleData.beneficiaryAccountNo ?? '';
                          });

                          widget.mfsSaveBenSelectionCallbacks
                              .onMFSSaveBenSelection(singleData,
                                  singleData.beneficiaryAccountNo ?? "");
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

//MFS selection Delegate method
mixin MFSSaveBenSelectionCallbacks {
  void onMFSSaveBenSelection(
      MTBOtherAccountBeneficiaryResponseData mfsBenSelection,
      String beneficiaryNo) {}
}