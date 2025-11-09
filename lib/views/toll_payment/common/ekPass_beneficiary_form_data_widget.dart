import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/beneficiary_mfs_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/toll_payment/data_model/beneficiary_formdata_request_response.dart';
import 'package:mtb_smart_banking/views/toll_payment/view_model/ekPass_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:tuple/tuple.dart';

final selectedCityPositionInt = StateProvider((ref) => -1);
final selectedCategoryPositionInt = StateProvider((ref) => -1);
final selectedTypePositionInt = StateProvider((ref) => -1);
final selectedCityText = StateProvider<String>((ref) => '');
final selectedCategoryText = StateProvider<String>((ref) => '');
final selectedTypeText = StateProvider<String>((ref) => '');
late OverlayEntry loader;
late BeneficiaryFormDataResponse beneficiaryFormDataResponse;
late List<String> cityList;
late List<Category> categoryList;
late List<String> typeList;
late Future<BeneficiaryFormData> futureBeneficiaryFormData;

class EkPassBeneficiaryFormDataWidget extends ConsumerStatefulWidget {
  EkPassBenFormDataSelectionCallbacks ekPassBenFormDataSelectionCallbacks;
  String title;
  late SourceDestinationCallbacks sourceDestinationCallbacks;

  EkPassBeneficiaryFormDataWidget(
      {super.key,
      required this.title,
      required this.ekPassBenFormDataSelectionCallbacks});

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
  void initState() {
    // SchedulerBinding.instance.addPostFrameCallback((_) {
    //   loader = AppHelper.overlayLoader(context);
    // });

    print("nadia akbar initState method");
    if (Platform.isAndroid) {
      getSignature();
    }

    super.initState();
  }

