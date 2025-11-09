/*
 * Created on Mon Jun 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/viewmodels/profile_setting_viewmodel.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/user_profile/model/ecommerce_selected_account.dart';
import 'package:mtb_smart_banking/views/user_profile/viewmodels/user_profile_viewmodel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class EnableUserAccountsEcommerceStatusScreen extends ConsumerStatefulWidget {
  bool enableStatus;
  EnableUserAccountsEcommerceStatusScreen(
      {super.key, required this.enableStatus});

  @override
  ConsumerState<EnableUserAccountsEcommerceStatusScreen> createState() =>
      _EnableUserAccountsEcommerceStatusState();
}

class _EnableUserAccountsEcommerceStatusState
    extends ConsumerState<EnableUserAccountsEcommerceStatusScreen> {
  late OverlayEntry loader;
  //final checkboxStates = StateProvider<List<bool>>((ref) => []);
  List<SourceAccountsData> listViewAccountList = [];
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
    final userProfileProvider = ref.watch(userProfileResultState);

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
            extendedAppbar(
                context, S.of(context).ecommerce_profile_update, false),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Net Banking Profile",
                          style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        CupertinoSwitch(
                          activeColor: Colors.grey,
                          value: userProfileProvider.ecommerceProfile != null &&
                              userProfileProvider
                                      .ecommerceProfile!.ecommerceEnable!
                                      .toUpperCase() ==
                                  "YES",
                          onChanged: (value) async {
                            bool connectionStatus =
                                await ConnectionStatusSingleton.getInstance()
                                    .checkConnection();
                            if (connectionStatus) {
                              updateECommStatus(value);
                            } else {
                              // ignore: use_build_context_synchronously
                              AppHelper.showSnackbar(
                                  // ignore: use_build_context_synchronously
                                  context,
                                  S.of(context).no_internet);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "- This is applicable for net banking transaction only",
                      style: textSmallBold,
                    ),
                  ),
                  Expanded(
                    child: userProfileProvider.ecommerceProfile != null &&
                            userProfileProvider
                                    .ecommerceProfile!.ecommerceEnable!
                                    .toUpperCase() ==
                                "YES"
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: widgetTitleBold(
                                    context, "List of Accounts"),
                              ),
                              Expanded(
                                child: listViewAccountList.isNotEmpty
                                    ? ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          return accountItem(
                                              listViewAccountList
                                                  .elementAt(index),
                                              index);
                                        },
                                        itemCount: listViewAccountList.length,
                                      )
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          MiniButton(
                                            text: "Reload",
                                            onPressed: () {
                                              initilizeData();
                                            },
                                          ),
                                        ],
                                      ),
                              ),
                              CustomButton(
                                onPressed: () async {
                                  updateEcommerceAccRequest();
                                },
                                text: S.of(context).update,
                              ),
                            ],
                          )
                        : Container(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget accountItem(SourceAccountsData singleData, int index) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: ListTile(
          title: Text(
            'Acc/No : ${singleData.accountNo}',
            style: textBody.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Product Name : ${singleData.accountProductName}',
            style: textBody.copyWith(fontSize: 12),
          ),
          trailing: Checkbox(
            value: singleData.isSelected,
            onChanged: (newValue) {
              listViewAccountList[index].isSelected = newValue ?? false;
              if (listViewAccountList[index].isSelected!) {
                if (!selectedAccList
                    .contains(listViewAccountList[index].accountNo!.trim())) {
                  selectedAccList.add(listViewAccountList[index].accountNo!);
                }
              } else {
                if (selectedAccList
                    .contains(listViewAccountList[index].accountNo!.trim())) {
                  selectedAccList.remove(listViewAccountList[index].accountNo!);
                }
              }
              setState(() {});
            },
          ),
        ),
      ),
    );
  }

  Future<void> updateEcommerceAccRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    var isAllSelected = listViewAccountList.length == selectedAccList.length;
    String accList = '';
    for (var item in selectedAccList) {
      if (accList.isEmpty) {
        accList = item;
      } else {
        accList = '$accList,$item';
      }
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    CommonGlobalResponse? updateResponse = await ref.read(
        ecommerceAccUpdateProvider(Tuple2(accList, isAllSelected)).future);

    AppHelper.hideLoader(loader);

    if (updateResponse!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Net Banking Profile',
          message: updateResponse.globalResponse!.executionMessage ?? '',
          buttonType: ButtonType.home);
      updateECommStatus(true);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, updateResponse.globalResponse);
      }
    }
  }

  Future<void> updateECommStatus(bool value) async {
    AppHelper.showLoader(context, loader);
    CommonGlobalResponse response =
        await ref.watch(updateEcommerceProfileProvider(value).future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      AppLoginResData userData = ref.read(userProfileResultState);
      userData.ecommerceProfile!.ecommerceEnable = value ? "YES" : "NO";
      ref.read(userProfileResultState.notifier).update(userData);
    } else {
      AppLoginResData userData = ref.read(userProfileResultState);
      userData.ecommerceProfile!.ecommerceEnable = "NO";
      ref.read(userProfileResultState.notifier).update(userData);
    }
    setState(() {});
  }

  Future<void> initilizeData() async {
    AppHelper.showLoader(context, loader);
    EcommerceSelectedAccountResponseDOM data =
        await ref.watch(ecommerceEnableAccountsProvider.future);
    AppHelper.hideLoader(loader);
    List<SourceAccountsData> listViewAccountList = [];
    if (data.data != null &&
        data.data!.sourceAccounts != null &&
        data.data!.sourceAccounts!.isNotEmpty) {
      if (listViewAccountList.isEmpty) {
        for (int i = 0; i < data.data!.sourceAccounts!.length; i++) {
          var item = data.data!.sourceAccounts![i];
          bool isAdded = false;
          for (var item2 in data.data!.selectedAccounts!) {
            //selectedAccList.add(item2.accountNo!.trim());
            isAdded = item.accountNo == item2.accountNo;
            if (isAdded) {
              break;
            }
          }
          item.isSelected = isAdded;
          listViewAccountList.add(item);
        }

        for (var item2 in data.data!.selectedAccounts!) {
          selectedAccList.add(item2.accountNo!.trim());
        }
      }
      setState(() {
        this.listViewAccountList = listViewAccountList;
      });
    }
  }
}

final checkboxStateProvider =
    StateNotifierProvider<CheckboxStateNotifier, List<bool>>(
        (ref) => CheckboxStateNotifier());

class CheckboxStateNotifier extends StateNotifier<List<bool>> {
  CheckboxStateNotifier() : super([]);

  void initializeCheckboxState(int length) {
    state = List.generate(length, (index) => false);
  }

  void toggleCheckboxState(int index) {
    state[index] = !state[index];
    state = List.from(state); // Notify Riverpod of the state change
  }

  void setCheckState(int index, bool value) {
    state[index] = value;
    state = List.from(state); // Notify Riverpod of the state change
  }
}
