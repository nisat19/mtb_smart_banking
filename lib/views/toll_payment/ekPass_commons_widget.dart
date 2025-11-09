import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/toll_payment/view_model/ekPass_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

final selectedEkPassBenText = StateProvider<String>((ref) => '');
final selectedEkPassPostion = StateProvider<int>((ref) => -1);
final selectedEkPassBenId = StateProvider<String>((ref) => '');

class EkPassBenSelectionWidget extends ConsumerStatefulWidget {
  // List<MTBOtherAccountBeneficiaryResponseData> dataList;
  EkPassBenSelectionCallbacks ekPassSaveBenSelectionCallbacks;
  final selectedMfsType = StateProvider<String>((ref) => '');

  EkPassBenSelectionWidget(
      {super.key,
      required this.ekPassSaveBenSelectionCallbacks /*,
      required this.dataList*/
      });

  @override
  ConsumerState<EkPassBenSelectionWidget> createState() =>
      _EkPassBenSelectionWidget();
}

class _EkPassBenSelectionWidget
    extends ConsumerState<EkPassBenSelectionWidget> {
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select Beneficiary Type');
  //final selectedAccountBenPositionInt = StateProvider((ref) => -1);

  @override
  Widget build(BuildContext context) {
    String selectedBenNumber = ref.watch(selectedEkPassBenText);
    // String mfsText = ref.watch(selectedEkPassBenText);
    /* String previousSelectedBenName = ref.watch(selectedBenNickName);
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
    }*/
    final beneficiaryProvider = ref.watch(ekPassSavedBenProvider("EKPASS"));

    return Card(
      //elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EkPass Saved Beneficiary Selection',
              style: textBody.copyWith(
                  fontSize: titleFontSize, color: AppColor.gray),
            ),
            // const SizedBox(
            //   height: 5,
            // ),
            InkWell(
              onTap: () {
                //_settingSavedBenModalBottomSheet(context);
                // if (mfsText.isEmpty) {
                //   showDialog(
                //       context: context,
                //       builder: (context) {
                //         return const AlertDialog(
                //           content: Text('Please select MFS type first'),
                //         );
                //       });
                //   return;
                // }
                beneficiaryProvider.when(data: (data) {
                  if (data.item1.isNotEmpty) {
                    getEkPassSavedBeneficiaryList(context, data.item1);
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
                                  ? 'Select ekPass Beneficiary'
                                  : selectedBenNumber, //ref.read(selectedEkPassBenText)
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                          // if (selectedBenName.isNotEmpty)
                          //   Text(selectedBenName, //ref.read(selectedEkPassBenText)
                          //       style: TextStyle(
                          //           fontSize: valueFontSize,
                          //           color: Colors.black)),
                        ],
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
    );
  }

  //Saved ekPass Ben Selection Bottom Sheet unused
  Future<void> getEkPassSavedBeneficiaryList(
      context, List<MTBOtherAccountBeneficiaryResponseData> data) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    // for (var i = 0; i < data.length; i++) {
    //   MTBOtherAccountBeneficiaryResponseData singleData = data[i];

    //   print('nadia akbar ben name is: $selectedBenName');

    //   if (selectedBenName != '' && (selectedBenName == singleData.nickName)) {
    //     ref.read(selectedAccountBenPositionInt.notifier).state = i;
    //     break;
    //   } else {
    //     ref.read(selectedAccountBenPositionInt.notifier).state = -1;
    //   }
    // }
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
                        /*leading: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network(
                              ref.read(selectedBenImageUrl) != ""
                                  ? ref.read(selectedBenImageUrl)
                                  : ref.read(mfsDataState).image!, //tumpa
                              width: 40,
                              height: 40,
                            ),
                          ],
                        ), */
                        trailing: Radio(
                            value: index,
                            groupValue: ref.read(
                                selectedEkPassPostion), //selectedEkPassPostion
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
                        subtitle: Text(singleData.nickName ?? '',
                            style: textTitleGray14),
                        onTap: () {
                          /*ref
                              .read(selectedAccountBenPositionInt.notifier)
                              .state = index;
                          ref.read(selectedBeneficiary.notifier).state =
                              singleData.beneficiaryAccountNo ?? '';
                          ref.read(selectedBeneficiaryName.notifier).state =
                              singleData.nickName ?? ''; */
                          setState(() {
                            //contacts = _contacts;
                            selectedBenName = singleData.nickName ?? ''; //akbar
                            selectedBenNumber =
                                singleData.beneficiaryAccountNo ?? '';
                          });

                          widget.ekPassSaveBenSelectionCallbacks
                              .onEkPassSaveBenSelection(singleData);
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
mixin EkPassBenSelectionCallbacks {
  void onEkPassSaveBenSelection(
      MTBOtherAccountBeneficiaryResponseData ekPassBenSelection) {}
}
