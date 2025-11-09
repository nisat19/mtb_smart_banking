import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/beneficiary_mfs_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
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

final selectedMfsText = StateProvider<String>((ref) => '');
final selectedMfsPostion = StateProvider<int>((ref) => -1);

final selectedBeneficiary =
    StateProvider<String>((ref) => 'Select Beneficiary');
final selectedBeneficiaryName = StateProvider<String>((ref) => '');

String selectedBenName = '';
String selectedBenNumber = '';

final selectedContactPostion = StateProvider<int>((ref) => -1);
final selectedContactText = StateProvider<String>((ref) => '');

final mobileText = StateProvider<String>((ref) => "");
final nameText = StateProvider<String>((ref) => "");
TextEditingController userMobController = TextEditingController();
TextEditingController userNameController = TextEditingController();

class MFSTypeSelectionWidget extends ConsumerStatefulWidget {
  //List<MFSType> dataList;
  MFSSelectionCallbacks mfsSelectionCallbacks;
  final selectedMfsType = StateProvider<String>((ref) => '');

  MFSTypeSelectionWidget({
    super.key,
    required this.mfsSelectionCallbacks,
    /*required this.dataList*/
  });

  @override
  ConsumerState<MFSTypeSelectionWidget> createState() =>
      _MFSTypeSelectionWidget();
}

class _MFSTypeSelectionWidget extends ConsumerState<MFSTypeSelectionWidget> {
  final selecteMfs = StateProvider<String>((ref) => 'Select MFS');
  final selectedMfsName = StateProvider<String>((ref) => '');
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select MFS Type');
  final selectedAccountBenPositionInt = StateProvider((ref) => -1);

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String mfsText = ref.watch(selectedMfsText);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context, S.of(context).select_mfs_type),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: InkWell(
              onTap: () {
                // _settingModalBottomSheet(context);
                getMfsBenList(context);
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                          mfsText.isEmpty ? S.of(context).select_mfs : mfsText,
                          style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            fontSize: 14,
                          )),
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

  //MFS Type Selection Bottom Sheet
  /*Future<void> _settingModalBottomSheet(context) async {
    // List<CommonModel> response = await ref.read(transferTypeProvider.future);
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
              separatorBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Divider(
                    color: Colors.grey.shade400,
                  ),
                );
              },
              shrinkWrap: true,
              itemCount: widget.dataList.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                    leading: Image.asset(
                        "assets/png/${widget.dataList[index].image}"),
                    title: Text(
                      widget.dataList[index].name,
                      style: textTitleGray14,
                    ),
                    trailing: Radio(
                        value: index,
                        groupValue: ref.watch(selectedMfsPostion),
                        activeColor: Theme.of(context).colorScheme.primary,
                        hoverColor: AppColor.gray,
                        onChanged: (value) => {}),
                    onTap: () {
                      ref.read(selectedMfsPostion.notifier).state = index;
                      ref.read(selectedMfsText.notifier).state =
                          widget.dataList[index].name;
                      /*widget.mfsSelectionCallbacks.onMFSTypeSelection(widget.dataList[index],  widget.dataList[index].name,  widget.dataList[index].name);*/
                      Navigator.pop(context);
                    });
              });
        });
  } */

  // MFS Selection Bottom Sheet
  Future<void> getMfsBenList(context) async {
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
    final selectedRadio = ref.read(selectedAccountBenPositionInt);

    String selectedMfs = ref.read(selectedMfsText);
    TransferTypeResponseDOM data = await ref.read(
        getTransferTypeListProvider(const Tuple4('MFS', '', '', '')).future);
    if (data.data != null) {
      for (var i = 0; i < data.data!.length; i++) {
        TransferTypeResponseData singleData = data.data![i];

        if (selectedMfs != '' && (selectedMfs == singleData.name)) {
          ref.read(selectedMfsPostion.notifier).state = i;
          break;
        } else {
          ref.read(selectedMfsPostion.notifier).state = -1;
        }
      }
    }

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
                const BottomSheetTitle(titleString: 'Select MFS'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        TransferTypeResponseData singleData = data.data![index];

                        return ListTile(
                          leading: AppHelper.of(context)
                              .getNetworkImageWithSize(singleData.image ?? ''),
                          /*leading: SvgPicture.asset( //upay_ic.svg rocket_ic
                            'assets/svg/rocket_ic.svg',  //mfsTypeClass.getMfsImageNameString()//'assets/svg/nagad_icon.svg',
                            width: 40,
                            height: 40,
                          ), */
                          trailing: Radio(
                              value: index,
                              groupValue: ref.watch(selectedMfsPostion),
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleData.name ?? '',
                            style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref.read(selectedMfsPostion.notifier).state = index;
                            ref.read(selectedMfsText.notifier).state =
                                singleData.name!;

                            //to reset already selected data
                            ref.read(selectedBenNickName.notifier).state = '';
                            ref.read(selectedBenMobNo.notifier).state = '';
                            ref.read(transactionType.notifier).state =
                                singleData.serviceType ?? '';
                            ref.read(mfsNameStr.notifier).state =
                                singleData.name ?? '';
                            ref.read(mfsTypeIdInt.notifier).state =
                                singleData.id ?? 0;
                            ref.read(mfsPurposeStr.notifier).state =
                                singleData.purpose ?? '';
                            ref.read(mfsPurposeId.notifier).state =
                                singleData.oTPId ?? 0;
                            ref.read(selectedBenImageUrl.notifier).state =
                                singleData.image ?? '';

                            widget.mfsSelectionCallbacks.onMFSTypeSelection(
                                singleData,
                                singleData.name ?? "",
                                singleData.id ?? 0);

                            ref.read(mfsDataState.notifier).state = singleData;
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      showCustomSnackBar(context, data.globalResponse!.executionMessage!,
          isError: true);
    }
  }

  void initializeData() {
    ref.read(selectedMfsText.notifier).state = '';
    ref.read(selectedMfsPostion.notifier).state = -1;
    ref.read(selectedBenNickName.notifier).state = '';
    ref.read(selectedBenMobNo.notifier).state = '';
    ref.read(transactionType.notifier).state = '';
    ref.read(mfsNameStr.notifier).state = '';
    ref.read(mfsTypeIdInt.notifier).state = 0;
    ref.read(mfsPurposeStr.notifier).state = '';
    ref.read(mfsPurposeId.notifier).state = 0;
    ref.read(selectedBenImageUrl.notifier).state = '';
  }
}

//MFS selection Delegate method
mixin MFSSelectionCallbacks {
  void onMFSTypeSelection(
      TransferTypeResponseData mfsData, String mfsName, int mfsId);
}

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
    print("nadia akbar tumpa is in here 4");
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