  Future<BeneficiaryFormData> getEkPassBenFormData(
      context, String beneficiaryFor) async {
    BeneficiaryFormData benFormData = BeneficiaryFormData();
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    //    TransferTypeResponseDOM data = await ref.read(mfListProvider('MFS').future);

    Tuple2<BeneficiaryFormDataResponse, String> data =
        await ref.watch(ekPassBeneficiaryDataProvider(beneficiaryFor).future);
    AppHelper.hideLoader(loader);
    if (data.item1.benData != null) {
      benFormData = data.item1.benData!;
      //setState(() {
      cityList = data.item1.benData!.cityList!;
      categoryList = data.item1.benData!.categoryList!;
      typeList = data.item1.benData!.typeList!;
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
    return benFormData;
  }

  @override
  Widget build(BuildContext context) {
    pageTitle = widget.title;
    print('nadia pageTitle is: $pageTitle');
    String selectedCity = ref.watch(selectedCityText);
    String selectedCategory = ref.watch(selectedCategoryText);
    String selectedType = ref.watch(selectedTypeText);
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
                //Nadia Akbar Tumpa
                print("nadia akbar tumpa is here");

                beneficiaryBenDataProvider.when(data: (data) {
                  if (data.item1.benData != null) {
                    cityList = data.item1.benData!.cityList!;
                    categoryList = data.item1.benData!.categoryList!;
                    typeList = data.item1.benData!.typeList!;

                    print("nadia cityList count is: ${cityList.length}");
                    print(
                        "nadia categoryList count is: ${categoryList.length}");
                    print("nadia typeList count is: ${typeList.length}");

                    if (pageTitle == 'City') {
                      getEkPassBeneficiaryCityList(
                          context, data.item1.benData!);
                    } else if (pageTitle == 'Category') {
                      getEkPassBeneficiaryCategoryList(
                          context, data.item1.benData!);
                    } else {
                      //type
                      getEkPassBeneficiaryTypeList(
                          context, data.item1.benData!);
                    }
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
                          if (pageTitle == 'City')
                            Text(
                                (selectedCity.isEmpty)
                                    ? pageTitle
                                    : selectedCity,
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                          if (pageTitle == 'Category')
                            Text(
                                (selectedCategory.isEmpty)
                                    ? pageTitle
                                    : selectedCategory,
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                          if (pageTitle == 'Type')
                            Text(
                                (selectedType.isEmpty)
                                    ? pageTitle
                                    : selectedType,
                                style: textBody),
                          // if (selectedCity.isNotEmpty)
                          //   Text(selectedCity,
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

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  //bottonsheet for city
  void getEkPassBeneficiaryCityList(context, BeneficiaryFormData data) async {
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
              const BottomSheetTitle(titleString: 'City'),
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
                          style: textTitleGray14Bold.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        onTap: () {
                          ref.read(selectedCityPositionInt.notifier).state =
                              index;
                          ref.read(selectedCityText.notifier).state = cityName;
                          widget.ekPassBenFormDataSelectionCallbacks
                              .onEkPassBenFormSelection(
                                  ref.read(selectedCityText),
                                  ref.read(selectedCategoryText),
                                  ref.read(selectedTypeText));
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }

  //bottonsheet for category
  void getEkPassBeneficiaryCategoryList(
      context, BeneficiaryFormData data) async {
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
              const BottomSheetTitle(titleString: 'Category'),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: data.categoryList!.length, //data.length,
                    itemBuilder: (BuildContext context, int index) {
                      Category singleData = data.categoryList![index];
                      return ListTile(
                        trailing: Radio(
                            value: index,
                            groupValue: ref.watch(selectedCategoryPositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Text(
                          singleData.keyName!,
                          style: textTitleGray14Bold.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        onTap: () {
                          ref.read(selectedCategoryPositionInt.notifier).state =
                              index;
                          ref.read(selectedCategoryText.notifier).state =
                              singleData.keyValue!;

                          widget.ekPassBenFormDataSelectionCallbacks
                              .onEkPassBenFormSelection(
                                  ref.read(selectedCityText),
                                  ref.read(selectedCategoryText),
                                  ref.read(selectedTypeText));
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }

  //bottonsheet for type
  void getEkPassBeneficiaryTypeList(context, BeneficiaryFormData data) async {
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
              const BottomSheetTitle(titleString: 'Type'),
              Expanded(
                child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: data.typeList!.length, //data.length,
                    itemBuilder: (BuildContext context, int index) {
                      String typeName = data.typeList![index];
                      return ListTile(
                        trailing: Radio(
                            value: index,
                            groupValue: ref.watch(selectedTypePositionInt),
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Text(
                          typeName,
                          style: textTitleGray14Bold.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        onTap: () {
                          ref.read(selectedTypePositionInt.notifier).state =
                              index;
                          ref.read(selectedTypeText.notifier).state = typeName;

                          widget.ekPassBenFormDataSelectionCallbacks
                              .onEkPassBenFormSelection(
                                  ref.read(selectedCityText),
                                  ref.read(selectedCategoryText),
                                  ref.read(selectedTypeText));
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }

  /*
  
  Widget cityListGenerator() {
   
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
                    itemCount:cityList.length, //data.length,
                    itemBuilder: (BuildContext context, int index) {
                      String cityName = cityList[index];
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

                         
                          Navigator.pop(context);
                        },
                      );
                    }),
              ),
            ],
          );
        });
  }*/
}

mixin EkPassBenFormDataSelectionCallbacks {
  void onEkPassBenFormSelection(String city, String category, String type) {}
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? selectedCity;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(' Dropdown UI'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'লাইসেন্স প্লেট নম্বর',
              style:
                  textBody.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'শহরের নাম',
                    ),
                    value: selectedCity,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedCity = newValue;
                      });
                    },
                    items: <String>['City 1', 'City 2', 'City 3']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'শ্রেণির নাম',
                    ),
                    value: selectedCategory,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedCategory = newValue;
                      });
                    },
                    items: <String>['Category 1', 'Category 2', 'Category 3']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'শেষ ৬ সংখ্যা (উঃ XX-XXXXX)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
