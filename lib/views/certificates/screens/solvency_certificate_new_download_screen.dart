/*
 * Created on Tue Jan 14 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/airport_service/commons/airport_service_commons.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/certificates/model/currency_dom.dart';
import 'package:mtb_smart_banking/views/certificates/view_model/sanchayapatra_view_model.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SolvencyCertificateNewDownloadScreen extends ConsumerStatefulWidget {
  const SolvencyCertificateNewDownloadScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SolvencyCertificateNewDownloadScreenState();
}

class _SolvencyCertificateNewDownloadScreenState
    extends ConsumerState<SolvencyCertificateNewDownloadScreen> {
  late OverlayEntry loader;
  //final checkboxStates = StateProvider<List<bool>>((ref) => []);
  List<OwnAccountSummeryResponseData> listViewAccountList = [];
  List<String> selectedAccList = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initilizeData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, 'Solvency Certificate', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: widgetTitleBold(context, "List of Accounts"),
                        ),
                        Expanded(
                            child: listViewAccountList.isNotEmpty
                                ? ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      return accountItem(
                                          listViewAccountList.elementAt(index),
                                          index);
                                    },
                                    itemCount: listViewAccountList.length,
                                  )
                                : noDataFoundWidget(
                                    context, 'No Account Found')),
                        CustomButton(
                          onPressed: () async {
                            if (selectedAccList.isNotEmpty) {
                              downloadCurrency('SOLVENCY');
                            } else {
                              AppHelper.showSnackbar(
                                  context, 'Select at least one account');
                            }
                          },
                          text: 'Download',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget accountItem(OwnAccountSummeryResponseData singleData, int index) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: ListTile(
          title: Text(
            'Acc/No : ${singleData.accountNumber}',
            style:
                textSmall.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Product Name : ${singleData.accountType}',
            style: textBody.copyWith(fontSize: 12),
          ),
          trailing: Checkbox(
            value: singleData.isSelected,
            onChanged: (newValue) {
              listViewAccountList[index].isSelected = newValue ?? false;
              if (listViewAccountList[index].isSelected!) {
                if (!selectedAccList.contains(
                    listViewAccountList[index].accountNumber!.trim())) {
                  selectedAccList
                      .add(listViewAccountList[index].accountNumber!);
                }
              } else {
                if (selectedAccList.contains(
                    listViewAccountList[index].accountNumber!.trim())) {
                  selectedAccList
                      .remove(listViewAccountList[index].accountNumber!);
                }
              }
              setState(() {});
            },
          ),
        ),
      ),
    );
  }

  //Download First Time Solvency Certificate
  Future<void> downloadStatement(String currency) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    String accList = '';
    for (var item in selectedAccList) {
      if (accList.isEmpty) {
        accList = item;
      } else {
        accList = '$accList,$item';
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);

    AppHelper.showLoader(context, loader);

    DownloadReceiptReqData reqData = DownloadReceiptReqData(
        accountOrCardNo: accList,
        downloadType: 'SolvencyCertificate',
        params: accList,
        fromDate: "",
        toDate: "",
        month: "",
        currency: currency,
        year: "");
    DownloadReceiptResDOM receiptResDOM =
        await ref.read(downloadAdviceProvider(reqData).future);

    AppHelper.hideLoader(loader);

    if (receiptResDOM.globalResponse!.isValid! && receiptResDOM.data != null) {
      AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
    } else {
      AppHelper.handleExecutionFailed(context, receiptResDOM.globalResponse);
    }
  }

  //Download Currency
  void downloadCurrency(String currencyName) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    CurrencyResponseDom currencyData =
        await ref.read(getCurrencyProvider(currencyName).future);

    AppHelper.hideLoader(loader);
    if (currencyData.globalResponse!.isValid! && currencyData.data != null) {
      List<DataObject> currencyList =
          currencyData.data!.asMap().entries.map((entry) {
        return DataObject(
            id: entry.key, name: entry.value.name, code: entry.value.title);
      }).toList();
      showBottomSheetWithSearch(context, currencyList, 'Currency');
    } else if (currencyData.globalResponse?.isValid == false) {
      showCustomSnackBar(context, currencyData.globalResponse!.message!,
          isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  Future<void> initilizeData() async {
    AppHelper.showLoader(context, loader);
    OwnAccountSummeryResponse? accountListProvider = await ref
        .read(ownAccountSummeryProvider('SOLVENCY_CERTIFICATE').future);
    AppHelper.hideLoader(loader);
    List<OwnAccountSummeryResponseData> listViewAccountList = [];
    if (accountListProvider!.data != null &&
        accountListProvider.data!.isNotEmpty) {
      if (listViewAccountList.isEmpty) {
        for (int i = 0; i < accountListProvider.data!.length; i++) {
          var item = accountListProvider.data![i];
          bool isAdded = false;
          // for (var item2 in accountListProvider.data!) {
          //   //selectedAccList.add(item2.accountNo!.trim());
          //   isAdded = item.accountNumber == item2.accountNumber;
          //   if (isAdded) {
          //     break;
          //   }
          // }
          item.isSelected = isAdded;
          listViewAccountList.add(item);
        }

        // for (var item2 in accountListProvider.data!) {
        //   selectedAccList.add(item2.accountNumber!.trim());
        // }
      }
      setState(() {
        this.listViewAccountList = listViewAccountList;
      });
    }
  }

  //Currency Selection & Searching
  //select country bottomsheet
  void showBottomSheetWithSearch(
      BuildContext context, List<DataObject> dataObjects, String title,
      {bool isSearchEnable = true}) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return ProviderScope(
              overrides: [
                dataProvider.overrideWithValue(dataObjects),
                filteredListProvider.overrideWith(
                  (_) => DataNotifier(dataObjects),
                ),
              ],
              child: BottomSheetWithSearch(
                title: title,
                isSearchEnable: isSearchEnable,
              ));
        }).then((selectedItem) {
      if (selectedItem != null) {
        downloadStatement(selectedItem.name);
      }
    });
  }
}
