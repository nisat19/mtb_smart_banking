import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/toll_payment/data_model/beneficiary_formdata_request_response.dart';
import 'package:mtb_smart_banking/views/toll_payment/view_model/ekPass_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

final selectedCityPositionInt = StateProvider((ref) => -1);
final selectedCityText = StateProvider<String>((ref) => '');

class EkPassBeneficiaryFormDataWidget extends ConsumerStatefulWidget {
  // List<MTBOtherAccountBeneficiaryResponseData> dataList;
  EkPassBenFormDataSelectionCallbacks ekPassBenFormDataSelectionCallbacks;
  String title;
  final selectedMfsType = StateProvider<String>((ref) => '');

  EkPassBeneficiaryFormDataWidget(
      {super.key,
      required this.ekPassBenFormDataSelectionCallbacks,
      required this.title});

  @override
  ConsumerState<EkPassBeneficiaryFormDataWidget> createState() =>
      _EkPassBeneficiaryFormDataWidget();
}

class _EkPassBeneficiaryFormDataWidget
    extends ConsumerState<EkPassBeneficiaryFormDataWidget> {
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select Beneficiary Type');
  final selectedAccountBenPositionInt = StateProvider((ref) => -1);

  late String pageTitle;

  @override
  Widget build(BuildContext context) {
    pageTitle = widget.title;
    String selectedCity = ref.watch(selectedCityText);
    // String mfsText = ref.watch(selectedMfsText);
    // String previousSelectedBenName = ref.watch(selectedBenNickName);
    // String previousSelectedBenNumber = ref.watch(selectedBenMobNo);
    // if (previousSelectedBenName != "") {
    //   selectedBenName =
    //       previousSelectedBenName; //ref.read(selectedBenNickName);
    // } else {
    //   selectedBenName = '';
    // }
    // if (previousSelectedBenNumber != "") {
    //   selectedBenNumber =
    //       previousSelectedBenNumber; //ref.read(selectedBenMobNo);
    // } else {
    //   selectedBenNumber = '';
    // }
    final beneficiaryBenDataProvider =
        ref.watch(ekPassBeneficiaryDataProvider("EKPASS"));

    return Card(
      //elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                beneficiaryBenDataProvider.when(data: (data) {
                  if (data.item1.benData != null) {
                    print(
                        "nadia city list legth is: ${data.item1.benData!.cityList!.length}");

                    getEkPassBeneficiaryFormDataList(
                        context, data.item1.benData!);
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
                          Text(
                              (selectedCity.isEmpty)
                                  ? 'Select City'
                                  : pageTitle,
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                          if (selectedCity.isNotEmpty)
                            Text(selectedCity,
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
          ],
        ),
      ),
    );
  }

  //bottonsheet for city
  Future<void> getEkPassBeneficiaryFormDataList(
      context, BeneficiaryFormData data) async {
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
              const BottomSheetTitle(titleString: 'Select division'),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: data.cityList!.length, //data.length,
                    itemBuilder: (BuildContext context, int index) {
                      String cityName = data.cityList![index];
                      return ListTile(
                        trailing: Radio(
                            value: index,
                            groupValue: ref.watch(selectedCityPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Text(
                          cityName,
                          style: textTitleGray14Bold,
                        ),
                        onTap: () {
                          ref.read(selectedCityPositionInt.notifier).state =
                              index;
                          ref.read(selectedCityText.notifier).state = cityName;

                          /*  widget.cardSelectionCallbacks.onCardTypeSelection(
                                singleData,
                                singleData.maskedCard ?? ''); */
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
mixin EkPassBenFormDataSelectionCallbacks {
  void onEkPassBenSelection(
      MTBOtherAccountBeneficiaryResponseData mfsBenSelection,
      String beneficiaryNo) {}
}
